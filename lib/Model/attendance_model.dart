

class AttendanceModel {
  final String? id;
  final String? attendanceDate;
  final String? status;
  final String? checkInTime;
  final String? checkOutTime;
  final String? createAt;
  final String? updateAt;

  const AttendanceModel({
    this.id,
    this.attendanceDate,
    this.status,
    this.checkInTime,
    this.checkOutTime,
    this.createAt,
    this.updateAt,
  });

  factory AttendanceModel.fromJson(Map<String, dynamic> json) {
    return switch (json) {
      {
        'id': String? id,
        'attendanceDate': String? attendanceDate,
        'status': String? status,
        'checkInTime': String? checkInTime,
        'checkOutTime': String? checkOutTime,
        'createAt': String? createAt,
        'updateAt': String? updateAt,
      } =>
        AttendanceModel(
          id: id,
          attendanceDate: attendanceDate,
          status: status,
          checkInTime: checkInTime,
          checkOutTime: checkOutTime,
          createAt: createAt,
          updateAt: updateAt
        ),
      _ => throw const FormatException('Failed to load attendance.'),
    };
  }
}