

import 'package:flutter/material.dart';
import 'package:flutter_start/Feature/Request/Admin/admin_overtime_detail.dart';
import 'package:flutter_start/ViewModel/over_time_view_model.dart';
import 'package:flutter_start/Widget/admin_overtime_card.dart';
import 'package:flutter_start/Feature/Request/Student/overtime_detail.dart';
import 'package:provider/provider.dart';

final List<Map<String, dynamic>> scheduleData = [
    {
      'name': 'Vey Sievlang',
      'shift': 'Morning',
      'type': 'Weekend',
      'startTime': '08:00 am',
      'endTime': '12:00 pm',
      'duration': '4-hour',
      'color': Colors.green,
    },
    {
      'name': 'Chea Menglim',
      'shift': 'Afternoon',
      'type': 'Weekend',
      'startTime': '01:30 pm',
      'endTime': '05:30 pm',
      'duration': '2-hour',
      'color': Colors.orange,
    },
    {
      'name': 'Sovan Lynna',
      'shift': 'Evening',
      'type': 'Weekend',
      'startTime': '06:00 pm',
      'endTime': '09:00 pm',
      'duration': '3-hour',
      'color': Colors.black87,
    },
  ];

class AdminOvertimeTab extends StatelessWidget {
  const AdminOvertimeTab({super.key});

  

  @override
  Widget build(BuildContext context) {
    final ovm = context.watch<OverTimeViewModel>();
    return Container(
      padding: EdgeInsets.all(16),
      color: Colors.grey.shade200,
      child: MediaQuery.removePadding(
        context: context,
        removeTop: true,
        child: ListView.builder(
          itemCount: ovm.overtimeData.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => AdminOvertimeDetail(detailData: ovm.overtimeData[index])
                  ),
                );
              },
              child: AdminOvertimeCard(cardData: ovm.overtimeData[index]),
            );
          },
        ),
      )
    );
  }
}