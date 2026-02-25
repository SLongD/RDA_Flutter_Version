import 'package:flutter/material.dart';
import 'package:flutter_start/LocationPermission/get_current_location.dart';
import 'package:flutter_start/ViewModel/attendance_view_model.dart';
import 'package:flutter_start/ViewModel/auth_view_model.dart';
import 'package:flutter_start/ViewModel/location_view_model.dart';
import 'package:flutter_start/ViewModel/request_form_view_model.dart';
import 'package:flutter_start/Feature/Attendance/attendace_screen.dart';
import 'package:flutter_start/Feature/Profile/profile.dart';
import 'package:flutter_start/Feature/Request/Student/request_screen.dart';
import 'package:flutter_start/Feature/Dashboard/Student/scan_screen.dart';
import 'package:flutter_swipe_button/flutter_swipe_button.dart';
import 'package:local_auth/local_auth.dart';
import 'dart:math';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late TabController _tabController;
  final LocalAuthentication _auth = LocalAuthentication();
  final GetCurrentUser _locationService = GetCurrentUser();

  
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
      duration: const Duration(milliseconds: 1500),
    );

    // Changed from 4 to 5 to include the dummy center tab
    _tabController = TabController(length: 5, vsync: this);

    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        final vm = context.read<RequestFormViewModel>();
        vm.updateMenuOpen(false);
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) async {
    final authVM = context.read<AuthViewmodel>();
    await authVM.loadCurrentUser();
    
    if(!mounted) return;
    final avm = context.read<AttendanceViewModel>();
    avm.loadTodayStatus();
  });
  }

  @override
  void dispose() {
    _waveController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  final locationVM = LocationViewModel();

  Future<void> _authenticate() async {
    try {
      // Check if biometrics are available
      bool canCheckBiometrics = await _auth.canCheckBiometrics;
      bool isDeviceSupported = await _auth.isDeviceSupported();

      if (!canCheckBiometrics || !isDeviceSupported) {
        if (mounted) {
          _showMessage(
            'Biometric authentication is not available on this device',
            isError: true,
          );
        }
        return;
      }

      // Get available biometrics
      List<BiometricType> availableBiometrics =
          await _auth.getAvailableBiometrics();

      if (availableBiometrics.isEmpty) {
        if (mounted) {
          _showMessage(
            'No biometric authentication methods are enrolled',
            isError: true,
          );
        }
        return;
      }

      // Determine the authentication method name
      String authMethod = 'biometric';
      if (availableBiometrics.contains(BiometricType.face)) {
        authMethod = 'Face ID';
      } else if (availableBiometrics.contains(BiometricType.fingerprint)) {
        authMethod = 'fingerprint';
      }

      // Perform authentication
      bool didAuthenticate = await _auth.authenticate(
        localizedReason: 'Authenticate to check-in or check-out',
        options: const AuthenticationOptions(
          stickyAuth: true,
          biometricOnly: true,
        ),
      );

      if (mounted) {
        if (didAuthenticate) {
          // Authentication successful - check time and perform action
          _handleCheckInOut();
        } else {
          _showMessage(
            'Authentication failed. Please try again',
            isError: true,
          );
        }
      }
    } catch (e) {
      debugPrint('Authentication error: $e');
      if (mounted) {
        _showMessage(
          'Authentication error: ${e.toString()}',
          isError: true,
        );
      }
    }
  }

  Future<void> _checkLocationThenAuthenticate() async {
    try {
      setState(() => isSwiping = true);

      //  Get current location
      final position = await _locationService.getCurrentLocation();

      // Set tracking location
      _locationService.setTrackingLocation(
        latitude: 11.511145,
        longitude: 104.934261,
        radiusMeters: 100, // your radius
      );

      final isWithin = await _locationService.canCheckIn();
      final distance =
          await _locationService.getDistanceToTrackingLocation();

      if (!isWithin) {
        _showMessage(
          'You are outside the allowed area (${distance.toStringAsFixed(1)}m)',
          isError: true,
        );
        setState(() => isSwiping = false);
        return;
      }

      // 3️⃣ Inside radius → Authenticate
      await _authenticate();

    } catch (e) {
      _showMessage(
        'Location error: ${e.toString()}',
        isError: true,
      );
    } finally {
      if (mounted) {
        setState(() => isSwiping = false);
      }
    }
  }

  Future<void> _secureScanProcess() async {
  try {
    setState(() => isSwiping = true);

    // Always get fresh position
    final position = await _locationService.getCurrentLocation();

    // Always set tracking location
    _locationService.setTrackingLocation(
      latitude: locationVM.longitude?? 0.0,
      longitude: locationVM.latitude?? 0.0,
      radiusMeters: locationVM.raduis?? 0.0,
    );

    final distance =
        await _locationService.getDistanceToTrackingLocation();

    final isWithin = await _locationService.canCheckIn();

    if (!isWithin) {
      _showMessage(
        'You are outside the allowed area (${distance.toStringAsFixed(1)}m)',
        isError: true,
      );
      return;
    }

    // If inside → authenticate
    bool didAuthenticate = await _auth.authenticate(
      localizedReason: 'Authenticate to check-in or check-out',
      options: const AuthenticationOptions(
        stickyAuth: true,
        biometricOnly: true,
      ),
    );

    if (!didAuthenticate) {
      _showMessage(
        'Authentication failed',
        isError: true,
      );
      return;
    }

    // If biometric success → continue
    _handleCheckInOut();

  } catch (e) {
    _showMessage(
      'Location error: ${e.toString()}',
      isError: true,
    );
  } finally {
    if (mounted) {
      setState(() => isSwiping = false);
    }
  }
}



  // void _handleCheckInOut() async {
  //   final now = TimeOfDay.now();
  //   final currentTime = now.hour * 60 + now.minute; // Convert to minutes for easier comparison
    
  //   // Check-in time: 7:00 AM to 12:00 PM (07:00 - 12:00)
  //   final checkInStart = 7 * 60; // 7:00 AM = 420 minutes
  //   final checkInEnd = 12 * 60; // 12:00 PM = 720 minutes
    
  //   // Check-out time: 1:30 PM to 5:30 PM (13:30 - 17:30)
  //   final checkOutStart = 13 * 60 + 30; // 1:30 PM = 810 minutes
  //   final checkOutEnd = 17 * 60 + 30; // 5:30 PM = 1050 minutes
    
  //   // if (currentTime >= checkInStart && currentTime <= checkInEnd) {

  //   //   final controller = _showMessage(
  //   //     '✓ Ready to check-in',
  //   //     isError: false,
  //   //   );

  //   //   // Wait until SnackBar disappears
  //   //   await controller.closed;

  //   //   if (!mounted) return;

  //   //   setState(() {
  //   //     isCheckingIn = true;
  //   //     isCheckOut = false;
  //   //     isCheck = true;
  //   //     isSwiped = false;
  //   //     isSwiping = false;
  //   //   });
      
  //   // } else if (currentTime >= checkOutStart && currentTime <= checkOutEnd) {

  //   //   final controller = _showMessage(
  //   //     '✓ Ready to check-out',
  //   //     isError: false,
  //   //   );

  //   //   // Wait until SnackBar disappears
  //   //   await controller.closed;

  //   //   if (!mounted) return;

  //   //   setState(() {
  //   //     isCheckOut = true;
  //   //     isCheckingIn = false;
  //   //     isCheck = true;
  //   //     isSwiped = false;
  //   //     isSwiping = false;
  //   //   });
      
      
  //   // } else {
  //   //   // Outside of valid time windows
  //   //   String message;
  //   //   if (currentTime < checkInStart) {
  //   //     message = 'Check-in starts at 7:00 AM';
  //   //   } else if (currentTime > checkInEnd && currentTime < checkOutStart) {
  //   //     message = 'Check-out starts at 1:30 PM';
  //   //   } else {
  //   //     message = 'Check-out ended at 5:30 PM';
  //   //   }
      
  //   //   _showMessage(
  //   //     message,
  //   //     isError: true,
  //   //   );
  //   // }

  //   setState(() {
  //       isCheckOut = true;
  //       isCheckingIn = false;
  //       isCheck = true;
  //       isSwiped = false;
  //       isSwiping = false;
  //     });
  // }

  void _handleCheckInOut() async {
  final avm = context.read<AttendanceViewModel>();
  await avm.getTodayAttendence();
  final today = avm.todayAttendance;
  //final checkStatus = today.first.status;

  if (today.isEmpty || today.first.status == 'waiting') {
    // Show Check In
      setState(() {
        isCheckingIn = true;
        isCheckOut = false;
        isCheck = true;
        isSwiped = false;
          isSwiping = false;
      });
    } else if (today.first.status == 'Present') {
      // Show Check Out
      setState(() {
        isCheckOut = true;
        isCheckingIn = false;
        isCheck = true;
        isSwiped = false;
          isSwiping = false;
      });
    } else {
      _showMessage('You have already checked out today', isError: false);
    }
  }

  String _generateId() {
  const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
  final random = Random();
  return List.generate(8, (index) => chars[random.nextInt(chars.length)]).join();
  }

  // Called when swipe is completed
  void _performCheckInOut() async {
  try {
    final avm = context.read<AttendanceViewModel>();

    if (isCheckingIn) {
      final id = _generateId();
      await avm.checkIn(id);
      await avm.changeStatus(id, "Present"); // <-- use same status as your logic
    } else if (isCheckOut) {
      final id = avm.todayUserRecord?.id ?? "";
      await avm.checkOut(id);
      await avm.changeStatus(id, "CheckedOut");
    }

    // 🔥 VERY IMPORTANT
    await avm.getTodayAttendence();

    setState(() {}); // refresh UI

  } catch (e) {
    _showMessage('Operation failed: ${e.toString()}', isError: true);
  }
}

  ScaffoldFeatureController<SnackBar, SnackBarClosedReason> _showMessage(
  String message, {
  required bool isError,
}) {
  return ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Row(
        children: [
          Icon(
            isError ? Icons.error_outline : Icons.check_circle_outline,
            color: Colors.white,
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(message)),
        ],
      ),
      backgroundColor: isError ? Colors.red.shade700 : Colors.green.shade700,
      behavior: SnackBarBehavior.floating,
      duration: Duration(seconds: isError ? 3 : 2),
      margin: const EdgeInsets.all(16),
    ),
  );
}


  @override
  Widget build(BuildContext context) {
    final vm = context.watch<RequestFormViewModel>();
    final avm = context.watch<AttendanceViewModel>();
    final height = MediaQuery.of(context).size.height;
    final checkStatus = avm.todayCheckStatus;
    //final isCheckingIn = checkStatus == 'waiting';

    return Stack(
      children: [
        Scaffold(
          backgroundColor: Colors.white,
          body: TabBarView(
            controller: _tabController,
            physics: const NeverScrollableScrollPhysics(), // Prevent swiping to dummy tab
            children: const [
              ScanScreen(),
              AttendaceScreen(),
              SizedBox.shrink(), // Dummy screen for center button
              RequestScreen(),
              Profile(),
            ],
          ),
          bottomNavigationBar: SizedBox(
            height: 75,
            child: Stack(
              clipBehavior: Clip.none, // Allow button to overflow
              children: [
                // Single TabBar with all 5 tabs (including dummy center tab)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 0),
                  child: TabBar(
                    controller: _tabController,
                    indicatorColor: Colors.transparent,
                    labelColor: Colors.red,
                    unselectedLabelColor: Colors.lightBlue,
                    splashFactory: InkRipple.splashFactory,
                    splashBorderRadius: BorderRadius.circular(20),
                    indicatorAnimation: TabIndicatorAnimation.elastic,
                    labelStyle: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                    unselectedLabelStyle: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.normal,
                    ),
                    tabs: [
                      const Tab(icon: Icon(Icons.home), text: 'Home'),
                      const Tab(icon: Icon(Icons.add_task_rounded), text: 'Attn'),
                      
                      Tab(
                        icon: SizedBox(width: 80, height: 48),
                        iconMargin: EdgeInsets.zero,
                      ),
                      const Tab(icon: Icon(Icons.article), text: 'Request'),
                      const Tab(icon: Icon(Icons.person), text: 'Profile'),
                    ],
                    onTap: (index) {
                      // Prevent navigation to the center "tab" (index 2)
                      if (index == 2) {
                        _tabController.index = _tabController.previousIndex;
                      }
                    },
                  ),
                ),
                // Center biometric button - floating above the bar
                Positioned(
                  top: 0, // Position above the bar
                  left: MediaQuery.of(context).size.width / 2 - 35, // Center horizontally
                  child: GestureDetector(
                    onTap: _secureScanProcess,
                    child: Container(
                      decoration: BoxDecoration(
                        // shape: BoxShape.circle,
                        // boxShadow: [
                        //   BoxShadow(
                        //     color: Colors.black.withValues(alpha: 0.3),
                        //     blurRadius: 10,
                        //     spreadRadius: 2,
                        //   )
                        // ],
                      ),
                      child: const CircleAvatar(
                        radius: 35,
                        backgroundColor: Colors.transparent,
                        child: Icon(
                          Icons.fingerprint,
                          size: 35,
                          color: Colors.lightBlue,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        // Floating Swipe Button - positioned above navigation bar
        if (isCheck)
          Positioned(
            left: 16,
            right: 16,
            bottom: 95, // Position above the navigation bar (75 + 20 padding)
            child: SwipeButton(
              borderRadius: BorderRadius.circular(25),
              activeTrackColor: checkStatus == 'waiting'
                  ? Colors.greenAccent
                  : Colors.redAccent,
              inactiveTrackColor: Colors.blue,
              height: height * 0.06,
              thumb: Icon(
                Icons.chevron_right,
                size: 30,
                color: checkStatus == 'waiting' ? Colors.green : Colors.red,
              ),
              thumbPadding: const EdgeInsets.all(5),
              activeThumbColor: Colors.white,
              inactiveThumbColor: Colors.white,
              onSwipeStart: () {
                // Start wave animation when swiping begins
                setState(() {
                  isSwiping = true;
                });
                _waveController.repeat();
              },
              onSwipeEnd: () {
                Future.delayed(const Duration(seconds: 2), () {
                  setState(() {
                    isSwiping = false;
                    isCheck = false;
                    isSwiped = false;
                  });
                  _waveController.stop();
                  _waveController.reset();
                });
              },
              onSwipe: () {
                setState(() {
                  isSwiped = true;
                  isSwiping = false;
                });
                _waveController.stop();
                _performCheckInOut();
                
              },
              child: Stack(
                children: [
                  // Wave animation - only shows when swiping
                  if (isSwiping)
                    // AnimatedBuilder(
                    //   animation: _waveController,
                    //   builder: (context, child) {
                    //     return CustomPaint(
                    //       painter: SwipeWavePainter(
                    //         animationValue: _waveController.value,
                    //         color: Colors.white.withValues(alpha: 0.4),
                    //       ),
                    //       size: Size(double.infinity, height * 0.07),
                    //     );
                    //   },
                    // ),
                  // Text
                  Center(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      child: Text(
                        isSwiped
                            ? (checkStatus == 'waiting'
                                ? "Checked In ✓"
                                : "Checked Out ✓")
                            : (checkStatus == 'waiting'
                                ? "Swipe to Check-In"
                                : "Swipe to Check-Out"),
                        key: ValueKey(isSwiped),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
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

// Custom painter for wave animation
class SwipeWavePainter extends CustomPainter {
  final double animationValue;
  final Color color;

  SwipeWavePainter({
    required this.animationValue,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path();
    final waveWidth = size.width * animationValue;

    path.moveTo(0, size.height / 2);

    for (double i = 0; i < waveWidth; i++) {
      path.lineTo(
        i,
        size.height / 2 + 10 * sin(i / 20),
      );
    }

    path.lineTo(waveWidth, size.height);
    path.lineTo(0, size.height);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(SwipeWavePainter oldDelegate) {
    return oldDelegate.animationValue != animationValue;
  }
}