import 'package:flutter/material.dart';
import 'package:flutter_start/CustomComponent/admin_app_bar.dart';
import 'package:flutter_start/Feature/MainScreen/Admin/admin_home_screen.dart';
import 'package:flutter_start/Model/attendance_model.dart';
import 'package:flutter_start/ViewModel/attendance_view_model.dart';
import 'package:flutter_start/Widget/admin_attendance_card.dart';
import 'package:provider/provider.dart';

class AdminAttendanceScreen extends StatefulWidget{
  const AdminAttendanceScreen({super.key});

  @override
  State<StatefulWidget> createState() => _AdminAttendanceScreen();
}

class _AdminAttendanceScreen extends State<AdminAttendanceScreen> {

  TextEditingController searchController = TextEditingController();
  String searchQuery = '';

  final avm = AttendanceViewModel();

  List<dynamic> _getFilteredData() {
    if (searchQuery.isEmpty) {
      return avm.attendanceData;
    }
    
    return avm.attendanceData.where((attendance) {
      // Customize these fields based on your AttendanceModel properties
      // Example: searching by name, date, status, etc.
      final name = attendance.attendanceDate?.toLowerCase() ?? '';
      final status = attendance.status?.toLowerCase() ?? '';
      final date = attendance.attendanceDate?.toLowerCase() ?? '';
      
      return name.contains(searchQuery) ||
            status.contains(searchQuery) ||
            date.contains(searchQuery);
    }).toList();
  }

  @override
  void initState(){
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // final avm = context.watch<AttendanceViewModel>();
    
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
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: Colors.blue, width: 2),
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade50,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      ),
                    ),
                    const SizedBox(height: 15),

                    Text("List Attendance",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(height: 10),
                    // ListView with filtered data
                    Expanded(
                      child: ListView.builder(
                        itemCount: _getFilteredData().length,
                        itemBuilder: (context, index) {
                          final filteredData = _getFilteredData();
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 0,vertical: 5),
                            child: AdminAttendanceCard(
                              attendanceModel: filteredData[index],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
        ),
      ],
    );
  }
}
