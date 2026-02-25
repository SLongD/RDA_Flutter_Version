import 'package:flutter/material.dart';
import 'package:flutter_start/Model/Enum/request_status_color.dart';
import 'package:flutter_start/Model/overtime_model.dart';
import 'package:flutter_start/ViewModel/over_time_view_model.dart';
import 'package:flutter_start/ViewModel/request_form_view_model.dart';
import 'package:flutter_start/Widget/approve_button.dart';
import 'package:flutter_start/Widget/field_label.dart';
import 'package:flutter_start/Widget/student_overtime_card.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';

class AdminOvertimeDetail extends StatefulWidget {
  final OvertimeModel? detailData;

  const AdminOvertimeDetail({super.key, this.detailData});

  @override
  State<StatefulWidget> createState() => _AdminOvertimeDetail();
}

class _AdminOvertimeDetail extends State<AdminOvertimeDetail> {
  bool isEdit = false;
  bool isDeleted = false;

  TimeOfDay? startTime;
  TimeOfDay? endTime;
  DateTime? dateReq;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    RequestStatusColor colorStatus =
        RequestStatusColor.fromStatus(widget.detailData?.status);
    return Consumer2<RequestFormViewModel, OverTimeViewModel>(
        builder: (context, vm, ovm, child) {
      return LayoutBuilder(builder: (context, constraints) {
        var screenWidth = constraints.maxWidth;
        var screenHeight = constraints.maxHeight;

        return Scaffold(
            backgroundColor: Colors.grey.shade200,
            appBar: AppBar(
              surfaceTintColor: Colors.grey.shade200,
              backgroundColor: Colors.grey.shade200,
              automaticallyImplyLeading: true,
              title: const Text('Overtime Details'),
            ),
            body: SingleChildScrollView(
              child: Container(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
                  color: Colors.grey.shade200,
                  child: Column(
                    children: [
                      IntrinsicHeight(
                          child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        //height: screenHeight * 0.62,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  "Overtime Information",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.lightBlue,
                                  ),
                                ),
                                Spacer(),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 5),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    color:
                                        colorStatus.getStatusBackgroundColor(),
                                    border: Border.all(
                                        color: colorStatus.getStatusColor()),
                                  ),
                                  child: Text(
                                    widget.detailData?.status ?? 'Pending',
                                    style: TextStyle(
                                      color: colorStatus.getStatusColor(),
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 20),
                            Divider(
                                height: 2,
                                thickness: 2,
                                color: Colors.grey.shade100),
                            const SizedBox(height: 20),
                            Row(
                              children: [
                                FieldLabel(
                                    label: "Stand By Instructor",
                                    value: "Ly Meng",
                                    icon: Icons.person,
                                    width: screenWidth * 0.45),
                                SizedBox(width: screenWidth * 0.04),
                                FieldLabel(
                                    label: "Date",
                                    value: "17 Feb, 2026",
                                    icon: Icons.date_range,
                                    width: screenWidth * 0.45),
                              ],
                            ),
                            const SizedBox(height: 20),
                            Row(
                              children: [
                                FieldLabel(
                                    label: "Start At",
                                    value: widget.detailData?.startTime ??
                                        "No Duration",
                                    icon: Icons.alarm,
                                    width: screenWidth * 0.45),
                                SizedBox(width: screenWidth * 0.04),
                                FieldLabel(
                                    label: "End At",
                                    value: widget.detailData?.endTime ??
                                        "No Duration",
                                    icon: Icons.alarm,
                                    width: screenWidth * 0.45),
                              ],
                            ),
                            const SizedBox(height: 20),
                            Row(
                              children: [
                                FieldLabel(
                                  label: "Duration",
                                  value: widget.detailData?.duration ??
                                      "No Duration",
                                  icon: Icons.alarm,
                                ),
                              ],
                            ),
                            const SizedBox(height: 20),
                            Row(
                              children: [
                                FieldLabel(
                                  label: "Type",
                                  value: "Week Day",
                                  icon: Icons.note,
                                ),
                              ],
                            ),
                            const SizedBox(height: 20),
                            FieldLabel(
                              label: "Objective",
                              value: widget.detailData?.description ??
                                  "No Reason Provided",
                              width: double.infinity,
                              isNoIcon: true,
                              height: screenHeight * 0.2,
                            ),
                          ],
                        ),
                      )),
                      const SizedBox(height: 20),
                      IntrinsicHeight(
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    "Member",
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.lightBlue,
                                    ),
                                  ),
                                  Spacer(),
                                  Row(
                                    children: [
                                      Icon(LucideIcons.users),
                                      const SizedBox(width: 5),
                                      Text(
                                        "Attendees",
                                        style: TextStyle(
                                            fontSize: 16, color: Colors.black),
                                      )
                                    ],
                                  )
                                ],
                              ),
                              const SizedBox(height: 10),
                              Divider(
                                height: 2,
                                thickness: 2,
                                color: Colors.grey.shade100,
                              ),
                              //const SizedBox(height: 10),
                              Container(
                                //padding: EdgeInsets.all(0),
                                color: Colors.white,
                                height: 400, // Fixed height
                                child: ListView.builder(
                                  padding: EdgeInsets.only(top: 0),
                                  itemCount: 5,
                                  itemBuilder: (context, index) {
                                    return StudentOvertimeCard(requestData: ovm.overtimeData[index]);
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Row(
                        children: [
                          ApproveButton(
                            onTap: (){
                              setState(() {
                                ovm.updateStatus(widget.detailData?.id?? "No", "Approved");
                              });
                              Navigator.pop(context);
                            },
                            width: screenWidth * 0.43),
                          SizedBox(width: screenWidth * 0.14 - 32),
                          ApproveButton(
                              title: "Reject",
                              onTap: (){
                                setState(() {
                                  ovm.updateStatus(widget.detailData?.id?? "No", "Rejected");
                                });
                                Navigator.pop(context);
                              },
                              backgroundColor: Colors.red,
                              icon: Icons.close,
                              width: screenWidth * 0.43),
                        ],
                      ),
                    ],
                  )),
            ));
      });
    });
  }
}
