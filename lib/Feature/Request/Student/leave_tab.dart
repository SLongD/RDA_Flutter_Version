

import 'package:flutter/material.dart';
import 'package:flutter_start/ViewModel/leave_view_model.dart';
import 'package:flutter_start/Widget/request_card.dart';
import 'package:flutter_start/Feature/Request/Student/leave_detail.dart';
import 'package:provider/provider.dart';



class LeaveTab extends StatelessWidget {
  const LeaveTab({super.key});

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
                        LeaveDetail(detailData: lv.leaveData[index]),
                  ),
                );
              },
              child: RequestCard(
                requestData: lv.leaveData[index],
              ),
            );
          },
        ),
      ),
    );
  }
}