import 'package:flutter/material.dart';
import 'package:flutter_start/Feature/Request/Student/permission_tab.dart';
import 'package:flutter_start/Model/Enum/request_status_color.dart';
import 'package:flutter_start/Model/permission_model.dart';
import 'package:flutter_start/ViewModel/auth_viewModel.dart';
import 'package:flutter_start/ViewModel/permission_view_model.dart';
import 'package:flutter_start/ViewModel/request_form_view_model.dart';
import 'package:flutter_start/Widget/category_label.dart';
import 'package:flutter_start/Widget/check_box_label.dart';
import 'package:flutter_start/Widget/date_pick_label.dart';
import 'package:flutter_start/Widget/field_label.dart';
import 'package:flutter_start/Widget/text_field_label.dart';
import 'package:flutter_start/Widget/time_pick_label.dart';
import 'package:flutter_start/extensions/date_time_extension.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';

class PermissionDetail extends StatefulWidget {
  final PermissionModel? detailData;

  const PermissionDetail({super.key, this.detailData});

  @override
  State<StatefulWidget> createState() => _PermissionDetail();
  
}

class _PermissionDetail extends State<PermissionDetail> {
  bool isEdit = false;
  bool isDeleted = false;
  DateTime? requestDate;
  TimeOfDay? arrivedTime;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AuthViewmodel>().loadCurrentUser();
    });
  }


  @override
  Widget build(BuildContext context) {
    RequestStatusColor colorStatus = RequestStatusColor.fromStatus(widget.detailData?.status);
    final authVM = context.watch<AuthViewmodel>();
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
              actions: [
                if (widget.detailData?.status == "Pending")  PopupMenuButton<String>(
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
                            pvm.deletePermission(widget.detailData?.id ?? "");
                            Navigator.pop(context, 'delete');
                            Navigator.pop(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    PermissionTab(),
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
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16),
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
                                authVM.currentUser?.email?? "No mail",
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
                            if (!isEdit)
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
                            if (isEdit)
                              Row(
                                children: [
                                  CategoryLabel(
                                    label: "Category",
                                    items: vm.categories,
                                    selectedValue: vm.selectedCategory,
                                    onSelected: (value){
                                      setState(() {
                                        vm.updateCategory(value);
                                      });
                                    },
                                    icon: LucideIcons.calendar,
                                    isNoIcon: true,
                                  ),
                                ],
                              ),
                            const SizedBox(height: 20),
                            if (isEdit)
                              Row(
                                children: [
                                  DatePickLabel(
                                    label: "Date",
                                    startDate: requestDate,
                                    onDateChanged: (date) {
                                      setState(() {
                                        requestDate = date;
                                      });
                                    },
                                  ),
                                  SizedBox(width: screenWidth * 0.04),
                                  TimePickLabel(
                                    label: "Arrive Time",
                                    initialTime: arrivedTime,
                                    onTimeChanged: (time) {
                                      setState(() {
                                        arrivedTime = time;
                                      });
                                    },
                                  )
                                ],
                              ),
                            const SizedBox(height: 20),
                            if (!isEdit)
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
                                      value: widget.detailData?.shift ??
                                          "No Shift",
                                      isNoIcon: true),
                                ],
                              ),
                            //const SizedBox(height: 20),
                            if (isEdit)
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Shift',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: CheckBoxLabel(
                                          label: 'Morning',
                                          onChanged: (value) {
                                            vm.updateShift('Morning');
                                          },
                                        ),
                                      ),
                                      Expanded(
                                        child: CheckBoxLabel(
                                          label: 'Afternoon',
                                          onChanged: (value) {
                                            vm.updateShift('Afternoon');
                                          },
                                        ),
                                      ),
                                      Expanded(
                                        child: CheckBoxLabel(
                                          label: 'Full-day',
                                          onChanged: (value) {
                                            vm.updateShift('Full-day');
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            const SizedBox(height: 20),
                            if (!isEdit)
                              FieldLabel(
                                label: "Reason for Leave *",
                                value: widget.detailData?.description ??
                                    "No Reason Provided",
                                width: double.infinity,
                                isNoIcon: true,
                                height: screenHeight * 0.2,
                              ),
                            if (isEdit) TextFieldLabel(),
                            const SizedBox(height: 20),
                            if (isEdit)
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: () {
                                    // Handle submit
                                    pvm.updatePermission(
                                        widget.detailData?.id ?? "No Id",
                                        PermissionModel(
                                            id: widget.detailData?.id ??
                                                "No Id",
                                            name: "Permission Request",
                                            description:
                                                vm.reasonController.text,
                                            category: vm.selectedCategory ??
                                                "No Selected",
                                            requestDate:
                                                requestDate?.toFormattedDate ??
                                                    "No Date",
                                            status: "Pending",
                                            requestTime:
                                                arrivedTime?.toFormattedTime ??
                                                    "No Time",
                                            shift:
                                                vm.selectedShift ?? "Morning",
                                            user: authVM.currentUser,
                                            createdAt:
                                                DateTime.now().toString(),
                                            updatedAt:
                                                DateTime.now().toString()));
                                    vm.updateMenuOpen(false);
                                    Navigator.pop(context);
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.blue,
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 14),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: const [
                                      Icon(Icons.send,
                                          size: 20, color: Colors.white),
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
                      ))
                    ],
                  )),
            ));
      });
    });
  }
}
