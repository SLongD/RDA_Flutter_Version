


import 'package:flutter_start/Model/i_request_card_data.dart';
import 'package:flutter_start/http/models/pagination_model.dart';
import 'package:json_annotation/json_annotation.dart';
part 'leave_request_reponse.g.dart';

@JsonSerializable()
class LeaveRequestReponse {
  String? message;
  String? status;
  String? requestedTime;

  final LeavePayload payload;
  LeaveRequestReponse({required this.payload});

  factory LeaveRequestReponse.fromJson(Map<String, dynamic> json) =>
      _$LeaveRequestReponseFromJson(json);

  Map<String, dynamic> toJson() => _$LeaveRequestReponseToJson(this);
}

@JsonSerializable()
class LeavePayload {
  final List<Item> items;
  final PaginationModel pagination;

  LeavePayload({required this.items, required this.pagination});
  factory LeavePayload.fromJson(Map<String, dynamic> json) =>
      _$LeavePayloadFromJson(json);

  Map<String, dynamic> toJson() => _$LeavePayloadToJson(this);
}

@JsonSerializable()
class Item {
    String? leaveId;
    String? startedDate;
    String? endedDate;
    String? shiftType;
    String? reason;
    String? statusType;
    String? createdAt;
    String? updatedAt;

    Item({
        required this.leaveId,
        required this.startedDate,
        required this.endedDate,
        required this.shiftType,
        required this.reason,
        required this.statusType,
        required this.createdAt,
        required this.updatedAt,
    });

  factory Item.fromJson(Map<String, dynamic> json) =>
      _$ItemFromJson(json);

  Map<String, dynamic> toJson() => _$ItemToJson(this);

}