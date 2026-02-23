
import 'package:flutter/material.dart';
import 'package:flutter_start/Model/i_request_card_data.dart';
import 'package:flutter_start/Model/user_model.dart';
import 'package:hive/hive.dart';

part 'overtime_model.g.dart';

@HiveType(typeId: 3)
class OvertimeModel extends HiveObject implements IRequestCardData {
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
  final String startTime;

  @HiveField(7)
  final String endTime;

  @HiveField(8)
  final String duration;

  @HiveField(9)
  final UserModel? user;

  @HiveField(10)
  final String createdAt;

  @HiveField(11)
  final String updatedAt;

  OvertimeModel({
    required this.id,
    required this.name,
    required this.description,
    required this.requestDate,
    required this.status,
    required this.startTime,
    required this.endTime,
    required this.duration,
    required this.user,
    required this.createdAt,
    required this.updatedAt,
  }) : requestTime = duration ;

  OvertimeModel copyWith({
  String? id,
  String? name,
  String? description,
  String? requestDate,
  String? status,
  String? startTime,
  String? endTime,
  String? duration,
  UserModel? user,
  String? createdAt,
  String? updatedAt,
}) {
  return OvertimeModel(
    id: id ?? this.id,
    name: name ?? this.name,
    description: description ?? this.description,
    requestDate: requestDate ?? this.requestDate,
    status: status ?? this.status,
    startTime: startTime ?? this.startTime,
    endTime: endTime ?? this.endTime,
    duration: duration ?? this.duration,
    user: user ?? this.user,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
}

  factory OvertimeModel.fromJson(Map<String, dynamic> json) {
    return OvertimeModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      requestDate: json['requestDate']?.toString() ?? json['request_date']?.toString() ?? '',
      status: json['status']?.toString() ?? 'Pending',
      //requestTime: json['requestTime']?.toString() ?? json['request_time']?.toString() ?? '',
      startTime: json['startTime']?.toString() ?? json['start_time']?.toString() ?? '',
      endTime: json['endTime']?.toString()?? json['end_time']?.toString() ?? '',
      duration: json['duration']?.toString()?? '',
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
      'request_date': requestDate,
      'status': status,
      //'request_time': requestTime,
      'start_time': startTime,
      'end_time': endTime,
      'duration': duration,
      'user': user,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}