
import 'package:flutter_start/Model/i_request_card_data.dart';

class OvertimeModel implements IRequestCardData {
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

  final String startTime;
  final String endTime;
  final String duration;
  final String createdAt;
  final String updatedAt;

  const OvertimeModel({
    required this.id,
    required this.name,
    required this.description,
    required this.requestDate,
    required this.status,
    required this.startTime,
    required this.endTime,
    required this.duration,
    required this.createdAt,
    required this.updatedAt,
  }) : requestTime = duration ;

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
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}