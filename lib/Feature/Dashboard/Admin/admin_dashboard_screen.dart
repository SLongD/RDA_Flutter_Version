import 'package:flutter/material.dart';
import 'package:flutter_start/CustomComponent/admin_app_bar.dart';
import 'package:flutter_start/CustomComponent/admin_creadit_attendance_chart.dart';
import 'package:flutter_start/CustomComponent/admin_line_chart.dart';
import 'package:flutter_start/CustomComponent/guage_chart.dart';
import 'package:flutter_start/ViewModel/attendance_view_model.dart';
import 'package:flutter_start/ViewModel/permission_view_model.dart';
import 'package:flutter_start/Widget/admin_permission_card.dart';
import 'package:provider/provider.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreen();
}

class _AdminDashboardScreen extends State<AdminDashboardScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _waveController;


  @override
  void initState() {
    super.initState();
    _waveController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PermissionViewModel>().loadPermissions();
    });
  }

  @override
  void dispose() {
    _waveController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pvm = context.watch<PermissionViewModel>();
    const double staffRowHeight = 220;

    // ✅ Column wraps AppBar + scrollable body
    return Column(
      children: [
        const AdminAppBar(),
        Expanded(
          // ✅ Expanded is now directly inside Column — valid
          child: ColoredBox(
            color: Colors.grey.shade200,
            child: CustomScrollView(
              slivers: [

                // ── Fixed content (charts) ─────────────────────
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        // ── Student attendance ─────────────────
                        const Text(
                          "Today Student's Attendance",
                          style: TextStyle(fontSize: 20, color: Colors.black),
                        ),
                        const SizedBox(height: 16),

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
                                size: 100,
                                status: "Present",
                              ),
                              GaugeChart(
                                maxScore: 10,
                                score: 6,
                                size: 100,
                                status: "Late",
                              ),
                              GaugeChart(
                                maxScore: 3,
                                score: 2,
                                size: 100,
                                status: "Absent",
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 20),

                        // ── Staff attendance ───────────────────
                        const Text(
                          "Today Staff's Attendance",
                          style: TextStyle(fontSize: 20, color: Colors.black),
                        ),
                        const SizedBox(height: 16),

                        SizedBox(
                          height: staffRowHeight,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [

                              // Left — Credit gauge
                              Expanded(
                                child: Container(
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: const AdminCreditAttendanceChart(
                                    score: 10,
                                  ),
                                ),
                              ),

                              const SizedBox(width: 12),

                              // Right — Late + Absent line charts
                              Expanded(
                                child: Column(
                                  children: [
                                    Expanded(
                                      child: Container(
                                        padding: const EdgeInsets.all(16),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(15),
                                        ),
                                        child: AdminLineChart(
                                          score: 10,
                                          maxScore: 30,
                                          status: 'Late',
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    Expanded(
                                      child: Container(
                                        padding: const EdgeInsets.all(16),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(15),
                                        ),
                                        child: AdminLineChart(
                                          score: 2,
                                          maxScore: 5,
                                          status: 'Absent',
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 20),

                        // ── Permission list header ─────────────
                        const Text(
                          "Today Request Permission",
                          style: TextStyle(fontSize: 20, color: Colors.black),
                        ),
                        const SizedBox(height: 10),
                      ],
                    ),
                  ),
                ),

                // ── Permission cards ───────────────────────────
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: AdminPermissionCard(permissionModel: pvm.permissionData[index],),
                      ),
                      childCount: pvm.permissionData.length,
                    ),
                  ),
                ),

              ],
            ),
          ),
        ),
      ],
    );
  }
}