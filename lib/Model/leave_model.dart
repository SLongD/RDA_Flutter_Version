import 'package:flutter_start/Model/user_model.dart';
import 'package:hive/hive.dart';
import 'package:flutter_start/Model/i_request_card_data.dart';

part 'leave_model.g.dart';

@HiveType(typeId: 1)
class LeaveModel extends HiveObject implements IRequestCardData {
  @HiveField(0)
  @override
  final String id;

  @HiveField(1)
  @override
  final String name;

  @HiveField(2)
  @override
  final String description;

  @HiveField(3)
  @override
  final String requestDate;

  @HiveField(4)
  @override
  final String status;

  @HiveField(5)
  @override
  final String requestTime;

  @HiveField(6)
  final String leaveType;

  @HiveField(7)
  final String startDate;

  @HiveField(8)
  final String endDate;

  @HiveField(9)
  final int totalDays;

  @HiveField(10)
  final String shift;

  @HiveField(11)
  final UserModel? user;

  @HiveField(12)
  final String createdAt;

  @HiveField(13)
  final String updatedAt;


  LeaveModel({
    required this.id,
    required this.name,
    required this.description,
    required this.leaveType,
    required this.startDate,
    required this.endDate,
    required this.totalDays,
    required this.status,
    required this.shift,
    required this.user,
    required this.createdAt,
    required this.updatedAt,
  })  : requestDate = startDate,
        requestTime = endDate;

  String get durationDisplay => '$totalDays day${totalDays > 1 ? 's' : ''}';

  LeaveModel copyWith({
    String? id,
    String? name,
    String? description,
    String? leaveType,
    String? startDate,
    String? endDate,
    int? totalDays,
    String? status,
    String? shift,
    UserModel? user,
    String? createdAt,
    String? updatedAt,
  }) {
    return LeaveModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      leaveType: leaveType ?? this.leaveType,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      totalDays: totalDays ?? this.totalDays,
      status: status ?? this.status,
      shift: shift ?? this.shift,
      user: user ?? this.user,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  factory LeaveModel.fromJson(Map<String, dynamic> json) {
    return LeaveModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? json['leave_type']?.toString() ?? 'Leave Request',
      description: json['description']?.toString() ?? json['reason']?.toString() ?? '',
      leaveType: json['leaveType']?.toString() ?? json['leave_type']?.toString() ?? '',
      startDate: json['startDate']?.toString() ?? json['start_date']?.toString() ?? '',
      endDate: json['endDate']?.toString() ?? json['end_date']?.toString() ?? '',
      totalDays: int.tryParse(json['totalDays']?.toString() ?? json['total_days']?.toString() ?? '0') ?? 0,
      status: json['status']?.toString() ?? 'Pending',
      shift: json['shift']?.toString() ?? '',
      user: json['user'] ?? [],
      createdAt: json['createdAt']?.toString() ?? json['created_at']?.toString() ?? '',
      updatedAt: json['updatedAt']?.toString() ?? json['updated_at']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'leave_type': leaveType,
      'start_date': startDate,
      'end_date': endDate,
      'total_days': totalDays,
      'status': status,
      'shift': shift,
      'user': user,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }

  @override
  String toString() => 'LeaveModel(id: $id, name: $name, status: $status, days: $totalDays)';
}