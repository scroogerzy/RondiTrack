import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ronditrack_mobile/core/auth/fake_auth.dart';
import 'package:ronditrack_mobile/core/data/app_data_mode.dart';
import 'package:ronditrack_mobile/core/network/access_token_store.dart';
import 'package:ronditrack_mobile/core/network/rondi_api.dart';
import 'package:ronditrack_mobile/features/auth/auth_session.dart';
import 'package:ronditrack_mobile/features/payouts/presentation/payout_order_controller.dart';

class _MemoryStore implements RefreshCredentialStore {
  String? cookie = 'refresh_token=stored-value';

  @override
  Future<void> deleteRefreshCookie() async => cookie = null;

  @override
  Future<String?> readRefreshCookie() async => cookie;

  @override
  Future<void> writeRefreshCookie(String value) async => cookie = value;
}

class _SessionApi extends RondiApi {
  _SessionApi() : super(Dio());

  @override
  Future<Map<String, dynamic>> refresh() async => {
    'accessToken': 'restored-access',
    'expiresAt': DateTime.now()
        .toUtc()
        .add(const Duration(minutes: 15))
        .toIso8601String(),
  };

  @override
  Future<Map<String, dynamic>> home() async => {
    'currentUserId': 'restored-user',
  };

  @override
  Future<void> logout({String? refreshCookie}) async {}
}

Future<void> _flushAsync() async {
  for (var i = 0; i < 10; i++) {
    await Future<void>.delayed(Duration.zero);
  }
}

void main() {
  test(
    'sign-out clears cached payout data before another account signs in',
    () async {
      final secureStore = _MemoryStore();
      final container = ProviderContainer(
        overrides: [
          appDataModeProvider.overrideWithValue(AppDataMode.fake),
          refreshCredentialStoreProvider.overrideWithValue(secureStore),
          rondiApiProvider.overrideWithValue(_SessionApi()),
        ],
      );
      addTearDown(container.dispose);

      container.read(fakeAuthProvider.notifier).signIn('lerato@example.com');
      container.read(authSessionProvider);
      await _flushAsync();

      const key = (
        stokvelId: 'mzanzi-monthly-stokvel',
        cycleId: 'mzanzi-cycle-5',
      );
      final firstAccountOrder = await container.read(
        payoutOrderProvider(key).future,
      );
      expect(firstAccountOrder, isNotNull);

      await container.read(authSessionProvider.notifier).signOut();
      container.read(fakeAuthProvider.notifier).signIn('thabo@example.com');

      final secondAccountOrder = await container.read(
        payoutOrderProvider(key).future,
      );
      expect(secondAccountOrder, isNull);
      expect(secureStore.cookie, isNull);
    },
  );
}
