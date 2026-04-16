class JWTToken {
  final String token;
  final DateTime expiry;
  final String userId;

  const JWTToken({
    required this.token,
    required this.expiry,
    required this.userId,
  });

  factory JWTToken.fromJson(Map<String, dynamic> json) => JWTToken(
        token: json['token'],
        expiry: DateTime.parse(json['expiry']),
        userId: json['userId'],
      );

  Map<String, dynamic> toJson() => {
        'token': token,
        'expiry': expiry.toIso8601String(),
        'userId': userId,
      };
}
