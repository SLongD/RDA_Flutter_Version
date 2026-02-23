import 'package:flutter_start/Model/user_model.dart';
import 'package:hive/hive.dart';

part 'attendance_model.g.dart';

@HiveType(typeId: 4)
class AttendanceModel extends HiveObject {
  @HiveField(0)
  final String? id;

  @HiveField(1)
  final String? attendanceDate;

  @HiveField(2)
  final String? status;

  @HiveField(3)
  final String? checkInTime;

  @HiveField(4)
  final String? checkOutTime;

  @HiveField(5)
  final UserModel? user;

  @HiveField(6)
  final String? createAt;

  @HiveField(7)
  final String? updateAt;

  AttendanceModel({
    this.id,
    this.attendanceDate,
    this.status,
    this.checkInTime,
    this.checkOutTime,
    this.user,
    this.createAt,
    this.updateAt,
  });

  AttendanceModel copyWith({
    String? id,
    String? attendanceDate,
    String? status,
    String? checkInTime,
    String? checkOutTime,
    UserModel? user,
    String? createAt,
    String? updateAt,
  }) {
    return AttendanceModel(
      id: id ?? this.id,
      attendanceDate: attendanceDate ?? this.attendanceDate,
      status: status ?? this.status,
      checkInTime: checkInTime ?? this.checkInTime,
      checkOutTime: checkOutTime ?? this.checkOutTime,
      user: user ?? this.user,
      createAt: createAt ?? this.createAt,
      updateAt: updateAt ?? this.updateAt,
    );
  }

  factory AttendanceModel.fromJson(Map<String, dynamic> json) {
    return AttendanceModel(
      id: json['id']?.toString(),
      attendanceDate: json['attendanceDate']?.toString(),
      status: json['status']?.toString(),
      checkInTime: json['checkInTime']?.toString(),
      checkOutTime: json['checkOutTime']?.toString(),
      user: json['user']?? [],
      createAt: json['createAt']?.toString(),
      updateAt: json['updateAt']?.toString(),
    );
  }
}