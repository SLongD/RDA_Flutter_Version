
import 'package:json_annotation/json_annotation.dart';

part 'file_model.g.dart';

@JsonSerializable()
class FileModel {

  String? message;
  String? status;
  String? requestedTime;

  final Payload payload;

  FileModel({required this.payload});

  factory FileModel.fromJson(Map<String, dynamic> json) =>
      _$FileModelFromJson(json);

  Map<String, dynamic> toJson() => _$FileModelToJson(this);
}
@JsonSerializable()
class Payload {
  final String? fileName;
  final String? fileType;
  final String? fileUrl;
  final int? fileSize;

  Payload({
    required this.fileName,
    required this.fileType,
    required this.fileUrl,
    required this.fileSize
  });

  factory Payload.fromJson(Map<String, dynamic> json) =>
      _$PayloadFromJson(json);

  Map<String, dynamic> toJson() => _$PayloadToJson(this);
}