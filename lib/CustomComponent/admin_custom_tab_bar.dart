
import 'package:flutter/material.dart';
import 'package:flutter_start/Feature/Request/Admin/admin_leave_tab.dart';
import 'package:flutter_start/Feature/Request/Admin/admin_overtime_tab.dart';
import 'package:flutter_start/Feature/Request/Admin/admin_permission_tab.dart';
import 'package:flutter_start/ViewModel/request_form_view_model.dart';
import 'package:flutter_start/Feature/Request/Student/leave_tab.dart';
import 'package:flutter_start/Feature/Request/Student/overtime_tab.dart';
import 'package:flutter_start/Feature/Request/Student/permission_tab.dart';
import 'package:provider/provider.dart';


class AdminCustomTabBar extends StatefulWidget {
  const AdminCustomTabBar({super.key});


  @override
  State<AdminCustomTabBar> createState() => _AdminCustomTabBar();
}

class _AdminCustomTabBar extends State<AdminCustomTabBar>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  final MenuController _controller = MenuController();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<RequestFormViewModel>();
    return Stack(
      children: [
        Container(
          color: Colors.grey.shade200,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 2, vertical: 2),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Colors.grey.withValues(alpha: 0.2),
                  ),
                  child: TabBar(
                    controller: _tabController,
                    dividerHeight: 0,
                    padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 3),
                    indicator: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: Colors.lightBlue,
                    ),
                    indicatorSize: TabBarIndicatorSize.tab,
                    labelPadding: EdgeInsets.all(0),
                    labelColor: Colors.white,
                    unselectedLabelColor: Colors.black,
                    tabs: const [
                      Tab(text: 'Leave'),
                      Tab(text: 'Permission'),
                      Tab(text: 'Overtime'),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: const [
                    AdminLeaveTab(),
                    AdminPermissionTab(),
                    AdminOvertimeTab(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}