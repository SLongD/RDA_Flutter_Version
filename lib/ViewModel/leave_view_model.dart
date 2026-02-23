// lib/ViewModel/leave_view_model.dart

import 'package:flutter/material.dart';
import 'package:flutter_start/Model/leave_model.dart';
import 'package:flutter_start/service/Hive/leave_hive_service.dart';


class LeaveViewModel extends ChangeNotifier {
  final LeaveHiveService _service = LeaveHiveService();

  List<LeaveModel> leaveData = [];
  bool isLoading = false;

  LeaveViewModel() {
    loadLeaves();
  }

  Future<void> loadLeaves() async {
    isLoading = true;
    notifyListeners();

    await _service.seedDefaultData();
    leaveData = await _service.getAll();

    isLoading = false;
    notifyListeners();
  }

  Future<void> addLeave(LeaveModel leaveInfo) async {
    await _service.add(leaveInfo);
    leaveData.add(leaveInfo);
    notifyListeners();
  }

  Future<void> deleteLeave(String leaveID) async {
    await _service.delete(leaveID);
    leaveData.removeWhere((item) => item.id == leaveID);
    notifyListeners();
  }

  Future<void> updateLeave(String leaveID, LeaveModel leaveInfo) async {
    await _service.update(leaveInfo);
    final index = leaveData.indexWhere((item) => item.id == leaveID);
    if (index != -1) {
      leaveData[index] = leaveInfo;
    }
    notifyListeners();
  }

  /// Update only the status field
  Future<void> updateStatus(String leaveID, String newStatus) async {
    await _service.updateStatus(leaveID, newStatus);
    final index = leaveData.indexWhere((item) => item.id == leaveID);
    if (index != -1) {
      leaveData[index] = leaveData[index].copyWith(status: newStatus);
    }
    notifyListeners();
  }
}