// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leave_request_reponse.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LeaveRequestReponse _$LeaveRequestReponseFromJson(Map<String, dynamic> json) =>
    LeaveRequestReponse(
      payload: LeavePayload.fromJson(json['payload'] as Map<String, dynamic>),
    )
      ..message = json['message'] as String?
      ..status = json['status'] as String?
      ..requestedTime = json['requestedTime'] as String?;

Map<String, dynamic> _$LeaveRequestReponseToJson(
        LeaveRequestReponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
      'requestedTime': instance.requestedTime,
      'payload': instance.payload,
    };

LeavePayload _$LeavePayloadFromJson(Map<String, dynamic> json) => LeavePayload(
      items: (json['items'] as List<dynamic>)
          .map((e) => Item.fromJson(e as Map<String, dynamic>))
          .toList(),
      pagination:
          PaginationModel.fromJson(json['pagination'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LeavePayloadToJson(LeavePayload instance) =>
    <String, dynamic>{
      'items': instance.items,
      'pagination': instance.pagination,
    };

Item _$ItemFromJson(Map<String, dynamic> json) => Item(
      leaveId: json['leaveId'] as String?,
      startedDate: json['startedDate'] as String?,
      endedDate: json['endedDate'] as String?,
      shiftType: json['shiftType'] as String?,
      reason: json['reason'] as String?,
      statusType: json['statusType'] as String?,
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
    );

Map<String, dynamic> _$ItemToJson(Item instance) => <String, dynamic>{
      'leaveId': instance.leaveId,
      'startedDate': instance.startedDate,
      'endedDate': instance.endedDate,
      'shiftType': instance.shiftType,
      'reason': instance.reason,
      'statusType': instance.statusType,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
    };
