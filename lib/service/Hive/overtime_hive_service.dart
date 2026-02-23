// lib/service/Hive/overtime_hive_service.dart
import 'package:flutter_start/Model/overtime_model.dart';
import 'package:flutter_start/Model/user_model.dart';
import 'package:flutter_start/service/Hive/hive_service.dart';
import 'package:hive/hive.dart';

class OvertimeHiveService {
  Box<OvertimeModel> get _box => HiveService.overtimeBox;
  Box<UserModel> get _userBox => HiveService.userBox;

  List<OvertimeModel> _buildDefaultData() {
    final klong = _userBox.get('KLong');

    return [
      OvertimeModel(
        id: 'OT001',
        name: 'Overtime Request',
        description: 'Complete Q4 financial report and analysis',
        requestDate: '2024-01-15',
        status: 'Approved',
        startTime: '2024-01-15T17:30:00Z',
        endTime: '2024-01-15T20:45:00Z',
        duration: '3 hours 15 minutes',
        user: klong,
        createdAt: '2024-01-15T09:23:00Z',
        updatedAt: '2024-01-16T10:15:00Z',
      ),
      OvertimeModel(
        id: 'OT002',
        name: 'Overtime Request',
        description: 'System maintenance and server updates',
        requestDate: '2024-01-18',
        status: 'Pending',
        startTime: '2024-01-18T19:00:00Z',
        endTime: '2024-01-18T22:30:00Z',
        duration: '3 hours 30 minutes',
        user: klong,
        createdAt: '2024-01-18T14:45:00Z',
        updatedAt: '2024-01-18T14:45:00Z',
      ),
      OvertimeModel(
        id: 'OT003',
        name: 'Overtime Request',
        description: 'Client presentation preparation for tomorrow\'s meeting',
        requestDate: '2024-01-20',
        status: 'Approved',
        startTime: '2024-01-20T16:00:00Z',
        endTime: '2024-01-20T19:15:00Z',
        duration: '3 hours 15 minutes',
        user: klong,
        createdAt: '2024-01-20T08:30:00Z',
        updatedAt: '2024-01-21T09:00:00Z',
      ),
      OvertimeModel(
        id: 'OT004',
        name: 'Overtime Request',
        description: 'Urgent bug fixes for production deployment',
        requestDate: '2024-01-22',
        status: 'Rejected',
        startTime: '2024-01-22T18:30:00Z',
        endTime: '2024-01-22T21:45:00Z',
        duration: '3 hours 15 minutes',
        user: klong,
        createdAt: '2024-01-22T10:15:00Z',
        updatedAt: '2024-01-23T11:30:00Z',
      ),
      OvertimeModel(
        id: 'OT005',
        name: 'Overtime Request',
        description: 'Team training session for new software implementation',
        requestDate: '2024-01-25',
        status: 'Approved',
        startTime: '2024-01-25T15:00:00Z',
        endTime: '2024-01-25T18:30:00Z',
        duration: '3 hours 30 minutes',
        user: klong,
        createdAt: '2024-01-25T07:45:00Z',
        updatedAt: '2024-01-26T08:20:00Z',
      ),
    ];
  }

  Future<void> seedDefaultData() async {
    if (_box.isEmpty) {
      for (final item in _buildDefaultData()) {
        await _box.put(item.id, item);
      }
    }
  }

  Future<List<OvertimeModel>> getAll() async => _box.values.toList();

  Future<void> add(OvertimeModel overtime) async =>
      await _box.put(overtime.id, overtime);

  Future<void> delete(String id) async => await _box.delete(id);

  Future<void> update(OvertimeModel overtime) async =>
      await _box.put(overtime.id, overtime);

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