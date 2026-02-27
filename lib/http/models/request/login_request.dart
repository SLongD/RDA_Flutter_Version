
class LoginRequest {
  final String email;
  final String password;
  final String deviceId;
  final String fcmToken;

  LoginRequest({
    required this.email,
    required this.password,
    required this.deviceId,
    required this.fcmToken,
  });

  Map<String, dynamic> toJson() => {
        'email': email,
        'password': password,
        'deviceId': deviceId,
        'fcmToken': fcmToken,
      };
}