import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ronditrack_mobile/core/auth/auth_redirect.dart';
import 'package:ronditrack_mobile/features/auth/auth_restore_state.dart';
import 'package:ronditrack_mobile/features/auth/auth_session.dart';
import 'package:ronditrack_mobile/features/auth/presentation/register_screen.dart';
import 'package:ronditrack_mobile/features/auth/presentation/session_restore_screen.dart';
import 'package:ronditrack_mobile/features/navigation/app_routes.dart';

class AuthRefreshNotifier extends ChangeNotifier {
  void refresh() => notifyListeners();
}

final authRefreshListenableProvider = Provider<AuthRefreshNotifier>((ref) {
  final notifier = AuthRefreshNotifier();
  ref
    ..listen(authSessionProvider, (previous, next) => notifier.refresh())
    ..listen(authRestoreStateProvider, (previous, next) => notifier.refresh())
    ..onDispose(notifier.dispose);
  return notifier;
});

final appRouterProvider = Provider<GoRouter>((ref) {
  final refresh = ref.watch(authRefreshListenableProvider);
  final router = GoRouter(
    routes: [
      ...$appRoutes,
      GoRoute(
        path: '/register',
        builder: (context, state) =>
            RegisterScreen(from: state.uri.queryParameters['from']),
      ),
      GoRoute(
        path: '/session',
        builder: (context, state) => const SessionRestoreScreen(),
      ),
    ],
    initialLocation: '/home',
    refreshListenable: refresh,
    redirect: (context, state) {
      final session = ref.read(authSessionProvider);
      final restore = ref.read(authRestoreStateProvider);
      final path = state.uri.path;
      final remembered = state.uri.queryParameters['from'];

      if (session != null) {
        if (path == '/session' ||
            path == '/sign-in' ||
            path == '/register' ||
            path == '/') {
          return authRedirect(
            isSignedIn: true,
            location: path,
            rememberedLocation: remembered,
          );
        }
        return null;
      }

      if (restore.phase != AuthRestorePhase.signedOut) {
        if (path == '/session') return null;
        final signedOutDestination = authRedirect(
          isSignedIn: false,
          location: path,
          rememberedLocation: remembered,
        );
        final from =
            Uri.tryParse(signedOutDestination ?? '')?.queryParameters['from'] ??
            remembered;
        return Uri(
          path: '/session',
          queryParameters: from == null ? null : {'from': from},
        ).toString();
      }

      return authRedirect(
        isSignedIn: false,
        location: path,
        rememberedLocation: remembered,
      );
    },
  );
  ref.onDispose(router.dispose);
  return router;
});
