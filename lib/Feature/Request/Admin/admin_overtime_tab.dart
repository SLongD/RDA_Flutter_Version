import 'package:flutter/material.dart';
import 'package:flutter_start/Feature/Request/Admin/admin_overtime_detail.dart';
import 'package:flutter_start/ViewModel/over_time_view_model.dart';
import 'package:flutter_start/ViewModel/request_form_view_model.dart';
import 'package:flutter_start/Widget/admin_overtime_card.dart';
import 'package:flutter_start/Widget/category_label.dart';
import 'package:flutter_start/Widget/date_pick_label.dart';
import 'package:provider/provider.dart';

class AdminOvertimeTab extends StatefulWidget {
  const AdminOvertimeTab({super.key});

  @override
  State<AdminOvertimeTab> createState() => _AdminOvertimeTab();
}

class _AdminOvertimeTab extends State<AdminOvertimeTab> {
  String? status;
  String? dateType;

  final rqvm = RequestFormViewModel();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final ovm = context.watch<OverTimeViewModel>();
    return Container(
        padding: EdgeInsets.symmetric(horizontal: 16),
        color: Colors.grey.shade200,
        child: Column(children: [
          Padding(
            padding: const EdgeInsets.all(0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Overtime Request',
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
              itemCount: ovm.overtimeData.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => AdminOvertimeDetail(
                              detailData: ovm.overtimeData[index])),
                    );
                  },
                  child: AdminOvertimeCard(cardData: ovm.overtimeData[index]),
                );
              },
            ),
          ))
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
      height: 450,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Filter By:"),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text("Date Range"), Text("Reset")],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              DatePickLabel(
                label: "From",
              ),
              const SizedBox(width: 15),
              DatePickLabel(
                label: "To",
              ),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              CategoryLabel(
                label: "Status",
                items: rqvm.status,
                selectedValue: rqvm.statusSelected,
                onSelected: (value) {
                  setModalState(() {
                    rqvm.updateStatusAdmin(value);
                  });
                },
              ),
              const SizedBox(width: 15),
              CategoryLabel(
                label: "Date Type",
                items: rqvm.dateType,
                selectedValue: rqvm.selectDateType,
                onSelected: (value) {
                  setModalState(() {
                    rqvm.updateDateType(value);
                  });
                },
              )
            ],
          ),
          const SizedBox(height: 100),
          Row(
            children: [
              Expanded(child: _builderButton(() {}, "Reset All")),
              const SizedBox(width: 10),
              Expanded(
                  child: _builderButton(() {
                Navigator.pop(context);
              }, "Apply Filter")),
            ],
          )
        ],
      ),
    );
  }

  Widget _builderButton(VoidCallback? onPress, String? txt) {
    return ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: (txt == "Reset All")
              ? const Color.fromARGB(255, 238, 236, 244)
              : Colors.blue,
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
              color: (txt == "Reset All") ? Colors.blue : Colors.white,
              fontSize: 16,
            ),
          ),
        ));
  }
}
