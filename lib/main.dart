import 'package:flutter/material.dart';
import 'package:flutter_start/ViewModel/attendance_view_model.dart';
import 'package:flutter_start/ViewModel/auth_viewModel.dart';
import 'package:flutter_start/ViewModel/leave_view_model.dart';
import 'package:flutter_start/ViewModel/location_view_model.dart';
import 'package:flutter_start/ViewModel/notification_view_model.dart';
import 'package:flutter_start/ViewModel/over_time_view_model.dart';
import 'package:flutter_start/ViewModel/permission_view_model.dart';
import 'package:flutter_start/ViewModel/request_form_view_model.dart';
import 'package:flutter_start/service/Hive/hive_service.dart';

import 'package:flutter_start/splash_screen.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HiveService.init();
  runApp( MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => RequestFormViewModel()),
      ChangeNotifierProvider(create: (_) => PermissionViewModel()),
      ChangeNotifierProvider(create: (_) => LeaveViewModel()),
      ChangeNotifierProvider(create: (_) => OverTimeViewModel()),
      ChangeNotifierProvider(create: (_) => AttendanceViewModel()),
      ChangeNotifierProvider(create: (_) => LocationViewModel()),
      ChangeNotifierProvider(create: (_) => NotificationViewModel()),
      ChangeNotifierProvider(create: (_) => AuthViewmodel()),
      ],
      child: const MyApp(),
    )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo For Label',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: SplashScreen(),
    );
  }
}
