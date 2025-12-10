class User {
  final int id;
  final String email;
  final String fullName;
  final String? phoneNumber;
  final String userType; // 'user' or 'provider'

  User({
    required this.id,
    required this.email,
    required this.fullName,
    this.phoneNumber,
    required this.userType,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      email: json['email'],
      fullName: json['full_name'],
      phoneNumber: json['phone_number'],
      userType: json['user_type'] ?? 'user',
    );
  }
}

class AuthResponse {
  final String accessToken;
  final String tokenType;
  final User? user;

  AuthResponse({
    required this.accessToken,
    required this.tokenType,
    this.user,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      accessToken: json['access_token'],
      tokenType: json['token_type'],
      user: json['user'] != null ? User.fromJson(json['user']) : null,
    );
  }
}
