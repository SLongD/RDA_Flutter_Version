
import 'package:flutter/material.dart';
import 'package:flutter_start/ViewModel/user_view_model.dart';
import 'package:flutter_start/http/models/leave_request_reponse.dart';
import 'package:flutter_start/http/models/request/leave_request.dart';
import 'package:flutter_start/http/services/leave_request_service.dart';



class LeaveViewModel extends ChangeNotifier {

  final LeaveRequestService _leaveRequestService;

  LeaveViewModel({LeaveRequestService? leaveRequestService}) : _leaveRequestService = leaveRequestService ?? LeaveRequestService();

  ViewState _state = ViewState.idle;
  LeaveRequestReponse? _leaveRequestReponse;
  LeavePayload? _leavePayload;
  String? _errorMessage;
  String? _statusReponse;

  ViewState get state => _state;
  String? get errorMessage => _errorMessage;
  LeavePayload? get leavePayload => _leavePayload;
  LeaveRequestReponse? get leaveResponse => _leaveRequestReponse;
  String? get status => _statusReponse;


  Future<void> getAllLeaveRequest() async {
    _setState(ViewState.loading);
    try{
      _leaveRequestReponse = await _leaveRequestService.getAllLeaveRequest();
      _leavePayload = _leaveRequestReponse?.payload;
      _setState(ViewState.success);
    } catch (e) {
      _errorMessage = e.toString();
      _setState(ViewState.error);
    }

  }

  Future<void> postLeaveRequest(String? shiftType, LeaveRequest leaveRequest) async {
    _setState(ViewState.loading);
    try {
      _leaveRequestReponse = await _leaveRequestService.postLeaveRequest(shiftType, leaveRequest);
      _statusReponse = _leaveRequestReponse?.status?? "";
    } catch (e) {
      _errorMessage = e.toString();
      _setState(ViewState.error);
    }
  }
  Future<void> updateLeaveRequest(String? id, String? shiftType, LeaveRequest leaveRequest) async {
    _setState(ViewState.loading);
    try {
      _leaveRequestReponse = await _leaveRequestService.updateLeaveRequest(id, shiftType, leaveRequest);
      _statusReponse = _leaveRequestReponse?.status;
    } catch (e){
      _errorMessage = e.toString();
      _setState(ViewState.error);
    }
  }

  Future<void> deleteLeaveRequest(String? id) async{

    try {
      final respone = await _leaveRequestService.deleteLeaveRequest(id);
      _statusReponse = respone.message;
    } catch (e) {
      _errorMessage = e.toString();
      _setState(ViewState.error);
    }
  }

  void _setState(ViewState state) {
    _state = state;
    notifyListeners();
  }

}