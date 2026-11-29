import 'package:ronditrack_mobile/core/network/app_result.dart';

import 'package:ronditrack_mobile/features/auth/domain/auth_session.dart';

abstract interface class AuthRepository {
  Future<AppResult<AuthSession>> signIn(String email, String password);
  Future<AppResult<void>> signOut();
}
