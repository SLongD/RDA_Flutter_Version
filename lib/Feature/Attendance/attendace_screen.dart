import 'package:flutter/material.dart';
import 'package:flutter_start/CustomComponent/app_bar_component.dart';
import 'package:flutter_start/ViewModel/attendance_view_model.dart';
import 'package:flutter_start/Widget/attendance_card.dart';
import 'package:provider/provider.dart';

class AttendaceScreen extends StatelessWidget {
  const AttendaceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final avm = context.watch<AttendanceViewModel>();
    
    return Column(
      mainAxisSize: MainAxisSize.max,
      children: [
        Expanded(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 0, vertical: 10),
            color: Colors.grey.shade200,
            child: Scaffold(
              backgroundColor: Colors.grey.shade200,
              appBar: PreferredSize(
                preferredSize: const Size.fromHeight(250), 
                child: AppBarComponent(),
              ),
              body: Padding(
                padding: const EdgeInsets.fromLTRB(0, 0, 0, 0), 
                child: ListView.builder(
                  itemCount: avm.attendanceData.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 5),
                      child: AttendanceCard(
                        attendanceModel: avm.attendanceData[index],
                      ),
                    );
                  },
                ),
              ),
            ),
          )
        ),
      ],
    );
  }
}
