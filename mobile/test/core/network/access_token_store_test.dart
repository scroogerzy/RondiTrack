import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ronditrack_mobile/core/network/access_token_store.dart';

class _MemoryRefreshCredentialStore implements RefreshCredentialStore {
  String? value;

  @override
  Future<void> deleteRefreshCookie() async {
    value = null;
  }

  @override
  Future<String?> readRefreshCookie() async => value;

  @override
  Future<void> writeRefreshCookie(String value) async {
    this.value = value;
  }
}

void main() {
  test(
    'access token is memory-only and is not written to secure storage',
    () async {
      final secureStore = _MemoryRefreshCredentialStore();
      final container = ProviderContainer(
        overrides: [
          refreshCredentialStoreProvider.overrideWithValue(secureStore),
        ],
      );
      addTearDown(container.dispose);

      final tokens = container.read(accessTokenStoreProvider);
      await tokens.set('access-token-value');

      expect(tokens.token, 'access-token-value');
      expect(secureStore.value, isNull);
    },
  );

  test('refresh cookie survives a new in-memory access-token store', () async {
    final secureStore = _MemoryRefreshCredentialStore();
    final first = AccessTokenStore(secureStore: secureStore);
    await first.saveRefreshCookie('refresh_token=rotated-value');
    await first.set('short-lived-access-token');

    final afterRestart = AccessTokenStore(secureStore: secureStore);
    await afterRestart.load();

    expect(afterRestart.token, isNull);
    expect(afterRestart.refreshCookie, 'refresh_token=rotated-value');
  });

  test('a late cookie write from a cleared session is ignored', () async {
    final secureStore = _MemoryRefreshCredentialStore();
    final tokens = AccessTokenStore(secureStore: secureStore);
    final oldGeneration = tokens.sessionGeneration;

    await tokens.clear();
    await tokens.saveRefreshCookie(
      'refresh_token=late-value',
      expectedGeneration: oldGeneration,
    );

    expect(tokens.refreshCookie, isNull);
    expect(secureStore.value, isNull);
  });

  test(
    'clear removes both the in-memory token and persisted refresh cookie',
    () async {
      final secureStore = _MemoryRefreshCredentialStore();
      final tokens = AccessTokenStore(secureStore: secureStore);
      await tokens.saveRefreshCookie('refresh_token=refresh-value');
      await tokens.set('access-value');

      await tokens.clear();

      expect(tokens.token, isNull);
      expect(tokens.refreshCookie, isNull);
      expect(secureStore.value, isNull);
    },
  );
}
