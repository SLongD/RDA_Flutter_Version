import 'package:flutter/material.dart';
import 'package:flutter_start/CustomComponent/admin_app_bar.dart';
import 'package:flutter_start/Model/attendance_model.dart';
import 'package:flutter_start/ViewModel/attendance_view_model.dart';
import 'package:flutter_start/ViewModel/request_form_view_model.dart';
import 'package:flutter_start/Widget/admin_attendance_card.dart';
import 'package:flutter_start/Widget/category_label.dart';
import 'package:flutter_start/Widget/date_pick_label.dart';
import 'package:lucide_icons/lucide_icons.dart';

class AdminAttendanceScreen extends StatefulWidget {
  const AdminAttendanceScreen({super.key});

  @override
  State createState() => _AdminAttendanceScreen();
}

class _AdminAttendanceScreen extends State<AdminAttendanceScreen> {
  TextEditingController searchController = TextEditingController();
  String searchQuery = '';
   bool isStaff = false;
  bool isStudent = true;
  String? status;

  final rqvm = RequestFormViewModel();
  final avm = AttendanceViewModel();
  @override
  void initState() {
    super.initState();
    _initLoad();
  }

  Future<void> _initLoad() async {
    await avm.loadAttendance();
    setState(() {}); // 🔥 force rebuild after data loads
  }

  List<AttendanceModel> _getFilteredData() {
    if (searchQuery.isEmpty) {
      return avm.attendanceData;
    }
    return avm.attendanceData.where((attendance) {
      final name = attendance.user?.username.toLowerCase() ?? '';
      final status = attendance.status?.toLowerCase() ?? '';
      final date = attendance.attendanceDate?.toLowerCase() ?? '';
      return name.contains(searchQuery) ||
          status.contains(searchQuery) ||
          date.contains(searchQuery);
    }).toList();
  }

  void _toggleStatus(AttendanceModel attendance) {
    //final currentStatus = attendance.status;

    //final newStatus = currentStatus == 'CheckedIn' ? 'CheckedOut' : 'CheckedIn';

    avm.changeStatus(attendance.id ?? "", "Present");

    setState(() {});
  }

  void _showStatusChangedSnackbar(AttendanceModel attendance) {
    final newStatus = attendance.status ?? '';
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              newStatus.toLowerCase() == 'checkin' ? Icons.login : Icons.logout,
              color: Colors.white,
              size: 20,
            ),
            const SizedBox(width: 8),
            Text(
              'Status changed to ${newStatus == 'checkin' ? 'Check In' : 'Check Out'}',
              style: const TextStyle(color: Colors.white),
            ),
          ],
        ),
        backgroundColor:
            newStatus.toLowerCase() == 'checkin' ? Colors.blue : Colors.red,
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  Widget _buildSwipeBackground({required bool isCheckIn}) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 15),
      decoration: BoxDecoration(
        color: isCheckIn ? Colors.blue : Colors.red,
        borderRadius: BorderRadius.circular(16),
      ),
      alignment: isCheckIn ? Alignment.centerLeft : Alignment.centerRight,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 4),
          Text(
            isCheckIn ? 'Check In' : 'Check Out',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 10),
            color: Colors.grey.shade200,
            child: Scaffold(
              backgroundColor: Colors.grey.shade200,
              appBar: PreferredSize(
                preferredSize: const Size.fromHeight(250),
                child: AdminAppBar(),
              ),
              body: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 5),
                    // Search Field
                    TextField(
                      controller: searchController,
                      onChanged: (value) {
                        setState(() {
                          searchQuery = value.toLowerCase();
                        });
                      },
                      decoration: InputDecoration(
                        hintText: 'Search anything....',
                        prefixIcon: const Icon(Icons.search),
                        suffixIcon: searchQuery.isNotEmpty
                            ? IconButton(
                                icon: const Icon(Icons.clear),
                                onPressed: () {
                                  searchController.clear();
                                  setState(() {
                                    searchQuery = '';
                                  });
                                },
                              )
                            : null,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25),
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25),
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25),
                          borderSide:
                              const BorderSide(color: Colors.blue, width: 2),
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade50,
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 14),
                      ),
                    ),
                    const SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "List Attendance",
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        IconButton(
                          onPressed: (){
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
                          icon: Icon(LucideIcons.slidersHorizontal),
                        )
                      ],
                    ),
                    // ListView with swipeable cards
                    Expanded(
                      child: ListView.builder(
                        itemCount: _getFilteredData().length,
                        itemBuilder: (context, index) {
                          final filteredData = _getFilteredData();
                          final attendance = filteredData[index];
                          final isCurrentlyCheckedIn =
                              attendance.status?.toLowerCase() == 'checkin';

                          return Dismissible(
                            // Use a unique key per item
                            key:
                                ValueKey('${attendance.attendanceDate}_$index'),
                            // Swipe right → set to Check In 
                            background: _buildSwipeBackground(isCheckIn: true),
                            // Swipe left → set to Check Out 
                            secondaryBackground:
                                _buildSwipeBackground(isCheckIn: false),

                            //width dissmisThread
                            dismissThresholds: const {
                              DismissDirection.startToEnd: 0.2,
                              DismissDirection.endToStart: 0.2,
                            },

                            // Confirm before acting (optional threshold control)
                            confirmDismiss: (direction) async {
                              if (direction == DismissDirection.startToEnd) {
                                // Swipe right → Check In
                                if (!isCurrentlyCheckedIn) {
                                  _toggleStatus(attendance);
                                  _showStatusChangedSnackbar(attendance);
                                }
                              } else {
                                // Swipe left → Check Out
                                if (isCurrentlyCheckedIn) {
                                  _toggleStatus(attendance);
                                  _showStatusChangedSnackbar(attendance);
                                }
                              }
                              // Return false so card stays in list
                              return false;
                            },
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 0, vertical: 6),
                              child: AdminAttendanceCard(
                                attendanceModel: attendance,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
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
                items: rqvm.statusCategories,
                selectedValue: rqvm.selectedStatus,
                onSelected: (value) {
                  setModalState(() {
                    rqvm.updateStatus(value);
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
            color: isSelected ? Colors.lightBlue : Colors.grey.shade200,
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
