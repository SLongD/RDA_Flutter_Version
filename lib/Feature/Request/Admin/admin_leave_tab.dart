

import 'package:flutter/material.dart';
import 'package:flutter_start/Feature/Request/Admin/admin_leave_detail.dart';
import 'package:flutter_start/ViewModel/leave_view_model.dart';
import 'package:flutter_start/Widget/admin_request_card.dart';
import 'package:provider/provider.dart';



class AdminLeaveTab extends StatelessWidget {
  const AdminLeaveTab({super.key});

  @override
  Widget build(BuildContext context) {
    final lv = context.watch<LeaveViewModel>();

    return Container(
      color: Colors.grey.shade200,
      child: MediaQuery.removePadding(
        context: context,
        removeTop: true,
        child: ListView.builder(
          itemCount: lv.leaveData.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        AdminLeaveDetail(detailData: lv.leaveData[index]),
                  ),
                );
              },
              child: AdminRequestCard(
                requestData: lv.leaveData[index],
              ),
            );
          },
        ),
      ),
    );
  }
}