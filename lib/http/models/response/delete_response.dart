
class DeleteResponse {
  String? message;
  String? status;
  String? requestedTime;

  DeleteResponse({
    this.message,
    this.status,
    this.requestedTime
  });

  factory DeleteResponse.fromJson(Map<String, dynamic> json) => DeleteResponse(
        message: json['message'],
        status: json['status'],
        requestedTime: json['requestedTime'],
      );
}