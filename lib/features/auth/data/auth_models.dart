class AuthUser {
  final int id;
  final String nickname;

  const AuthUser({required this.id, required this.nickname});

  factory AuthUser.fromJson(Map<String, dynamic> json) => AuthUser(
        id: (json['id'] as num).toInt(),
        nickname: json['nickname'] as String,
      );
}

class RegisterResult {
  final String accessToken;
  final String refreshToken;
  final AuthUser user;

  const RegisterResult({
    required this.accessToken,
    required this.refreshToken,
    required this.user,
  });

  factory RegisterResult.fromJson(Map<String, dynamic> json) => RegisterResult(
        accessToken: json['accessToken'] as String,
        refreshToken: json['refreshToken'] as String,
        user: AuthUser.fromJson(json['user'] as Map<String, dynamic>),
      );
}

class TokenPair {
  final String accessToken;
  final String refreshToken;

  const TokenPair({required this.accessToken, required this.refreshToken});

  factory TokenPair.fromJson(Map<String, dynamic> json) => TokenPair(
        accessToken: json['accessToken'] as String,
        refreshToken: json['refreshToken'] as String,
      );
}
