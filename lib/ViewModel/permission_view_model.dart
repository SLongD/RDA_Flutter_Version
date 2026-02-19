
import 'package:flutter/material.dart';
import 'package:flutter_start/Model/permission_model.dart';

class PermissionViewModel extends ChangeNotifier {

  List<PermissionModel> permissionData = [
    PermissionModel(
      id: '1',
      name: 'Medical Appointment',
      description: 'Annual health checkup at City Hospital',
      category: 'Medical',
      requestDate: '2025-02-15',
      status: 'Pending',
      requestTime: '9:00 AM',
      shift: 'Morning',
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
      createdAt: '2025-02-14',
      updatedAt: '2025-02-14',
    ),
  ];

  void addPermission(PermissionModel permission) {
    permissionData.add(permission);
    notifyListeners();
  }
  void deletePermission(String permissionId){
    permissionData.removeWhere((item) => item.id == permissionId);
    notifyListeners();
  }

  void updatePermission(String permissionId, PermissionModel permission) {
    int index = permissionData.indexWhere((item) => item.id == permissionId);

    if (index != -1) {
      permissionData[index] = permission;
    }
    notifyListeners();
  }


}