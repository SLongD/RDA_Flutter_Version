

import 'package:flutter/material.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => SplashScreenState();

}
class SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
   // _goToLogin();
  }

  // void _goToLogin() async {
  //   // Wait for 10 seconds
  //   await Future.delayed(const Duration(seconds: 10));
    
  //   // Check if widget is still mounted before navigating
  //   if (mounted) {
  //     Navigator.pushReplacement(
  //       context,
  //       MaterialPageRoute(builder: (context) => const LoginScreen()),
  //     );
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),
            Image(
              image: AssetImage('assets/thunder.jpg'),
              width: MediaQuery.of(context).size.width,
              height: 400,
            ),
            const SizedBox(height: 20),
            const Spacer(),
            const Text(
              'Record Daily Attendance',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.lightBlue
              ),
            ),
            const Text(
              'Version 1.0.0',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 60),
          ],
        ),
      ),
    );
  }

}