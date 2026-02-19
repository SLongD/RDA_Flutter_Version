

import 'package:flutter/material.dart';
import 'package:flutter_start/ViewModel/over_time_view_model.dart';
import 'package:flutter_start/Widget/request_card.dart';
import 'package:flutter_start/Feature/Request/Student/overtime_detail.dart';
import 'package:provider/provider.dart';

class OvertimeTab extends StatelessWidget {
  const OvertimeTab({super.key});

  @override
  Widget build(BuildContext context) {
    final ovm = context.watch<OverTimeViewModel>();
    return Container(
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
                    builder: (context) =>
                        OvertimeDetail(detailData: ovm.overtimeData[index]),
                  ),
                );
              },
              child: RequestCard(
                requestData: ovm.overtimeData[index],
              ),
            );
          },
        ),
      )
    ); 
  }
}