import 'package:flutter/material.dart';
import 'package:flutter_start/Feature/Request/Admin/admin_permission_detail.dart';
import 'package:flutter_start/ViewModel/permission_view_model.dart';
import 'package:flutter_start/ViewModel/request_form_view_model.dart';
import 'package:flutter_start/Widget/admin_permission_request_card.dart';
import 'package:flutter_start/Widget/category_label.dart';
import 'package:flutter_start/Widget/date_pick_label.dart';
import 'package:flutter_start/Widget/time_pick_label.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:provider/provider.dart';

class AdminPermissionTab extends StatefulWidget {

  const AdminPermissionTab({super.key});

  @override
  State<AdminPermissionTab> createState() => _AdminPermissionTab();
}
class _AdminPermissionTab extends State<AdminPermissionTab> {


  bool isStudent = true;
  bool isStaff = false;
  String? status;
  TimeOfDay? time;

  final rqvm = RequestFormViewModel();

  @override
  void initState(){
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final vmp = context.watch<PermissionViewModel>();
    return Container(
        color: Colors.grey.shade200,
        child: Column(
          children: [

            Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Permission Request',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.black87,
                  ),
                ),
                IconButton(
                  icon: Icon(
                    Icons.tune,
                    color: Colors.blue[700],
                    size: 28,
                  ),
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      showDragHandle: true,
                      backgroundColor: Colors.white,
                      builder: (context) {
                        return StatefulBuilder(
                          builder: (context, setModalState) {
                            return _builderBottomSheet(context, setModalState);
                          },
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: ListView.builder(
                  itemCount: vmp.permissionData.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => AdminPermissionDetail(
                                detailData: vmp.permissionData[index]),
                          ),
                        );
                      },
                      child: AdminPermissionRequestCard(
                        requestData: vmp.permissionData[index],
                      ),
                    );
                  },
                )),
          )
        ]));
  }

  Widget _builderBottomSheet(
    BuildContext context, void Function(void Function()) setModalState) {
    //double screenWidth = MediaQuery.of(context).size.width;

    return Container(
      padding: EdgeInsets.fromLTRB(16, 0, 16, 16),
      // decoration: BoxDecoration(
      //   color: Colors.white,
      //   borderRadius: BorderRadius.horizontal(left: Radius.circular(16), right: Radius.circular(16))
      // ),
      width: double.infinity,
      height: 550,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Filter By:"),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text("Role of User"), Text("Reset")],
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              Expanded(
                child: _builderUserRole(
                  label: "Student",
                  isSelected: isStudent,
                  onTap: () {
                    setModalState(() {
                      isStudent = true;
                      isStaff = false;
                    });
                  },
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _builderUserRole(
                  label: "Staff",
                  isSelected: isStaff,
                  onTap: () {
                    setModalState(() {
                      isStaff = true;
                      isStudent = false;
                    });
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text("Date Range"), Text("Reset")],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              DatePickLabel(
                label: "Date",
              ),
              const SizedBox(width: 15),
              TimePickLabel(
                label: "Time",
                initialTime: time,
                onTimeChanged: (value){
                  setModalState(() {
                    time = value;
                  });
                },
              ),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              CategoryLabel(
                label: "Class",
                items: rqvm.classCategories,
                selectedValue: rqvm.selectedClass,
                onSelected: (value) {
                  setModalState(() {
                    rqvm.updateClass(value);
                  });
                },
              ),
              const SizedBox(width: 15),
              CategoryLabel(
                label: "Request Type",
                items: rqvm.categories,
                selectedValue: rqvm.selectedCategory,
                onSelected: (value) {
                  setModalState(() {
                    rqvm.updateCategory(value);
                  });
                },
              )
            ],
          ),
          const SizedBox(height: 100),

          Row(
            children: [
              Expanded(child: _builderButton(() {

              }, "Reset All")),
              const SizedBox(width: 10),
              Expanded(child: _builderButton(() {
                Navigator.pop(context);
              }, "Apply Filter")),
            ],
          )
        ],
      ),
    );
  }

  Widget _builderButton(VoidCallback? onPress, String? txt) {
    return 
    ElevatedButton(
        style: ElevatedButton.styleFrom(
            backgroundColor: (txt == "Reset All" )? const Color.fromARGB(255, 238, 236, 244) : Colors.blue,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: EdgeInsets.symmetric(vertical: 13),
            ),
            
        onPressed: onPress,
        child: Center(
          child: Text(
            txt ?? "Reset All",
            style: TextStyle(
              color: (txt == "Reset All" )? Colors.blue : Colors.white,
              fontSize: 16,
            ),
          ),
        ));
  }
  Widget _builderUserRole({
  required String label,
  required bool isSelected,
  required VoidCallback onTap,
}) {
  return ElevatedButton(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.white,
      elevation: 0,
      padding: const EdgeInsets.symmetric(vertical: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(
          width: 1.5,
          color: isSelected
              ? Colors.lightBlue
              : Colors.grey.shade200,
        ),
      ),
    ),
    onPressed: onTap,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (isSelected)
          const Icon(
            LucideIcons.check,
            color: Colors.lightBlue,
            size: 20,
          ),
        if (isSelected) const SizedBox(width: 8),
        Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.lightBlue : Colors.grey,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ),
  );
}

}
