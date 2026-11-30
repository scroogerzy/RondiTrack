import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ronditrack_mobile/core/network/access_token_store.dart';
import 'package:ronditrack_mobile/core/network/rondi_api.dart';
import 'package:ronditrack_mobile/features/auth/auth_restore_state.dart';
import 'package:ronditrack_mobile/features/auth/auth_session.dart';

class _MemoryStore implements RefreshCredentialStore {
  String? cookie = 'refresh_token=stored-value';

  @override
  Future<void> deleteRefreshCookie() async => cookie = null;

  @override
  Future<String?> readRefreshCookie() async => cookie;

  @override
  Future<void> writeRefreshCookie(String value) async => cookie = value;
}

class _FakeApi extends RondiApi {
  _FakeApi(this.onRefresh) : super(Dio());

  final Future<Map<String, dynamic>> Function() onRefresh;
  int homeCalls = 0;
  bool logoutThrows = false;

  @override
  Future<Map<String, dynamic>> refresh() => onRefresh();

  @override
  Future<Map<String, dynamic>> home() async {
    homeCalls++;
    return {'currentUserId': 'user-123'};
  }

  @override
  Future<void> logout({String? refreshCookie}) async {
    if (logoutThrows) throw StateError('offline');
  }
}

DioException _failure(int? statusCode) {
  final request = RequestOptions(path: '/api/v1/auth/refresh');
  if (statusCode == null) {
    return DioException(
      requestOptions: request,
      type: DioExceptionType.connectionError,
    );
  }
  return DioException(
    requestOptions: request,
    response: Response<dynamic>(
      requestOptions: request,
      statusCode: statusCode,
      data: {'detail': 'simulated'},
    ),
  );
}

Future<void> _flushAsync() async {
  for (var i = 0; i < 6; i++) {
    await Future<void>.delayed(Duration.zero);
  }
}

void main() {
  test(
    'offline restore preserves refresh credential and can be retried',
    () async {
      final secure = _MemoryStore();
      final tokens = AccessTokenStore(secureStore: secure);
      var refreshCalls = 0;
      final api = _FakeApi(() async {
        refreshCalls++;
        if (refreshCalls == 1) throw _failure(null);
        return {
          'accessToken': 'access-restored',
          'expiresAt': DateTime.now()
              .toUtc()
              .add(const Duration(minutes: 15))
              .toIso8601String(),
        };
      });
      final container = ProviderContainer(
        overrides: [
          accessTokenStoreProvider.overrideWithValue(tokens),
          rondiApiProvider.overrideWithValue(api),
        ],
      );
      addTearDown(container.dispose);

      container.read(authSessionProvider);
      await _flushAsync();

      expect(
        container.read(authRestoreStateProvider).phase,
        AuthRestorePhase.restoreFailed,
      );
      expect(secure.cookie, 'refresh_token=stored-value');
      expect(container.read(authSessionProvider), isNull);

      await container.read(authSessionProvider.notifier).retryRestore();
      await _flushAsync();

      expect(refreshCalls, 2);
      expect(
        container.read(authRestoreStateProvider).phase,
        AuthRestorePhase.signedIn,
      );
      expect(container.read(authSessionProvider)?.userId, 'user-123');
      expect(tokens.token, 'access-restored');
    },
  );

  test('refresh 429 preserves credentials and shows retry state', () async {
    final secure = _MemoryStore();
    final tokens = AccessTokenStore(secureStore: secure);
    final api = _FakeApi(() async => throw _failure(429));
    final container = ProviderContainer(
      overrides: [
        accessTokenStoreProvider.overrideWithValue(tokens),
        rondiApiProvider.overrideWithValue(api),
      ],
    );
    addTearDown(container.dispose);

    container.read(authSessionProvider);
    await _flushAsync();

    expect(
      container.read(authRestoreStateProvider).phase,
      AuthRestorePhase.restoreFailed,
    );
    expect(secure.cookie, 'refresh_token=stored-value');
  });

  test('only refresh 401 clears stored credentials and signs out', () async {
    final secure = _MemoryStore();
    final tokens = AccessTokenStore(secureStore: secure);
    final api = _FakeApi(() async => throw _failure(401));
    final container = ProviderContainer(
      overrides: [
        accessTokenStoreProvider.overrideWithValue(tokens),
        rondiApiProvider.overrideWithValue(api),
      ],
    );
    addTearDown(container.dispose);

    container.read(authSessionProvider);
    await _flushAsync();

    expect(
      container.read(authRestoreStateProvider).phase,
      AuthRestorePhase.signedOut,
    );
    expect(container.read(authSessionProvider), isNull);
    expect(secure.cookie, isNull);
  });

  test(
    'sign out clears local credentials when server logout is offline',
    () async {
      final secure = _MemoryStore();
      final tokens = AccessTokenStore(secureStore: secure);
      final api = _FakeApi(() async => throw _failure(null))
        ..logoutThrows = true;
      final container = ProviderContainer(
        overrides: [
          accessTokenStoreProvider.overrideWithValue(tokens),
          rondiApiProvider.overrideWithValue(api),
        ],
      );
      addTearDown(container.dispose);

      container.read(authSessionProvider);
      await _flushAsync();
      expect(tokens.refreshCookie, 'refresh_token=stored-value');

      await container.read(authSessionProvider.notifier).signOut();

      expect(secure.cookie, isNull);
      expect(tokens.refreshCookie, isNull);
      expect(
        container.read(authRestoreStateProvider).phase,
        AuthRestorePhase.signedOut,
      );
    },
  );
}
