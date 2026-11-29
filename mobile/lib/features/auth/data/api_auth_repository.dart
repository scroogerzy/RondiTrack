import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ronditrack_mobile/core/network/access_token_store.dart';
import 'package:ronditrack_mobile/core/network/app_result.dart';
import 'package:ronditrack_mobile/core/network/failure.dart';
import 'package:ronditrack_mobile/core/network/rondi_api.dart';
import 'package:ronditrack_mobile/features/auth/domain/auth_repository.dart';
import 'package:ronditrack_mobile/features/auth/domain/auth_session.dart';

class ApiAuthRepository implements AuthRepository {
  new(this.api, this.tokens);

  final RondiApi api;
  final AccessTokenStore tokens;

  @override
  Future<AppResult<AuthSession>> signIn(String email, String password) async {
    try {
      final response = await api.login(email, password);
      final token = response['accessToken']?.toString();
      if (token == null || token.isEmpty) {
        throw const FormatException('The API did not return an access token.');
      }

      tokens.token = token;
      final home = await api.home();
      final expiresAt = DateTime.parse(response['expiresAt'].toString())
          .toUtc();
      return Success(
        AuthSession(
          userId: home['currentUserId'].toString(),
          email: email,
          expiresAt: expiresAt,
        ),
      );
    } on Object catch (error) {
      tokens.clear();
      return Failed(mapFailure(error));
    }
  }

  @override
  Future<AppResult<void>> signOut() async {
    try {
      await api.logout();
      return const Success(null);
    } on Object catch (_) {
      // Local sign-out succeeds even if the server cannot be reached.
      return const Success(null);
    } finally {
      tokens.clear();
    }
  }
}

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return ApiAuthRepository(
    ref.watch(rondiApiProvider),
    ref.watch(accessTokenStoreProvider),
  );
});
