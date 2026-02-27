import 'package:flutter/material.dart';
import 'package:flutter_start/CustomComponent/leave_request_bottom_sheet.dart';
import 'package:flutter_start/CustomComponent/over_time_request_bottom_sheet.dart';
import 'package:flutter_start/CustomComponent/permission_request_bottom_sheet.dart';
import 'package:flutter_start/ViewModel/leave_view_model.dart';
import 'package:flutter_start/ViewModel/request_form_view_model.dart';
import 'package:flutter_start/Feature/Request/Student/leave_tab.dart';
import 'package:flutter_start/Feature/Request/Student/overtime_tab.dart';
import 'package:flutter_start/Feature/Request/Student/permission_tab.dart';
import 'package:provider/provider.dart';


class CustomTabBar extends StatefulWidget {
  const CustomTabBar({super.key});


  @override
  State<CustomTabBar> createState() => CustomTabBarState();
}

class CustomTabBarState extends State<CustomTabBar>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<LeaveViewModel>(context, listen: false).getAllLeaveRequest();
    });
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
                padding: EdgeInsets.fromLTRB(16, 16, 16, 3),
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
                    LeaveTab(),
                    PermissionTab(),
                    OvertimeTab()
                  ],
                ),
              ),
            ],
          ),
        ),
        Positioned(
          right: 16,
          bottom: 16,
          child: MenuAnchor(
            controller: _controller,
            style: const MenuStyle(
              backgroundColor: WidgetStatePropertyAll(Colors.transparent),
              surfaceTintColor: WidgetStatePropertyAll(Colors.transparent),
              elevation: WidgetStatePropertyAll(0),
            ),
            alignmentOffset: const Offset(-14, 15),
            menuChildren: [
              MenuItemButton(
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    builder: (context) => const OverTimeRequestBottomsheet(),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.fromLTRB(5, 5, 16, 5),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    color: Colors.white,
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.lightBlue,
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: const Icon(
                          Icons.lock_clock_rounded,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Text(
                        "Overtime Request",
                        style: TextStyle(color: Colors.lightBlue),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
              MenuItemButton(
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    builder: (context) => const PermissionRequestBottomsheet(),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.fromLTRB(5, 5, 16, 5),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    color: Colors.white,
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.lightBlue,
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: const Icon(
                          Icons.note,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Text(
                        "Permission Request",
                        style: TextStyle(color: Colors.lightBlue),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
              MenuItemButton(
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    builder: (context) => const LeaveRequestBottomSheet(),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.fromLTRB(5, 5, 16, 5),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    color: Colors.white,
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.lightBlue,
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: const Icon(
                          Icons.logout,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Text(
                        "Leave Request",
                        style: TextStyle(color: Colors.lightBlue),
                      ),
                    ],
                  ),
                ),
              ),
            ],
            builder: (context, controller, child) {
              return FloatingActionButton(
                backgroundColor: Colors.lightBlue,
                elevation: 0,
                shape: const CircleBorder(),
                onPressed: () async {
                  await Future.delayed(const Duration(milliseconds: 200));
                  if (controller.isOpen) {
                    controller.close();
                    
                    vm.updateMenuOpen(false);
                  } else {
                    controller.open();
                    vm.updateMenuOpen(true);
                  }
                },
                child: AnimatedRotation(
                  turns: vm.isMenuOpen ? 0.125 : 0.0, // 0.125 = 45 degrees
                  duration: const Duration(milliseconds: 100),
                  child: const Icon(Icons.add),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}