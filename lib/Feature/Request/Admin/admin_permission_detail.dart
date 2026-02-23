import 'package:flutter/material.dart';
import 'package:flutter_start/Feature/Request/Student/permission_tab.dart';
import 'package:flutter_start/Model/Enum/request_status_color.dart';
import 'package:flutter_start/Model/permission_model.dart';
import 'package:flutter_start/ViewModel/permission_view_model.dart';
import 'package:flutter_start/ViewModel/request_form_view_model.dart';
import 'package:flutter_start/Widget/approve_button.dart';
import 'package:flutter_start/Widget/category_label.dart';
import 'package:flutter_start/Widget/check_box_label.dart';
import 'package:flutter_start/Widget/date_pick_label.dart';
import 'package:flutter_start/Widget/field_label.dart';
import 'package:flutter_start/Widget/text_field_label.dart';
import 'package:flutter_start/Widget/time_pick_label.dart';
import 'package:flutter_start/extensions/date_time_extension.dart';
import 'package:provider/provider.dart';

class AdminPermissionDetail extends StatefulWidget {
  final PermissionModel? detailData;

  const AdminPermissionDetail({super.key, this.detailData});

  @override
  State<StatefulWidget> createState() => _AdminPermissionDetail();
}

class _AdminPermissionDetail extends State<AdminPermissionDetail> {
  bool isEdit = false;
  bool isDeleted = false;
  DateTime? requestDate;
  TimeOfDay? arrivedTime;
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    RequestStatusColor colorStatus =
        RequestStatusColor.fromStatus(widget.detailData?.status);
    return Consumer2<RequestFormViewModel, PermissionViewModel>(
        builder: (context, vm, pvm, child) {
      return LayoutBuilder(builder: (context, constraints) {
        var screenWidth = constraints.maxWidth;
        var screenHeight = constraints.maxHeight;

        return Scaffold(
            backgroundColor: Colors.grey.shade200,
            appBar: AppBar(
              backgroundColor: Colors.grey.shade200,
              automaticallyImplyLeading: true,
              title: const Text('Permission Details'),
            ),
            body: SingleChildScrollView(
              child: Container(
                  padding: const EdgeInsets.all(16),
                  color: Colors.grey.shade200,
                  child: Column(
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 30,
                            backgroundImage: NetworkImage(widget
                                    .detailData?.user?.image ??
                                "https://i.pinimg.com/736x/3d/71/4f/3d714ff27bc67039cfc70c4b28cac922.jpg"),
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
                                      color: colorStatus
                                          .getStatusBackgroundColor(),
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
                                widget.detailData?.user?.email ?? "No Email",
                                style:
                                    TextStyle(fontSize: 12, color: Colors.grey),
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
                        //height: screenHeight * 0.70,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Request Information",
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
                                    label: "Date",
                                    value: widget.detailData?.requestDate ??
                                        "No Date",
                                    width: screenWidth * 0.45),
                                SizedBox(width: screenWidth * 0.04),
                                FieldLabel(
                                    label: "Request Type",
                                    value: widget.detailData?.category ??
                                        "No Category",
                                    icon: Icons.grid_view_rounded,
                                    width: screenWidth * 0.45,
                                    isNoIcon: false),
                              ],
                            ),

                            const SizedBox(height: 20),
                            Row(
                              children: [
                                FieldLabel(
                                    label: "Arrive Time",
                                    value: widget.detailData?.requestTime ??
                                        "No Duration",
                                    icon: Icons.alarm,
                                    width: screenWidth * 0.45),
                                SizedBox(width: screenWidth * 0.04),
                                FieldLabel(
                                    label: 'Shift',
                                    value:
                                        widget.detailData?.shift ?? "No Shift",
                                    isNoIcon: true),
                              ],
                            ),
                            //const SizedBox(height: 20),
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
                      SizedBox(height: 20),
                      Row(
                        children: [
                          ApproveButton(
                              onTap: () {
                                setState(() {
                                  pvm.updateStatus(
                                      widget.detailData?.id ?? "No",
                                      "Approved");
                                });
                              },
                              width: screenWidth * 0.43),
                          SizedBox(width: screenWidth * 0.14 - 32),
                          ApproveButton(
                              title: "Reject",
                              onTap: () {
                                setState(() {
                                  pvm.updateStatus(
                                      widget.detailData?.id ?? "No",
                                      "Approved");
                                });
                              },
                              backgroundColor: Colors.red,
                              icon: Icons.close,
                              width: screenWidth * 0.43),
                        ],
                      )
                    ],
                  )),
            ));
      });
    });
  }
}
