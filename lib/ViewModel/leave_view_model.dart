
import 'package:flutter/material.dart';
import 'package:flutter_start/Model/leave_model.dart';

class LeaveViewModel extends ChangeNotifier {
  List<LeaveModel> leaveData = [
    LeaveModel(
      id: '1',
      name: 'Leave Request',
      description: 'Family vacation to Bali',
      leaveType: 'Annual Leave',
      startDate: '2025-06-10',
      endDate: '2025-06-20',
      totalDays: 10,
      status: 'Approved',
      shift: 'Moring',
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
      createdAt: '2025-02-24',
      updatedAt: '2025-02-24',
    ),
  ];

  void addLeave(LeaveModel leaveInfo){
    leaveData.add(leaveInfo);
    notifyListeners();
  }
  void deleteLeave(String leaveID){
    leaveData.removeWhere((item) => item.id == leaveID);
    notifyListeners();
  }
  void updateLeave(String leaveID, LeaveModel leaveInfo){
    int index = leaveData.indexWhere((item) => item.id == leaveID);
    if (index != -1) {
      leaveData[index] = leaveInfo;
    }
    notifyListeners();
  }
}