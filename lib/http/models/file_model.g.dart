// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'file_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FileModel _$FileModelFromJson(Map<String, dynamic> json) => FileModel(
      payload: Payload.fromJson(json['payload'] as Map<String, dynamic>),
    )
      ..message = json['message'] as String?
      ..status = json['status'] as String?
      ..requestedTime = json['requestedTime'] as String?;

Map<String, dynamic> _$FileModelToJson(FileModel instance) => <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
      'requestedTime': instance.requestedTime,
      'payload': instance.payload,
    };

Payload _$PayloadFromJson(Map<String, dynamic> json) => Payload(
      fileName: json['fileName'] as String?,
      fileType: json['fileType'] as String?,
      fileUrl: json['fileUrl'] as String?,
      fileSize: (json['fileSize'] as num?)?.toInt(),
    );

Map<String, dynamic> _$PayloadToJson(Payload instance) => <String, dynamic>{
      'fileName': instance.fileName,
      'fileType': instance.fileType,
      'fileUrl': instance.fileUrl,
      'fileSize': instance.fileSize,
    };
