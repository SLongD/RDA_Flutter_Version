import 'package:flutter/material.dart';
import 'package:flutter_start/Model/attendance_model.dart';
import 'package:flutter_start/service/Hive/attendance_hive_service.dart';

class AttendanceViewModel extends ChangeNotifier {
  final AttendanceHiveService _service = AttendanceHiveService();

  List<AttendanceModel> attendanceData = [];
  List<AttendanceModel> todayAttendance = [];
  AttendanceModel? todayUserRecord;
  String todayCheckStatus = 'waiting';
  bool isLoading = false;

  AttendanceViewModel() {
    loadAttendance();
  }

  Future<void> loadAttendance() async {
    isLoading = true;
    notifyListeners();
    await _service.seedDefaultData();
    attendanceData = await _service.getAll();
    todayAttendance = await _service.getAttendanceToday();
    isLoading = false;
    notifyListeners();
  }

  Future<void> changeStatus(String id, String newStatus) async {
    await _service.changeStatus(id, newStatus);
    final index = attendanceData.indexWhere((a) => a.id == id);
    if (index != -1) {
      attendanceData[index] = attendanceData[index].copyWith(status: newStatus);
      if(newStatus == 'checkedIn'){
        checkIn(id);
      } else {
        checkOut(id);
      }
    }
    notifyListeners();
  }

  Future<void> getTodayAttendence() async {
    todayUserRecord =  await _service.getTodayAttendanceForUser();
    notifyListeners();
  }

  Future<void> checkIn(String id) async {
    await _service.checkIn(id);
    attendanceData = await _service.getAll();
    todayAttendance = await _service.getAttendanceToday();
    notifyListeners();
  }

  Future<void> checkOut(String id) async {
    await _service.checkOut(id);
    attendanceData = await _service.getAll();
    todayAttendance = await _service.getAttendanceToday();
    notifyListeners();
  }

  // In AttendanceViewModel
Future<void> loadTodayStatus() async {
  todayUserRecord = await _service.getTodayAttendanceForUser();
  todayCheckStatus = await _service.getTodayCheckStatus();
  notifyListeners();
}

  // Future<void> checkIn(String id) async {
  //   await _service.checkIn(id);
  //   await loadTodayStatus(id);
  //   attendanceData = await _service.getAll();
  //   notifyListeners();
  // }

  // Future<void> checkOut(String id) async {
  //   await _service.checkOut(id);
  //   await loadTodayStatus(id);
  //   attendanceData = await _service.getAll();
  //   notifyListeners();
  // }
}