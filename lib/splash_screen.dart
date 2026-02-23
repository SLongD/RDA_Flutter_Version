import 'package:flutter/material.dart';
import 'package:flutter_start/Feature/MainScreen/Admin/admin_home_screen.dart';
import 'package:flutter_start/Feature/MainScreen/Student/home.dart';
import 'package:flutter_start/Login/login_form.dart';
import 'package:flutter_start/Login/loging_screen.dart';
import 'package:flutter_start/service/Hive/hive_service.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => SplashScreenState();
}

class SplashScreenState extends State<SplashScreen> {
  final HiveService _hiveService = HiveService();
  @override
  void initState() {
    super.initState();
   _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    await Future.delayed(const Duration(seconds: 2)); // your splash duration

    final user = await _hiveService.getCurrentUser();

    if (!mounted) return;

    if (user != null) {
      if (user.role == 'admin') {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const AdminHomeScreen()),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const HomeScreen()),
        );
      }
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginForm()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        // Forces full screen size
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              'assets/splash_screen_image.png',
              fit: BoxFit.cover,
            ),
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    'Record Daily Attendance',
                    style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.lightBlue),
                  ),
                  const Text(
                    'Version 1.0.0',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 60)
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
