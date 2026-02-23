import 'package:flutter_start/Model/i_request_card_data.dart';
import 'package:flutter_start/Model/user_model.dart';
import 'package:hive/hive.dart';

part 'permission_model.g.dart';

@HiveType(typeId: 2)
class PermissionModel extends HiveObject implements IRequestCardData {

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
  
  // Additional fields specific to PermissionModel
  @HiveField(6)
  final String category;

  @HiveField(7)
  final String shift;

  @HiveField(8)
  final UserModel? user;

  @HiveField(9)
  final String createdAt;

  @HiveField(10)
  final String updatedAt;

  PermissionModel({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.requestDate,
    required this.status,
    required this.user,
    required this.requestTime,
    required this.shift,

    required this.createdAt,
    required this.updatedAt,
  });

  PermissionModel copyWith({
  String? id,
  String? name,
  String? description,
  String? category,
  String? requestDate,
  String? status,
  String? requestTime,
  String? shift,
  UserModel? user,
  String? createdAt,
  String? updatedAt,
}) {
  return PermissionModel(
    id: id ?? this.id,
    name: name ?? this.name,
    description: description ?? this.description,
    category: category ?? this.category,
    requestDate: requestDate ?? this.requestDate,
    status: status ?? this.status,
    requestTime: requestTime ?? this.requestTime,
    shift: shift ?? this.shift,
    user: user ?? this.user,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
}

  // Factory constructor for API integration
  factory PermissionModel.fromJson(Map<String, dynamic> json) {
    return PermissionModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      category: json['category']?.toString() ?? '',
      requestDate: json['requestDate']?.toString() ?? json['request_date']?.toString() ?? '',
      status: json['status']?.toString() ?? 'Pending',
      requestTime: json['requestTime']?.toString() ?? json['request_time']?.toString() ?? '',
      shift: json['shift']?.toString() ?? '',
      user: json['user'] ?? [],
      createdAt: json['createdAt']?.toString() ?? json['created_at']?.toString() ?? '',
      updatedAt: json['updatedAt']?.toString() ?? json['updated_at']?.toString() ?? '',
    );
  }

  // For sending data to API
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'category': category,
      'request_date': requestDate, // Use snake_case for API
      'status': status,
      'request_time': requestTime,
      'shift': shift,
      'user': user,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }

  @override
  String toString() {
    return 'PermissionModel(id: $id, name: $name, status: $status, requestDate: $requestDate)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PermissionModel && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}