import 'package:flutter_start/Model/i_request_card_data.dart';

class RequestTabModel implements IRequestCardData {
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

  final String createdAt;
  final String updatedAt;

  const RequestTabModel({
    required this.id,
    required this.name,
    required this.description,
    required this.requestDate,
    required this.status,
    required this.requestTime,
    required this.createdAt,
    required this.updatedAt,
  });

  factory RequestTabModel.fromJson(Map<String, dynamic> json) {
    return RequestTabModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      requestDate: json['requestDate']?.toString() ?? json['request_date']?.toString() ?? '',
      status: json['status']?.toString() ?? 'Pending',
      requestTime: json['requestTime']?.toString() ?? json['request_time']?.toString() ?? '',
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
      'request_time': requestTime,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}