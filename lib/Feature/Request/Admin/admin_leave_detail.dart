import 'package:flutter/material.dart';
import 'package:flutter_start/Feature/Request/Student/leave_tab.dart';
import 'package:flutter_start/Model/Enum/request_status_color.dart';
import 'package:flutter_start/Model/leave_model.dart';
import 'package:flutter_start/ViewModel/leave_view_model.dart';
import 'package:flutter_start/ViewModel/request_form_view_model.dart';
import 'package:flutter_start/Widget/approve_button.dart';
import 'package:flutter_start/Widget/field_label.dart';
import 'package:provider/provider.dart';

class AdminLeaveDetail extends StatefulWidget {
  final LeaveModel? detailData;

  const AdminLeaveDetail({super.key, this.detailData});
  @override
  State<StatefulWidget> createState() => _LeaveDetail();
}

class _LeaveDetail extends State<AdminLeaveDetail> {
  bool isEdit = false;
  bool isDeleted = false;
  bool isChose = false;

  DateTime? startDate;
  DateTime? endDate;

  @override
  void initState() {
    super.initState();
  }

  String _buildDurationText() {
    if (startDate == null || endDate == null) {
      return '--';
    }

    final days = endDate!.difference(startDate!).inDays + 1;
    if (days <= 0) {
      return '--';
    }

    return days == 1 ? '1 Day off' : '$days Days off';
  }

  @override
  Widget build(BuildContext context) {
    RequestStatusColor colorStatus =
        RequestStatusColor.fromStatus(widget.detailData?.status);

    return Consumer2<RequestFormViewModel, LeaveViewModel>(
        builder: (context, vm, lvm, child) {
      return LayoutBuilder(builder: (context, constraints) {
        var screenWidth = constraints.maxWidth;
        var screenHeight = constraints.maxHeight;

        return Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.grey.shade200,
            automaticallyImplyLeading: true,
            title: const Text('Leave Detail'),
            actions: [
              if (widget.detailData?.status == "Pending")
                PopupMenuButton<String>(
                  icon: const Icon(Icons.more_vert),
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  onSelected: (String value) {
                    switch (value) {
                      case 'edit':
                        setState(() {
                          isEdit = true;
                        });
                        break;
                      case 'delete':
                        // lvm.deleteLeave(widget.detailData?.id?? "No No No");
                        break;
                    }
                  },
                  offset: const Offset(0, 0),
                  menuPadding:
                      const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  itemBuilder: (BuildContext context) =>
                      <PopupMenuEntry<String>>[
                    PopupMenuItem<String>(
                      value: 'edit',
                      child: MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              isEdit = true;
                            });
                            Navigator.pop(context, 'edit');
                          },
                          child: Container(
                            padding: const EdgeInsets.fromLTRB(10, 10, 30, 10),
                            decoration: BoxDecoration(
                              //color: isEdit ? Colors.grey.shade100 : Colors.transparent,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Row(
                              children: [
                                Icon(Icons.edit, color: Colors.black),
                                SizedBox(width: 10),
                                Text('Edit',
                                    style: TextStyle(color: Colors.black)),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    PopupMenuItem<String>(
                      value: 'delete',
                      child: MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              lvm.deleteLeave(
                                  widget.detailData?.id ?? "No No No");
                              isDeleted = true;
                            });
                            Navigator.pop(context, 'delete');
                            Navigator.pop(
                              context,
                              MaterialPageRoute(
                                builder: (context) => LeaveTab(),
                              ),
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.fromLTRB(10, 10, 30, 10),
                            decoration: BoxDecoration(
                              //color: isDeleted ? Colors.grey.shade100 : Colors.transparent,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Row(
                              children: [
                                Icon(Icons.delete, color: Colors.red),
                                SizedBox(width: 10),
                                Text('Delete',
                                    style: TextStyle(color: Colors.red)),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
            ],
          ),
          body: Container(
              padding: const EdgeInsets.all(16),
              color: Colors.grey.shade200,
              child: Column(
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundImage: NetworkImage(widget.detailData?.user?.image?? "https://i.pinimg.com/736x/3d/71/4f/3d714ff27bc67039cfc70c4b28cac922.jpg")
                        ,
                      ),
                      SizedBox(width: 10),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "${widget.detailData?.user?.firstName ?? ""} ${widget.detailData?.user?.lastName ?? ""}",
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold, 
                                  fontSize: 16,
                                ),
                              ),
                              SizedBox(width: 145),
                              Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 5),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: colorStatus.getStatusBackgroundColor(),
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
                              )
                            ],
                          ),
                          Text(
                            widget.detailData?.user?.email?? "",
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          )
                        ],
                      )
                    ],
                  ),
                  const SizedBox(height: 20),
                  Divider(height: 2, thickness: 2, color: Colors.white),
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
                        Text(
                          "Leave Request Details",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.lightBlue,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            FieldLabel(
                                value:
                                    widget.detailData?.startDate ?? "No Date",
                                width: screenWidth * 0.45),
                            SizedBox(width: screenWidth * 0.04),
                            FieldLabel(
                                label: 'End Date',
                                value: widget.detailData?.endDate ?? "No Date",
                                width: screenWidth * 0.45),
                          ],
                        ),
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            FieldLabel(
                                label: "Duration",
                                value: (widget.detailData?.totalDays != null)
                                    ? '${widget.detailData!.totalDays} ${widget.detailData!.totalDays > 1 ? 'Days off' : 'Day off'}'
                                    : 'No Duration',
                                icon: Icons.alarm,
                                width: screenWidth * 0.45),
                            SizedBox(width: screenWidth * 0.04),
                            FieldLabel(
                                label: "Shift",
                                value: "Morning",
                                icon: Icons.sunny_snowing,
                                width: screenWidth * 0.45,
                                isNoIcon: false),
                          ],
                        ),
                        const SizedBox(height: 20),
                        FieldLabel(
                          label: "Reason for Leave *",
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
                  Row(
                    children: [
                      ApproveButton(
                        onTap: (){
                          setState(() {
                            lvm.updateStatus(widget.detailData?.id?? "No", "Approved");
                          });
                        },
                        width: screenWidth * 0.43),
                      SizedBox(width: screenWidth * 0.14 - 32),
                      ApproveButton(
                          title: "Reject",
                          onTap: (){
                          setState(() {
                              lvm.updateStatus(widget.detailData?.id?? "No", "Rejected");
                            });
                          },
                          backgroundColor: Colors.red,
                          icon: Icons.close,
                          width: screenWidth * 0.43),
                          
                    ],
                  ),
                ],
              )),
        );
      });
    });
  }
}
