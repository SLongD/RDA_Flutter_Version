import 'package:flutter/material.dart';
import 'package:flutter_start/Feature/Request/Student/overtime_tab.dart';
import 'package:flutter_start/Model/Enum/request_status_color.dart';
import 'package:flutter_start/Model/overtime_model.dart';
import 'package:flutter_start/ViewModel/auth_viewModel.dart';
import 'package:flutter_start/ViewModel/over_time_view_model.dart';
import 'package:flutter_start/ViewModel/request_form_view_model.dart';
import 'package:flutter_start/Widget/date_pick_label.dart';
import 'package:flutter_start/Widget/field_label.dart';
import 'package:flutter_start/Widget/text_field_label.dart';
import 'package:flutter_start/Widget/time_pick_label.dart';
import 'package:flutter_start/extensions/date_time_extension.dart';
import 'package:provider/provider.dart';

class OvertimeDetail extends StatefulWidget {

  final OvertimeModel? detailData;

  const OvertimeDetail({super.key, this.detailData});

  @override
  State<StatefulWidget> createState() => _OvertimeDetail();
}

class _OvertimeDetail extends State<OvertimeDetail> {

  bool isEdit = false;
  bool isDeleted = false;

  TimeOfDay? startTime;
  TimeOfDay? endTime;
  DateTime? dateReq;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AuthViewmodel>().loadCurrentUser();
    });
  }
  
  @override
  Widget build(BuildContext context) {
    final authVM = context.watch<AuthViewmodel>();
    RequestStatusColor colorStatus = RequestStatusColor.fromStatus(widget.detailData?.status);
    return Consumer2<RequestFormViewModel, OverTimeViewModel>(builder: (context, vm, ovm, child){
      return LayoutBuilder(builder: (context, constraints) {

          var screenWidth = constraints.maxWidth;
          var screenHeight = constraints.maxHeight;

          return Scaffold(
            appBar: AppBar(
              backgroundColor: Colors.grey.shade200,
              automaticallyImplyLeading: true,
              title: const Text('Overtime Details'),
              actions: [
                if (widget.detailData?.status == "Pending") PopupMenuButton<String>(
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
                    menuPadding: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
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
                                  Text('Edit', style: TextStyle(color: Colors.black)),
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
                              ovm.deleteOvertime(widget.detailData?.id ?? "");
                              Navigator.pop(context, 'delete');
                              Navigator.pop(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      OvertimeTab(),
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
                                  Text('Delete', style: TextStyle(color: Colors.red)),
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
                          backgroundImage: NetworkImage(authVM.currentUser?.image?? "https://i.pinimg.com/736x/3d/71/4f/3d714ff27bc67039cfc70c4b28cac922.jpg"),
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
                                  "${authVM.currentUser?.firstName?? " "} ${authVM.currentUser?.lastName?? " "}",
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold, fontSize: 16),
                                ),
                                SizedBox(width: 145),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 5),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    color: colorStatus.getStatusBackgroundColor(),
                                    border: Border.all(color: colorStatus.getStatusColor()),
                                  ),
                                  child: Text(
                                    widget.detailData?.status?? 'Pending',
                                    style: TextStyle(
                                      color: colorStatus.getStatusColor(),
                                      fontSize: 12,
                                    ),
                                  ),
                                )
                              ],
                            ),
                            Text(
                              authVM.currentUser?.email?? "No Email",
                              style: TextStyle(fontSize: 12, color: Colors.grey),
                            )
                          ],
                        )
                      ],
                    ),

                    const SizedBox(height: 20),

                    Divider(
                      height: 2,
                      thickness: 2,
                      color: Colors.white
                    ),

                    const SizedBox(height: 20),

                    IntrinsicHeight(
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        height: screenHeight * 0.62,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Overtime Information",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.lightBlue,
                              ),
                            ),
                            const SizedBox(height: 10),
                            if (!isEdit) Row(
                              children: [
                                FieldLabel(label: "Start At", value: widget.detailData?.startTime?? "No Duration", icon: Icons.alarm, width: screenWidth * 0.45),
                                SizedBox(width: screenWidth * 0.04),
                                FieldLabel(label: "End At", value: widget.detailData?.endTime?? "No Duration", icon: Icons.alarm, width: screenWidth * 0.45),
                              ],
                            ),

                            if (isEdit) Row(
                              children: [
                                TimePickLabel(
                                  label: "Star Time",
                                  initialTime: startTime,
                                  onTimeChanged: (time) {
                                    setState(() {
                                      startTime = time;
                                    });
                                  },
                                ),
                                SizedBox(width: screenWidth * 0.04,),
                                TimePickLabel(
                                  label: "End Time",
                                  initialTime: endTime,
                                  onTimeChanged: (time) {
                                    setState(() {
                                      endTime = time;
                                    });
                                  },
                                )
                              ],
                            ),

                            const SizedBox(height: 20),

                            if (!isEdit) Row(
                              children: [
                                FieldLabel(label: "Duration", value: widget.detailData?.requestTime?? "No Duration", icon: Icons.alarm, width: screenWidth * 0.45),
                                SizedBox(width: screenWidth * 0.04),
                                FieldLabel(label: "Date",value: widget.detailData?.requestDate?? "No Date", width: screenWidth * 0.45),
                              ],
                            ),

                            if (isEdit) Row(
                              children: [
                                FieldLabel(label: "Duration", value: TimeOfDay.now().buildDurationText(startTime, endTime), icon: Icons.alarm, width: screenWidth * 0.45),
                                SizedBox(width: screenWidth * 0.04),
                                DatePickLabel(
                                  label: "Date",
                                  startDate: dateReq,
                                  onDateChanged: (date){
                                    dateReq = date;
                                  },
                                )
                              ],
                            ),
                            
                            const SizedBox(height: 20),
                            if (!isEdit) FieldLabel(
                              label: "Objective", 
                              value: widget.detailData?.description?? "No Reason Provided", 
                              width: double.infinity, 
                              isNoIcon: true,
                              height: screenHeight * 0.2,
                            ),

                            if (isEdit) TextFieldLabel(),

                            const SizedBox(height: 20), 

                            if (isEdit) SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: () {
                                  // Handle submit
                                  ovm.updateOvertime(
                                    widget.detailData?.id ?? "No id",
                                    OvertimeModel(
                                      id: widget.detailData?.id ?? "No id", 
                                      name: "Overtime Request", 
                                      description: vm.reasonController.text, 
                                      requestDate: dateReq?.toFormattedDate?? "No date", 
                                      status: "Pending", 
                                      startTime: startTime?.toFormattedTime?? "No time", 
                                      endTime: endTime?.toFormattedTime?? "No time", 
                                      duration: TimeOfDay.now().buildDurationText(startTime, endTime), 
                                      user: authVM.currentUser,
                                      createdAt: DateTime.now().toString(), 
                                      updatedAt: DateTime.now().toString()
                                    )
                                  );
                                  vm.reasonController.text = '';                      
                                  vm.updateMenuOpen(false);
                                  Navigator.pop(context);
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blue,
                                  padding: const EdgeInsets.symmetric(vertical: 14),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: const [
                                    Icon(Icons.send, size: 20, color: Colors.white),
                                    SizedBox(width: 10),
                                    Text(
                                      'Submit',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                          ],
                        ),
                      )
                    )
                  ],
                )
              ),
          );
        });
      }
    );
  }
}
 