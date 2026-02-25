import 'package:flutter/material.dart';
import 'package:flutter_start/Feature/Attendance/admin_attendance_screen.dart';
import 'package:flutter_start/Feature/Dashboard/Admin/admin_dashboard_screen.dart';
import 'package:flutter_start/Feature/MainScreen/Admin/schedule_screen.dart';
import 'package:flutter_start/Feature/Profile/Admin/admin_profile.dart';
import 'package:flutter_start/Feature/Request/Admin/admin_request_screen.dart';
import 'package:flutter_start/ViewModel/request_form_view_model.dart';
import 'package:provider/provider.dart';

class AdminHomeScreen extends StatefulWidget {
  const AdminHomeScreen({super.key});

  @override
  State<AdminHomeScreen> createState() => _AdminHomeScreen();
}

class _AdminHomeScreen extends State<AdminHomeScreen> with TickerProviderStateMixin {
  late TabController _tabController;

  
  bool isSwiped = false;
  bool isSwiping = false;
  bool isCheckingIn = false;
  bool isCheckOut = false;
  bool isCheck = false;


  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        final vm = context.read<RequestFormViewModel>();
        vm.updateMenuOpen(false);
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<RequestFormViewModel>();
    //final height = MediaQuery.of(context).size.height;

    return Stack(
      children: [
        Scaffold(
          backgroundColor: Colors.white,
          body: TabBarView(
            controller: _tabController,
            children: const [
              AdminDashboardScreen(),
              AdminAttendanceScreen(),
              ScheduleScreen(), 
              AdminRequestScreen(),
              AdminProfile(),
            ],
          ),
          bottomNavigationBar: SizedBox(
            height: 75,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 0),
                  child: TabBar(
                    controller: _tabController,
                    indicatorColor: Colors.transparent,
                    labelColor: Colors.red,
                    unselectedLabelColor: Colors.lightBlue,
                    labelStyle: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                    splashFactory: InkRipple.splashFactory,
                    splashBorderRadius: BorderRadius.circular(20),
                    indicatorAnimation: TabIndicatorAnimation.elastic,
                    unselectedLabelStyle: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.normal,
                    ),
                    tabs: const [
                      Tab(icon: Icon(Icons.home), text: 'Home'),
                      Tab(icon: Icon(Icons.add_task_rounded), text: 'Attn'),
                      Tab(icon: Icon(Icons.calendar_month), text: 'Schedule'),
                      Tab(icon: Icon(Icons.article), text: 'Request'),
                      Tab(icon: Icon(Icons.person), text: 'Profile'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        // Dark overlay when menu is open
        if (vm.isMenuOpen)
          Positioned.fill(
            child: IgnorePointer(
              child: ColoredBox(
                color: Colors.black.withValues(alpha: 0.4),
              ),
            ),
          ),
      ],
    );
  }
}