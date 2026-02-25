import 'package:flutter_start/Model/attendance_model.dart';
import 'package:flutter_start/Model/user_model.dart';
import 'package:flutter_start/service/Hive/hive_service.dart';
import 'package:hive/hive.dart';

class AttendanceHiveService {
  Box<AttendanceModel> get _box => HiveService.attendanceBox;
  Box<UserModel> get _userBox => HiveService.userBox;

  List<AttendanceModel> _defaultData() {
    final klong = _userBox.get('KLong');
    return [
      AttendanceModel(
        id: '1',
        attendanceDate: '2026-02-10',
        status: 'Present',
        checkInTime: '08:55:00',
        checkOutTime: '17:05:00',
        user: klong,
        createAt: '2026-02-10T08:55:00Z',
        updateAt: '2026-02-10T17:05:00Z',
      ),
      AttendanceModel(
        id: '2',
        attendanceDate: '2026-02-10',
        status: 'Late',
        checkInTime: '09:30:00',
        checkOutTime: '17:10:00',
        user: klong,
        createAt: '2026-02-10T09:30:00Z',
        updateAt: '2026-02-10T17:10:00Z',
      ),
      AttendanceModel(
        id: '3',
        attendanceDate: '2026-02-11',
        status: 'Absent',
        checkInTime: null,
        checkOutTime: null,
        user: klong,
        createAt: '2026-02-11T00:00:00Z',
        updateAt: '2026-02-11T00:00:00Z',
      ),
      AttendanceModel(
        id: '4',
        attendanceDate: '2026-02-11',
        status: 'Present',
        checkInTime: '09:00:00',
        checkOutTime: '18:00:00',
        user: klong,
        createAt: '2026-02-11T09:00:00Z',
        updateAt: '2026-02-11T18:00:00Z',
      ),
      AttendanceModel(
        id: '5',
        attendanceDate: '2026-02-12',
        status: 'Late',
        checkInTime: '09:15:00',
        checkOutTime: '17:30:00',
        user: klong,
        createAt: '2026-02-12T09:15:00Z',
        updateAt: '2026-02-12T17:30:00Z',
      ),
      AttendanceModel(
        id: '6',
        attendanceDate: '2026-02-12',
        status: 'Present',
        checkInTime: '08:50:00',
        checkOutTime: '17:15:00',
        user: klong,
        createAt: '2026-02-12T08:50:00Z',
        updateAt: '2026-02-12T17:15:00Z',
      ),
      AttendanceModel(
        id: '7',
        attendanceDate: '2026-02-13',
        status: 'Absent',
        checkInTime: null,
        checkOutTime: null,
        user: klong,
        createAt: '2026-02-13T00:00:00Z',
        updateAt: '2026-02-13T00:00:00Z',
      ),
    ];
  }

  Future<void> seedDefaultData() async {
    if (_box.isEmpty) {
      for (final item in _defaultData()) {
        await _box.put(item.id, item);
      }
    }
  }

  // Get all attendance records
  Future<List<AttendanceModel>> getAll() async => _box.values.toList();

  // Get today's attendance records
  Future<List<AttendanceModel>> getAttendanceToday() async {
    final today = DateTime.now();
    final todayStr =
        '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';
    return _box.values.where((a) => a.attendanceDate == todayStr).toList();
  }

  // Change status
  Future<void> changeStatus(String id, String newStatus) async {
    final existing = _box.get(id);
    if (existing != null) {
      final updated = existing.copyWith(
        status: newStatus,
        updateAt: DateTime.now().toIso8601String(),
      );
      await _box.put(id, updated);
    }
  }

  // Check In — creates a new attendance record for today
  Future<void> checkIn(String id) async {
    final now = DateTime.now();
    final todayStr =
        '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
    final timeStr =
        '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}:${now.second.toString().padLeft(2, '0')}';

    final existing = _box.get(id);

    if (existing != null) {
      // Update existing record
      final updated = existing.copyWith(
        checkInTime: timeStr,
        status: 'Present',
        updateAt: now.toIso8601String(),
      );
      await _box.put(id, updated);
    } else {
      // Create new record
      final newRecord = AttendanceModel(
        id: id,
        attendanceDate: todayStr,
        status: 'Present',
        checkInTime: timeStr,
        checkOutTime: null,
        createAt: now.toIso8601String(),
        updateAt: now.toIso8601String(),
      );
      await _box.put(id, newRecord);
    }
  }

  // Check Out — updates checkOutTime on existing record
  Future<void> checkOut(String id) async {
    final existing = _box.get(id);
    if (existing != null) {
      final now = DateTime.now();
      final timeStr =
          '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}:${now.second.toString().padLeft(2, '0')}';
      final updated = existing.copyWith(
        checkOutTime: timeStr,
        updateAt: now.toIso8601String(),
      );
      await _box.put(id, updated);
    }
  }

  // Get current user's today attendance record
  Future<AttendanceModel?> getTodayAttendanceForUser() async {
    final today = DateTime.now();
    final todayStr =
        '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';

    try {
      return _box.values.firstWhere(
        (a) => a.attendanceDate == todayStr,
      );
    } catch (_) {
      return null;
    }
  }

// Get check status for today: 'waiting', 'checkedIn', 'checkedOut'
  // In AttendanceHiveService
  Future<String> getTodayCheckStatus() async {
    final record = await getTodayAttendanceForUser();
    if (record == null) return 'waiting';
    if (record.checkInTime != null && record.checkOutTime == null) return 'checkedIn';
    if (record.checkInTime != null && record.checkOutTime != null) return 'checkedOut';
    return 'waiting';
  }
}
