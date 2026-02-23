import 'package:flutter_start/Model/leave_model.dart';
import 'package:flutter_start/Model/user_model.dart';
import 'package:flutter_start/service/Hive/hive_service.dart';
import 'package:hive/hive.dart';

class LeaveHiveService {
  Box<LeaveModel> get _box => HiveService.leaveBox;
  Box<UserModel> get _userBox => HiveService.userBox;

  List<LeaveModel> _buildDefaultData() {
    final klong = _userBox.get('KLong');

    return [
      LeaveModel(
        id: '1',
        name: 'Leave Request',
        description: 'Family vacation to Bali',
        leaveType: 'Annual Leave',
        startDate: '2025-06-10',
        endDate: '2025-06-20',
        totalDays: 10,
        status: 'Approved',
        shift: 'Morning',
        user: klong,
        createdAt: '2025-05-15',
        updatedAt: '2025-05-16',
      ),
      LeaveModel(
        id: '2',
        name: 'Leave Request',
        description: 'Medical checkup and recovery',
        leaveType: 'Sick Leave',
        startDate: '2025-03-05',
        endDate: '2025-03-07',
        totalDays: 2,
        status: 'Approved',
        shift: 'Full Day',
        user: klong,
        createdAt: '2025-03-01',
        updatedAt: '2025-03-02',
      ),
      LeaveModel(
        id: '3',
        name: 'Leave Request',
        description: 'Brother\'s wedding ceremony',
        leaveType: 'Personal Leave',
        startDate: '2025-07-15',
        endDate: '2025-07-18',
        totalDays: 3,
        status: 'Pending',
        shift: 'Afternoon',
        user: klong,
        createdAt: '2025-07-01',
        updatedAt: '2025-07-01',
      ),
      LeaveModel(
        id: '4',
        name: 'Leave Request',
        description: 'Professional development workshop',
        leaveType: 'Training',
        startDate: '2025-09-08',
        endDate: '2025-09-12',
        totalDays: 5,
        status: 'Approved',
        shift: 'Morning',
        user: klong,
        createdAt: '2025-08-20',
        updatedAt: '2025-08-21',
      ),
      LeaveModel(
        id: '5',
        name: 'Leave Request',
        description: 'Emergency family matter',
        leaveType: 'Emergency Leave',
        startDate: '2025-02-25',
        endDate: '2025-02-26',
        totalDays: 1,
        status: 'Rejected',
        shift: 'Afternoon',
        user: klong,
        createdAt: '2025-02-24',
        updatedAt: '2025-02-24',
      ),
    ];
  }

  Future<void> seedDefaultData() async {
    if (_box.isEmpty) {
      for (final leave in _buildDefaultData()) {
        await _box.put(leave.id, leave);
      }
    }
  }

  Future<List<LeaveModel>> getAll() async => _box.values.toList();

  Future<void> add(LeaveModel leave) async => await _box.put(leave.id, leave);

  Future<void> delete(String id) async => await _box.delete(id);

  Future<void> update(LeaveModel leave) async => await _box.put(leave.id, leave);

  Future<void> updateStatus(String id, String newStatus) async {
    final existing = _box.get(id);
    if (existing != null) {
      final updated = existing.copyWith(
        status: newStatus,
        updatedAt: DateTime.now().toIso8601String().split('T').first,
      );
      await _box.put(id, updated);
    }
  }
}