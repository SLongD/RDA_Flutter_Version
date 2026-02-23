// lib/service/Hive/permission_hive_service.dart
import 'package:flutter_start/Model/permission_model.dart';
import 'package:flutter_start/Model/user_model.dart';
import 'package:flutter_start/service/Hive/hive_service.dart';
import 'package:hive/hive.dart';

class PermissionHiveService {
  Box<PermissionModel> get _box => HiveService.permissionBox;
  Box<UserModel> get _userBox => HiveService.userBox;

  List<PermissionModel> _buildDefaultData() {
    final klong = _userBox.get('KLong');

    return [
      PermissionModel(
        id: '1',
        name: 'Medical Appointment',
        description: 'Annual health checkup at City Hospital',
        category: 'Medical',
        requestDate: '2025-02-15',
        status: 'Pending',
        requestTime: '9:00 AM',
        shift: 'Morning',
        user: klong,
        createdAt: '2025-02-10',
        updatedAt: '2025-02-10',
      ),
      PermissionModel(
        id: '2',
        name: 'Family Emergency',
        description: 'Need to pick up child from school due to illness',
        category: 'Personal',
        requestDate: '2025-02-16',
        status: 'Approved',
        requestTime: '2:30 PM',
        shift: 'Afternoon',
        user: klong,
        createdAt: '2025-02-11',
        updatedAt: '2025-02-12',
      ),
      PermissionModel(
        id: '3',
        name: 'Bank Visit',
        description: 'Important document signing at main branch',
        category: 'Financial',
        requestDate: '2025-02-18',
        status: 'Rejected',
        requestTime: '11:00 AM',
        shift: 'Morning',
        user: klong,
        createdAt: '2025-02-12',
        updatedAt: '2025-02-13',
      ),
      PermissionModel(
        id: '4',
        name: 'Dentist Appointment',
        description: 'Routine dental cleaning and examination',
        category: 'Medical',
        requestDate: '2025-02-20',
        status: 'Pending',
        requestTime: '3:00 PM',
        shift: 'Afternoon',
        user: klong,
        createdAt: '2025-02-13',
        updatedAt: '2025-02-13',
      ),
      PermissionModel(
        id: '5',
        name: 'Car Repair',
        description: 'Vehicle maintenance at service center',
        category: 'Personal',
        requestDate: '2025-02-22',
        status: 'Approved',
        requestTime: '10:30 AM',
        shift: 'Morning',
        user: klong,
        createdAt: '2025-02-14',
        updatedAt: '2025-02-14',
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

  Future<List<PermissionModel>> getAll() async => _box.values.toList();

  Future<void> add(PermissionModel permission) async =>
      await _box.put(permission.id, permission);

  Future<void> delete(String id) async => await _box.delete(id);

  Future<void> update(PermissionModel permission) async =>
      await _box.put(permission.id, permission);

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