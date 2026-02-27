
import 'package:flutter_start/http/api_service.dart';
import 'package:flutter_start/http/base_dio.dart';
import 'package:flutter_start/http/models/leave_request_reponse.dart';
import 'package:flutter_start/http/models/request/leave_request.dart';
import 'package:flutter_start/http/models/response/delete_response.dart';

class LeaveRequestService {
  final ApiService _apiService;

  LeaveRequestService() : _apiService  = ApiService(BaseDio.getInstance());

  Future<LeaveRequestReponse> getAllLeaveRequest () async {
    final response = await _apiService.getAllLeaveRequest();
    return response;
  }

  Future<LeaveRequestReponse> postLeaveRequest (String? shiftType, LeaveRequest leaveRequest) async {
    final response = await _apiService.postLeaveRequest(shiftType, leaveRequest);
    return response;
  }

  Future<LeaveRequestReponse> updateLeaveRequest (String? id, String? shiftType, LeaveRequest leaveRequest) async {
    final response = await _apiService.updateLeaveRequest(id, shiftType, leaveRequest);
    return response;
  }

  Future<DeleteResponse> deleteLeaveRequest(String? id) async {
    final response = await _apiService.deleteLeaveRequest(id);
    return response;
  }

}