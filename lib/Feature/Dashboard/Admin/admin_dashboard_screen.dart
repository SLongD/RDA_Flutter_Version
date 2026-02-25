import 'package:flutter/material.dart';
import 'package:flutter_start/CustomComponent/admin_app_bar.dart';
import 'package:flutter_start/CustomComponent/admin_creadit_attendance_chart.dart';
import 'package:flutter_start/CustomComponent/admin_line_chart.dart';
import 'package:flutter_start/CustomComponent/guage_chart.dart';
import 'package:flutter_start/ViewModel/permission_view_model.dart';
import 'package:flutter_start/Widget/admin_permission_card.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreen();
}

class _AdminDashboardScreen extends State<AdminDashboardScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _waveController;
  String selectedMenu = "All";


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

    return Column(
      children: [
        const AdminAppBar(),
        Expanded(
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
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              "Today Student's Attendance",
                              style: TextStyle(fontSize: 16, color: Colors.black),
                            ),
                            _builderPopUpMenu(),
                          ],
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
                          style: TextStyle(fontSize: 16, color: Colors.black),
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
  Widget _builderPopUpMenu() {
    return PopupMenuButton<String>(
      icon: const Icon(LucideIcons.slidersHorizontal),
      offset: const Offset(0, 45),
      color: Colors.white,
      menuPadding: EdgeInsets.only(top: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      onSelected: (item) {
        setState(() {
          selectedMenu = item; // update selected value
        });
      },
      itemBuilder: (context) => [
        _popupMenuItem("All", false),
        _popupMenuItem("PVH", false),
        _popupMenuItem("KPS", false),
        _popupMenuItem("BTB", false),
        _popupMenuItem("PP", false),
        _popupMenuItem("SR", true),
      ],
    );
  }

  Widget _buildTick({bool selected = false, double size = 24}) {
    return GestureDetector(
      onTap: () => setState(() => selected = !selected),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: selected ? Colors.lightBlue : Colors.transparent,
          borderRadius: BorderRadius.circular(size * 0.2),  // square with slight radius
          border: Border.all(
            color: selected ? Colors.lightBlue : Colors.lightBlue.withValues(alpha: 0.2),
            width: 2,
          ),
        ),
        child: selected
            ? Icon(
                Icons.check,
                size: size * 0.65,
                color: Colors.white,
              )
            : null,
      ),
    );
  }

  PopupMenuItem<String> _popupMenuItem(String label, bool isLast) {
    return PopupMenuItem<String>(
      value: label,
      padding: EdgeInsets.zero,
      child: Container(
        alignment: Alignment.centerLeft,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: isLast? EdgeInsets.fromLTRB(12, 0, 30, 0) : EdgeInsets.fromLTRB(12, 12, 30, 0),
              child: Row( 
                children: [
                  const SizedBox(width: 15),
                  _buildTick(selected: selectedMenu == label),
                  const SizedBox(width: 10),
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
            if(!isLast) Divider(
              thickness: 1.5,
              color: Colors.grey,
            )
          ],
        ),
      ),
    );
  }
}