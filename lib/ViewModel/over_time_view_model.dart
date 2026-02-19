

import 'package:flutter/material.dart';
import 'package:flutter_start/Model/overtime_model.dart';

class OverTimeViewModel extends ChangeNotifier{
  

  List<OvertimeModel> overtimeData =[
    OvertimeModel(
        id: 'OT001',
        name: "Overtime Request",
        description: "Complete Q4 financial report and analysis",
        requestDate: "2024-01-15",
        status: "Approved",
        startTime: "2024-01-15T17:30:00Z",
        endTime: "2024-01-15T20:45:00Z",
        duration: "2 hours",
        createdAt: "2024-01-15T09:23:00Z",
        updatedAt: "2024-01-16T10:15:00Z"
    )  ,
    OvertimeModel(
        id: "OT002",
        name: "Overtime Request",
        description: "System maintenance and server updates",
        requestDate: "2024-01-18",
        status: "Pending",
        startTime: "2024-01-18T19:00:00Z",
        endTime: "2024-01-18T22:30:00Z",
        duration: "2 hours",
        createdAt: "2024-01-18T14:45:00Z",
        updatedAt: "2024-01-18T14:45:00Z"
    ),
    OvertimeModel(
      id: "OT003",
      name: "Overtime Request",
      description: "Client presentation preparation for tomorrow's meeting",
      requestDate: "2024-01-20",
      status: "Approved",
      startTime: "2024-01-20T16:00:00Z",
      endTime: "2024-01-20T19:15:00Z",
      duration: "2 hours",
      createdAt: "2024-01-20T08:30:00Z",
      updatedAt: "2024-01-21T09:00:00Z"
    ),
    OvertimeModel( id: "OT004",
      name: "Overtime Request",
      description: "Urgent bug fixes for production deployment",
      requestDate: "2024-01-22",
      status: "Rejected",
      startTime: "2024-01-22T18:30:00Z",
      endTime: "2024-01-22T21:45:00Z",
      duration: "2 hours",
      createdAt: "2024-01-22T10:15:00Z",
      updatedAt: "2024-01-23T11:30:00Z"
    ),
    OvertimeModel(
      id: "OT005",
      name: "Overtime Request",
      description: "Team training session for new software implementation",
      requestDate: "2024-01-25",
      status: "Approved",
      startTime: "2024-01-25T15:00:00Z",
      endTime: "2024-01-25T18:30:00Z",
      duration: "2 hours",
      createdAt: "2024-01-25T07:45:00Z",
      updatedAt: "2024-01-26T08:20:00Z"
    ),
  ];

  void addOvertime(OvertimeModel overInfo){
    overtimeData.add(overInfo);
    notifyListeners();
  }

  void deleteOvertime(String overtimeID){
    overtimeData.removeWhere((item) => item.id == overtimeID);
    notifyListeners();
  }
  void updateOvertime(String overtimeID, OvertimeModel overtimeInfo){
    int index= overtimeData.indexWhere((item) => item.id == overtimeID);
    if (index != -1){
      overtimeData[index] = overtimeInfo;
    }
    notifyListeners();
  }
}
