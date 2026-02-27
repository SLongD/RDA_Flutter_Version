
class LogoutRequest {
  String? refreshToken;

  LogoutRequest({
    this.refreshToken,
  });

  Map<String, dynamic> toJson() => {
    'refreshToken' : refreshToken
  };
}