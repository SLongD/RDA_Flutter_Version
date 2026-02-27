

class LoginPayload {
  final String accessToken;
  final String refreshToken;
  final String role;

  LoginPayload({
    required this.accessToken,
    required this.refreshToken,
    required this.role,
  });

  factory LoginPayload.fromJson(Map<String, dynamic> json) => LoginPayload(
        accessToken: json['accessToken'],
        refreshToken: json['refreshToken'],
        role: json['role'],
      );
}

class LoginResponse {
  final String message;
  final String status;
  final String requestedTime;
  final LoginPayload payload;

  LoginResponse({
    required this.message,
    required this.status,
    required this.requestedTime,
    required this.payload,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) => LoginResponse(
        message: json['message'],
        status: json['status'],
        requestedTime: json['requestedTime'],
        payload: LoginPayload.fromJson(json['payload']),
      );
}