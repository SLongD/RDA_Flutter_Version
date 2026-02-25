import 'package:flutter/material.dart';
import 'package:flutter_start/CustomComponent/app_bar_component.dart';
import 'package:flutter_start/CustomComponent/credit_attendance_chart.dart';
import 'package:flutter_start/CustomComponent/guage_chart.dart';
import 'package:flutter_start/ViewModel/attendance_view_model.dart';
import 'package:flutter_start/ViewModel/auth_view_model.dart';
import 'package:flutter_start/extensions/date_format_extension.dart';
import 'package:provider/provider.dart';

class ScanScreen extends StatefulWidget {
  const ScanScreen({super.key});

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen>
    with SingleTickerProviderStateMixin {
  bool isSwiped = false;
  bool isSwiping = false;
  bool isCheckingIn = false;
  bool isCheckOut = false;
  bool isCheck = false;
  late AnimationController _waveController;

  @override
  void initState() {
    super.initState();
    _waveController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 1500),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final authVM = context.read<AuthViewmodel>();
      await authVM.loadCurrentUser();
      if(!mounted) return;
      final avm = context.read<AttendanceViewModel>();
      await avm.getTodayAttendence();
    });
  }

  @override
  void dispose() {
    _waveController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final avm = context.watch<AttendanceViewModel>();
    return LayoutBuilder(builder: (context, constraints) {
      var height = constraints.maxHeight;

      var boxHeight = height * 0.32;

      return Container(
          color: Colors.grey.shade200,
          child: Column(
            children: [
              const AppBarComponent(),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Attendance",
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.black,
                        ),
                        textAlign: TextAlign.left,
                      ),
                      const SizedBox(height: 16),

                      // Two equal-width containers
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Left Container - Credit Attendance Chart
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(15),
                              ),
                              height: boxHeight,
                              child: const CreditAttendanceChart(
                                score: 7,
                                updatedDate: 'Updated Oct 06, 2025',
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),

                          // Right Container - Check-In Info
                          Expanded(
                            child: Container(
                              color: Colors.transparent,
                              height: boxHeight,
                              child: Column(
                                children: [
                                  Container(
                                      padding: const EdgeInsets.all(16),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      child: GestureDetector(
                                        onTap: () {
                                          setState(() {
                                            isCheckingIn = true;
                                            isCheckOut = false;
                                            isCheck = true;
                                          });
                                        },
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                Icon(
                                                  Icons.login,
                                                  color: Colors.lightBlue,
                                                  size: 20,
                                                ),
                                                const SizedBox(width: 8),
                                                const Text(
                                                  "Check-In",
                                                  style: TextStyle(
                                                    fontSize: 14,
                                                    color: Colors.grey,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 12),
                                            Text(
                                              avm.todayUserRecord
                                                      ?.checkInTime?.toFormattedTime ??
                                                  "N/A",
                                              
                                              style: TextStyle(
                                                fontSize: 24,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            const SizedBox(height: 8),
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                horizontal: 12,
                                                vertical: 4,
                                              ),
                                              decoration: BoxDecoration(
                                                color: Colors.green.shade50,
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                              ),
                                              child: Text(
                                                "On Time",
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  color: Colors.green.shade700,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      )),
                                  Spacer(),
                                  Container(
                                    padding: const EdgeInsets.all(16),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    child: GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          isCheckOut = true;
                                          isCheckingIn = false;
                                          isCheck = true;
                                        });
                                      },
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Icon(
                                                Icons.logout,
                                                color: Colors.lightBlue,
                                                size: 20,
                                              ),
                                              const SizedBox(width: 8),
                                              const Text(
                                                "Check-Out",
                                                style: TextStyle(
                                                  fontSize: 14,
                                                  color: Colors.grey,
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 12),
                                          Text(
                                            avm.todayUserRecord?.checkOutTime?.toFormattedTime ??
                                                "N/A",
                                            style: TextStyle(
                                              fontSize: 24,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 12,
                                              vertical: 4,
                                            ),
                                            decoration: BoxDecoration(
                                              color: Colors.green.shade50,
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            child: Text(
                                              "On Time",
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: Colors.green.shade700,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16),
                      const Text(
                        "Attendance Summary",
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.black,
                        ),
                        textAlign: TextAlign.left,
                      ),
                      SizedBox(height: 16),

                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GaugeChart(
                                maxScore: 30,
                                score: 10,
                                size: 125,
                                status: "Present"),
                            GaugeChart(
                                maxScore: 10,
                                score: 6,
                                size: 125,
                                status: "Late"),
                            GaugeChart(
                                maxScore: 3,
                                score: 2,
                                size: 125,
                                status: "Absent"),
                          ],
                        ),
                      ),
                      SizedBox(height: 20),

                      // Column(
                      //   children: [
                      //     Text("Extra Activity"),
                      //     const SizedBox(height: 10),
                      //     ExtraActivitieCard(),
                      //   ],
                      // )
                    ],
                  ),
                ),
              ),
            ],
          ));
    });
  }
}
