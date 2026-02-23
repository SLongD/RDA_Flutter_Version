

import 'package:flutter/material.dart';
import 'package:flutter_start/Model/overtime_model.dart';
import 'package:flutter_start/service/Hive/overtime_hive_service.dart';

// overtime_view_model.dart
class OverTimeViewModel extends ChangeNotifier {
  final OvertimeHiveService _service = OvertimeHiveService();
  List<OvertimeModel> overtimeData = [];
  bool isLoading = false;

  OverTimeViewModel() {
    loadOvertimes();
  }

  Future<void> loadOvertimes() async {
    isLoading = true;
    notifyListeners();
    await _service.seedDefaultData();
    overtimeData = await _service.getAll();
    isLoading = false;
    notifyListeners();
  }

  Future<void> addOvertime(OvertimeModel overtime) async {
    await _service.add(overtime);
    overtimeData.add(overtime);
    notifyListeners();
  }

  Future<void> deleteOvertime(String id) async {
    await _service.delete(id);
    overtimeData.removeWhere((item) => item.id == id);
    notifyListeners();
  }

  Future<void> updateOvertime(String id, OvertimeModel overtime) async {
    await _service.update(overtime);
    final index = overtimeData.indexWhere((item) => item.id == id);
    if (index != -1) overtimeData[index] = overtime;
    notifyListeners();
  }

  Future<void> updateStatus(String id, String newStatus) async {
    await _service.updateStatus(id, newStatus);
    final index = overtimeData.indexWhere((item) => item.id == id);
    if (index != -1) {
      overtimeData[index] = overtimeData[index].copyWith(status: newStatus);
    }
    notifyListeners();
  }
}