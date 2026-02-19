

import 'package:flutter/material.dart';
import 'package:flutter_start/Model/attendance_model.dart';

class AttendanceViewModel extends ChangeNotifier {
  
  List<AttendanceModel> attendanceData = [
    AttendanceModel(
      id: "1",
      attendanceDate: "2026-02-10",
      status: "Present",
      checkInTime: "08:55:00",
      checkOutTime: "17:05:00",
      createAt: "2026-02-10T08:55:00Z",
      updateAt: "2026-02-10T17:05:00Z"
    ),
    AttendanceModel(
      id: "2",
      attendanceDate: "2026-02-10",
      status: "Late",
      checkInTime: "09:30:00",
      checkOutTime: "17:10:00",
      createAt: "2026-02-10T09:30:00Z",
      updateAt: "2026-02-10T17:10:00Z"
    ),
    AttendanceModel(
      id: "3",
      attendanceDate: "2026-02-11",
      status: "Absent",
      checkInTime: null,
      checkOutTime: null,
      createAt: "2026-02-11T00:00:00Z",
      updateAt: "2026-02-11T00:00:00Z"
    ),
    AttendanceModel(
      id: "4",
      attendanceDate: "2026-02-11",
      status: "Present",
      checkInTime: "09:00:00",
      checkOutTime: "18:00:00",
      createAt: "2026-02-11T09:00:00Z",
      updateAt: "2026-02-11T18:00:00Z"
    ),
    AttendanceModel(
      id: "5",
      attendanceDate: "2026-02-12",
      status: "Late",
      checkInTime: "09:15:00",
      checkOutTime: "17:30:00",
      createAt: "2026-02-12T09:15:00Z",
      updateAt: "2026-02-12T17:30:00Z"
    ),
    AttendanceModel(
      id: "6",
      attendanceDate: "2026-02-12",
      status: "Present",
      checkInTime: "08:50:00",
      checkOutTime: "17:15:00",
      createAt: "2026-02-12T08:50:00Z",
      updateAt: "2026-02-12T17:15:00Z"
    ),
    AttendanceModel(
      id: "7",
      attendanceDate: "2026-02-13",
      status: "Absent",
      checkInTime: null,
      checkOutTime: null,
      createAt: "2026-02-13T00:00:00Z",
      updateAt: "2026-02-13T00:00:00Z"
    )
  ];

}