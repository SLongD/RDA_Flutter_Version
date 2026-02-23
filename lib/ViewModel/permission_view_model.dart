
import 'package:flutter/material.dart';
import 'package:flutter_start/Model/permission_model.dart';
import 'package:flutter_start/service/Hive/permission_hive_service.dart';

// permission_view_model.dart
class PermissionViewModel extends ChangeNotifier {
  final PermissionHiveService _service = PermissionHiveService();
  List<PermissionModel> permissionData = [];
  bool isLoading = false;

  PermissionViewModel() {
    loadPermissions();
  }

  Future<void> loadPermissions() async {
    isLoading = true;
    notifyListeners();
    await _service.seedDefaultData();
    permissionData = await _service.getAll();
    isLoading = false;
    notifyListeners();
  }

  Future<void> addPermission(PermissionModel permission) async {
    await _service.add(permission);
    permissionData.add(permission);
    notifyListeners();
  }

  Future<void> deletePermission(String id) async {
    await _service.delete(id);
    permissionData.removeWhere((item) => item.id == id);
    notifyListeners();
  }

  Future<void> updatePermission(String id, PermissionModel permission) async {
    await _service.update(permission);
    final index = permissionData.indexWhere((item) => item.id == id);
    if (index != -1) permissionData[index] = permission;
    notifyListeners();
  }

  Future<void> updateStatus(String id, String newStatus) async {
    await _service.updateStatus(id, newStatus);
    final index = permissionData.indexWhere((item) => item.id == id);
    if (index != -1) {
      permissionData[index] = permissionData[index].copyWith(status: newStatus);
    }
    notifyListeners();
  }
}