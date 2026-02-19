import 'package:flutter/material.dart';
import 'package:flutter_start/CustomComponent/admin_app_bar.dart';
import 'package:flutter_start/Model/attendance_model.dart';
import 'package:flutter_start/ViewModel/attendance_view_model.dart';
import 'package:flutter_start/Widget/admin_attendance_card.dart';

class AdminAttendanceScreen extends StatefulWidget {
  const AdminAttendanceScreen({super.key});

  @override
  State createState() => _AdminAttendanceScreen();
}

class _AdminAttendanceScreen extends State<AdminAttendanceScreen> {
  TextEditingController searchController = TextEditingController();
  String searchQuery = '';
  final avm = AttendanceViewModel();

  List<AttendanceModel> _getFilteredData() {
    if (searchQuery.isEmpty) {
      return avm.attendanceData;
    }
    return avm.attendanceData.where((attendance) {
      final name = attendance.attendanceDate?.toLowerCase() ?? '';
      final status = attendance.status?.toLowerCase() ?? '';
      final date = attendance.attendanceDate?.toLowerCase() ?? '';
      return name.contains(searchQuery) ||
          status.contains(searchQuery) ||
          date.contains(searchQuery);
    }).toList();
  }

  void _toggleStatus(AttendanceModel attendance) {
    setState(() {
      // final currentStatus = attendance.status?.toLowerCase();
      // if (currentStatus == 'checkin') {
      //   attendance.status = 'checkout';
      // } else {
      //   attendance.status = 'checkin';
      // }
    });
  }

  void _showStatusChangedSnackbar(AttendanceModel attendance) {
    final newStatus = attendance.status ?? '';
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              newStatus.toLowerCase() == 'checkin'
                  ? Icons.login
                  : Icons.logout,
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
            newStatus.toLowerCase() == 'checkin' ? Colors.green : Colors.orange,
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
        color: isCheckIn ? Colors.green.shade400 : Colors.orange.shade400,
        borderRadius: BorderRadius.circular(12),
      ),
      alignment: isCheckIn ? Alignment.centerLeft : Alignment.centerRight,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            isCheckIn ? Icons.login : Icons.logout,
            color: Colors.white,
            size: 28,
          ),
          const SizedBox(height: 4),
          Text(
            isCheckIn ? 'Check In' : 'Check Out',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 12,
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
                          borderRadius: BorderRadius.circular(12),
                          borderSide:
                              BorderSide(color: Colors.grey.shade300),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide:
                              BorderSide(color: Colors.grey.shade300),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                              color: Colors.blue, width: 2),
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
                        // Swipe hint
                        // Row(
                        //   children: [
                        //     Icon(Icons.swipe, size: 14, color: Colors.grey.shade500),
                        //     const SizedBox(width: 4),
                        //     Text(
                        //       'Swipe to change status',
                        //       style: TextStyle(
                        //         fontSize: 11,
                        //         color: Colors.grey.shade500,
                        //         fontStyle: FontStyle.italic,
                        //       ),
                        //     ),
                        //   ],
                        // ),
                      ],
                    ),
                    const SizedBox(height: 10),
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
                            key: ValueKey(
                                '${attendance.attendanceDate}_$index'),
                            // Swipe right → set to Check In (green)
                            background: _buildSwipeBackground(isCheckIn: true),
                            // Swipe left → set to Check Out (orange)
                            secondaryBackground:
                                _buildSwipeBackground(isCheckIn: false),
                            // Confirm before acting (optional threshold control)
                            confirmDismiss: (direction) async {
                              if (direction ==
                                  DismissDirection.startToEnd) {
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
                                  horizontal: 0, vertical: 5),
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
}