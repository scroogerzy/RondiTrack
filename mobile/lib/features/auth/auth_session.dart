import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ronditrack_mobile/core/auth/fake_auth.dart';
import 'package:ronditrack_mobile/core/data/app_data_mode.dart';
import 'package:ronditrack_mobile/core/network/access_token_store.dart';
import 'package:ronditrack_mobile/core/network/app_result.dart';
import 'package:ronditrack_mobile/features/auth/data/api_auth_repository.dart';
import 'package:ronditrack_mobile/features/auth/domain/auth_session.dart';

export 'domain/auth_session.dart';

final authSessionProvider =
    NotifierProvider<AuthSessionController, AuthSession?>(
      AuthSessionController.new,
    );

class AuthSessionController extends Notifier<AuthSession?> {
  late AccessTokenStore _tokens;

  @override
  AuthSession? build() {
    _tokens = ref.watch(accessTokenStoreProvider);
    _tokens.onCleared = () => state = null;
    ref.onDispose(() => _tokens.onCleared = null);
    return null;
  }

  Future<void> signIn(String email, String password) async {
    state = (await ref.read(authRepositoryProvider).signIn(email, password))
        .unwrap();
  }

  Future<void> signOut() async {
    (await ref.read(authRepositoryProvider).signOut()).unwrap();
    state = null;
  }
}

/// A single auth view for routing and presentation, backed by the selected
/// data mode. Tests can switch personas without trying to reach the API.
final appSignedInProvider = Provider<bool>((ref) {
  if (ref.watch(appDataModeProvider) == AppDataMode.fake) {
    return ref.watch(fakeAuthProvider).isSignedIn;
  }
  return ref.watch(authSessionProvider) != null;
});

Future<void> signOutFromApp(WidgetRef ref) async {
  if (ref.read(appDataModeProvider) == AppDataMode.fake) {
    ref.read(fakeAuthProvider.notifier).signOut();
  } else {
    await ref.read(authSessionProvider.notifier).signOut();
  }
}
