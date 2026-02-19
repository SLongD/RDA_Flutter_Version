

import 'package:flutter_start/Model/i_request_card_data.dart';

class LeaveModel implements IRequestCardData {
  @override
  final String id;
  
  @override
  final String name; 
  
  @override
  final String description; 
  
  @override
  final String requestDate; 

  @override
  final String status;
  
  @override
  final String requestTime; 
  
  final String leaveType;
  final String startDate;
  final String endDate;
  final int totalDays;
  final String shift;
  final String createdAt;
  final String updatedAt;

  const LeaveModel({
    required this.id,
    required this.name,
    required this.description,
    required this.leaveType,
    required this.startDate,
    required this.endDate,
    required this.totalDays,
    required this.status,
    required this.shift,
    required this.createdAt,
    required this.updatedAt,
  }) : requestDate = startDate,
       requestTime = endDate; 

  String get durationDisplay => '$totalDays day${totalDays > 1 ? 's' : ''}';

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
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }

  @override
  String toString() {
    return 'LeaveModel(id: $id, name: $name, status: $status, days: $totalDays)';
  }
}