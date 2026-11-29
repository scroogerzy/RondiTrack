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
