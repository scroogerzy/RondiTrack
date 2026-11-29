import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ronditrack_mobile/core/auth/auth_redirect.dart';
import 'package:ronditrack_mobile/features/auth/auth_session.dart';
import 'package:ronditrack_mobile/features/navigation/app_routes.dart';

class AuthRefreshNotifier extends ChangeNotifier {
  void refresh() => notifyListeners();
}

final authRefreshListenableProvider = Provider<AuthRefreshNotifier>((ref) {
  final notifier = AuthRefreshNotifier();
  ref.listen(appSignedInProvider, (previous, next) => notifier.refresh());
  ref.onDispose(notifier.dispose);
  return notifier;
});

final appRouterProvider = Provider<GoRouter>((ref) {
  final refresh = ref.watch(authRefreshListenableProvider);
  final router = GoRouter(
    routes: $appRoutes,
    initialLocation: '/home',
    refreshListenable: refresh,
    redirect: (context, state) {
      return authRedirect(
        isSignedIn: ref.read(appSignedInProvider),
        location: state.uri.path,
        rememberedLocation: state.uri.queryParameters['from'],
      );
    },
  );
  ref.onDispose(router.dispose);
  return router;
});
