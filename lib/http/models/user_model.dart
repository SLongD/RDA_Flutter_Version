import 'package:json_annotation/json_annotation.dart';

part 'user_model.g.dart';

@JsonSerializable()
class UserModel {
  final Payload payload;

  UserModel({required this.payload});

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);
}

@JsonSerializable()
class Payload {
  final String userId;
  final String fullName;
  final String email;
  final String createdAt;
  final String updatedAt;
  final UserInfo userInfo;

  Payload({
    required this.userId,
    required this.fullName,
    required this.email,
    required this.createdAt,
    required this.updatedAt,
    required this.userInfo,
  });

  factory Payload.fromJson(Map<String, dynamic> json) =>
      _$PayloadFromJson(json);

  Map<String, dynamic> toJson() => _$PayloadToJson(this);
}

@JsonSerializable()
class UserInfo {
  final String role;

  @JsonKey(name: 'class')
  final String userClass;

  final String image_url;
  final String university;

  UserInfo({
    required this.role,
    required this.userClass,
    required this.image_url,
    required this.university,
  });

  factory UserInfo.fromJson(Map<String, dynamic> json) =>
      _$UserInfoFromJson(json);

  Map<String, dynamic> toJson() => _$UserInfoToJson(this);
}