import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Persists only the rotating refresh cookie, never an access token.
abstract interface class RefreshCredentialStore {
  Future<String?> readRefreshCookie();
  Future<void> writeRefreshCookie(String value);
  Future<void> deleteRefreshCookie();
}

/// Production refresh-cookie storage backed by the platform secure store.
class FlutterSecureRefreshCredentialStore implements RefreshCredentialStore {
  const new({this._storage = const FlutterSecureStorage()});

  static const _refreshKey = 'ronditrack.refresh_cookie';
  final FlutterSecureStorage _storage;

  @override
  Future<String?> readRefreshCookie() => _storage.read(key: _refreshKey);

  @override
  Future<void> writeRefreshCookie(String value) =>
      _storage.write(key: _refreshKey, value: value);

  @override
  Future<void> deleteRefreshCookie() => _storage.delete(key: _refreshKey);
}

/// Access tokens and their expiry stay in memory. Only the refresh cookie is
/// persisted. [onCleared] lets the auth controller invalidate its session.
class AccessTokenStore {
  factory AccessTokenStore({required RefreshCredentialStore secureStore}) =>
      AccessTokenStore._withStore(secureStore);

  AccessTokenStore._withStore(this._secureStore);

  final RefreshCredentialStore _secureStore;
  String? token;
  DateTime? expiresAtUtc;
  String? _refreshCookie;
  Future<void>? _loading;
  Future<void> _storageQueue = Future<void>.value();
  int _sessionGeneration = 0;
  void Function()? onCleared;

  String? get refreshCookie => _refreshCookie;
  int get sessionGeneration => _sessionGeneration;

  Future<void> _enqueue(Future<void> Function() operation) {
    final next = _storageQueue.then((_) => operation());
    _storageQueue = next.catchError((Object _) {});
    return next;
  }

  Future<void> load() {
    final existing = _loading;
    if (existing != null) return existing;
    final generation = _sessionGeneration;
    late final Future<void> future;
    future =
        _enqueue(() async {
          final cookie = await _secureStore.readRefreshCookie();
          if (generation == _sessionGeneration) _refreshCookie = cookie;
        }).catchError((Object error, StackTrace stackTrace) {
          if (identical(_loading, future)) _loading = null;
          Error.throwWithStackTrace(error, stackTrace);
        });
    _loading = future;
    return future;
  }

  /// Sets an access token in memory only. [expectedGeneration] prevents a
  /// response from an old session from restoring credentials after sign-out.
  Future<void> set(
    String? value, {
    DateTime? expiresAtUtc,
    int? expectedGeneration,
  }) async {
    if (expectedGeneration != null &&
        expectedGeneration != _sessionGeneration) {
      return;
    }
    token = value == null || value.isEmpty ? null : value;
    this.expiresAtUtc = token == null ? null : expiresAtUtc?.toUtc();
  }

  Future<void> saveRefreshCookie(
    String? value, {
    int? expectedGeneration,
  }) async {
    await load();
    await _enqueue(() async {
      if (expectedGeneration != null &&
          expectedGeneration != _sessionGeneration) {
        return;
      }
      if (value == null || value.isEmpty) {
        await _secureStore.deleteRefreshCookie();
        _refreshCookie = null;
      } else {
        await _secureStore.writeRefreshCookie(value);
        _refreshCookie = value;
      }
      _loading = Future<void>.value();
    });
  }

  /// Invalidates in-flight session work and removes local credentials before
  /// any caller attempts a network logout.
  Future<void> clear() async {
    final hadCredentials = token != null || _refreshCookie != null;
    ++_sessionGeneration;
    token = null;
    expiresAtUtc = null;
    _refreshCookie = null;
    if (hadCredentials) onCleared?.call();
    final deletion = _enqueue(() async {
      await _secureStore.deleteRefreshCookie();
      _refreshCookie = null;
    });
    _loading = deletion;
    await deletion;
  }
}

final refreshCredentialStoreProvider = Provider<RefreshCredentialStore>(
  (ref) => const FlutterSecureRefreshCredentialStore(),
);

final accessTokenStoreProvider = Provider<AccessTokenStore>(
  (ref) =>
      AccessTokenStore(secureStore: ref.watch(refreshCredentialStoreProvider)),
);
