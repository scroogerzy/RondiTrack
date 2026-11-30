import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ronditrack_mobile/core/network/access_token_store.dart';
import 'package:ronditrack_mobile/core/network/failure.dart';
import 'package:ronditrack_mobile/core/network/rondi_api.dart';
import 'package:ronditrack_mobile/features/activity/data/activity_repository.dart';
import 'package:ronditrack_mobile/features/auth/auth_restore_state.dart';
import 'package:ronditrack_mobile/features/home/data/home_repository.dart';
import 'package:ronditrack_mobile/features/home/presentation/home_controller.dart';
import 'package:ronditrack_mobile/features/invites/data/invite_repository.dart';
import 'package:ronditrack_mobile/features/payouts/presentation/payout_order_controller.dart';

class AuthSession {
  const new({
    required this.userId,
    required this.email,
    required this.expiresAt,
  });

  final String userId;
  final String email;
  final DateTime expiresAt;
}

final authSessionProvider =
    NotifierProvider<AuthSessionController, AuthSession?>(
      AuthSessionController.new,
    );

class AuthSessionController extends Notifier<AuthSession?> {
  late RondiApi _api;
  late AccessTokenStore _tokens;
  bool _restoring = false;
  bool _disposed = false;

  /// Clears every account-scoped in-memory provider before another person can
  /// use this device. The providers are reloaded under the next account.
  void _invalidateAccountScopedState() {
    ref
      ..invalidate(homeControllerProvider)
      ..invalidate(homeRepositoryProvider)
      ..invalidate(stokvelDetailProvider)
      ..invalidate(activityFeedProvider)
      ..invalidate(activityRepositoryProvider)
      ..invalidate(payoutOrderProvider)
      ..invalidate(payoutOrderRepositoryProvider)
      ..invalidate(invitePreviewProvider);
  }

  @override
  AuthSession? build() {
    _disposed = false;
    _api = ref.watch(rondiApiProvider);
    _tokens = ref.watch(accessTokenStoreProvider);
    _tokens.onCleared = () {
      if (_disposed) return;
      _invalidateAccountScopedState();
      state = null;
      ref
          .read(authRestoreStateProvider.notifier)
          .setPhase(AuthRestorePhase.signedOut);
    };
    ref.onDispose(() {
      _disposed = true;
      _tokens.onCleared = null;
    });

    // Do not notify another provider while this Notifier is still building.
    // AuthRestoreController starts in `checking`; restoration begins after
    // this build has returned and Riverpod has completed initialization.
    scheduleMicrotask(() {
      if (!_disposed) unawaited(_restoreSession());
    });
    return null;
  }

  Future<void> retryRestore() => _restoreSession();

  Future<void> _restoreSession() async {
    if (_restoring) return;
    _restoring = true;
    final restoreState = ref.read(authRestoreStateProvider.notifier);
    var generation = _tokens.sessionGeneration;

    try {
      await _tokens.load();
      if (_disposed || generation != _tokens.sessionGeneration) return;

      final cookie = _tokens.refreshCookie;
      if (cookie == null || cookie.isEmpty) {
        await _tokens.clear();
        state = null;
        restoreState.setPhase(AuthRestorePhase.signedOut);
        return;
      }

      restoreState.setPhase(AuthRestorePhase.restoring);
      generation = _tokens.sessionGeneration;
      final response = await _api.refresh();
      if (_disposed || generation != _tokens.sessionGeneration) return;

      final token = response['accessToken']?.toString();
      final expiry = DateTime.tryParse(response['expiresAt']?.toString() ?? '')
          ?.toUtc();
      if (token == null || token.isEmpty || expiry == null) {
        throw const FormatException('Refresh returned an incomplete token.');
      }

      await _tokens.set(
        token,
        expiresAtUtc: expiry,
        expectedGeneration: generation,
      );
      if (_disposed || generation != _tokens.sessionGeneration) return;

      final home = await _api.home();
      if (_disposed || generation != _tokens.sessionGeneration) return;
      final userId = home['currentUserId']?.toString();
      if (userId == null || userId.isEmpty) {
        throw const FormatException('The account response is incomplete.');
      }

      _invalidateAccountScopedState();
      state = AuthSession(userId: userId, email: '', expiresAt: expiry);
      restoreState.setPhase(AuthRestorePhase.signedIn);
    } on Object catch (error) {
      if (_disposed || generation != _tokens.sessionGeneration) return;

      if (_isRefreshUnauthorized(error)) {
        await _tokens.clear();
        state = null;
        restoreState.setPhase(AuthRestorePhase.signedOut);
        return;
      }

      // Network, 403, 429, 5xx and malformed-response failures do not destroy
      // a potentially valid refresh credential. The user can retry or sign out.
      state = null;
      restoreState.setPhase(
        AuthRestorePhase.restoreFailed,
        message: mapFailure(error).message,
      );
    } finally {
      _restoring = false;
    }
  }

  bool _isRefreshUnauthorized(Object error) =>
      error is DioException &&
      error.requestOptions.path.endsWith('/api/v1/auth/refresh') &&
      error.response?.statusCode == 401;

  Future<void> signIn(String email, String password) async {
    final generation = _tokens.sessionGeneration;
    try {
      final response = await _api.login(email.trim(), password);
      if (generation != _tokens.sessionGeneration) return;
      final token = response['accessToken']?.toString();
      final expiry = DateTime.tryParse(response['expiresAt']?.toString() ?? '')
          ?.toUtc();
      if (token == null || token.isEmpty || expiry == null) {
        throw const FormatException(
          'The API did not return a valid access token.',
        );
      }

      await _tokens.set(
        token,
        expiresAtUtc: expiry,
        expectedGeneration: generation,
      );
      if (generation != _tokens.sessionGeneration) return;

      final home = await _api.home();
      if (generation != _tokens.sessionGeneration) return;
      final userId = home['currentUserId']?.toString();
      if (userId == null || userId.isEmpty) {
        throw const FormatException('The account response is incomplete.');
      }

      _invalidateAccountScopedState();
      state = AuthSession(
        userId: userId,
        email: email.trim(),
        expiresAt: expiry,
      );
      ref
          .read(authRestoreStateProvider.notifier)
          .setPhase(AuthRestorePhase.signedIn);
    } on Object catch (error) {
      if (generation == _tokens.sessionGeneration) {
        await _tokens.clear();
        state = null;
        ref
            .read(authRestoreStateProvider.notifier)
            .setPhase(AuthRestorePhase.signedOut);
        throw mapFailure(error);
      }
    }
  }

  Future<void> signOut() async {
    // Capture the cookie, clear all account-scoped memory, and invalidate the
    // local session before waiting for secure storage or network revocation.
    final refreshCookie = _tokens.refreshCookie;
    _invalidateAccountScopedState();
    state = null;
    ref
        .read(authRestoreStateProvider.notifier)
        .setPhase(AuthRestorePhase.signedOut);
    await _tokens.clear();
    if (refreshCookie == null || refreshCookie.isEmpty) return;

    try {
      await _api
          .logout(refreshCookie: refreshCookie)
          .timeout(const Duration(seconds: 2));
    } on Object catch (_) {
      // Local sign-out is final even when server-side revocation is offline.
    }
  }
}
