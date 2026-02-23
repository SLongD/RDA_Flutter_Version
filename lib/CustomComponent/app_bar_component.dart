import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_start/Notification/notification_view.dart';
import 'package:flutter_start/ViewModel/auth_viewModel.dart';
import 'package:flutter_start/ViewModel/notification_view_model.dart';
import 'package:flutter_start/calenda.dart';
import 'package:provider/provider.dart';

class AppBarComponent extends StatelessWidget {
  const AppBarComponent({super.key});

  List<DateTime> getCurrentWeekDates() {
    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
    return List.generate(7, (index) {
      return startOfWeek.add(Duration(days: index));
    });
  }

  String _getWeekdayName(DateTime date) {
    const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return days[date.weekday - 1];
  }

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top - 10;
    final weekDates = getCurrentWeekDates();
    final today = DateTime.now();
    final notivm = context.watch<NotificationViewModel>();
    final currentUserVM = context.watch<AuthViewmodel>();

    return Container(
      color: Colors.grey.shade200,
      padding: EdgeInsets.only(top: topPadding),
      child: Container(
        color: Colors.grey.shade200,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(30),
                    child: _buildProfileImage(currentUserVM.currentUser?.image),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${currentUserVM.currentUser?.firstName?? "NO name"} ${currentUserVM.currentUser?.lastName?? "NO name"}",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black45,
                        ),
                      ),
                      Text(
                        currentUserVM.currentUser?.role?? "Student",
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: Colors.blueGrey,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Stack(
                    children: [
                      // Base widget
                      IconButton(
                        icon: const Icon(Icons.notifications),
                        onPressed: () {
                          Navigator.push(
                            context, 
                            MaterialPageRoute(builder: (context) => const NotificationView())
                          );
                        },
                      ),
                      // Overlay widget (badge)
                      Positioned(
                        right: 8,
                        top: 8,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                          constraints: const BoxConstraints(
                            minWidth: 16,
                            minHeight: 16,
                          ),
                          child: Text(
                            notivm.notificationCount.toString(),
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),

            SizedBox(height: 10),
        
            Container(
              color: Colors.transparent,
              height: 80, 
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start, 
                  children: weekDates.map((date) {
                    final isToday = date.year == today.year &&
                        date.month == today.month &&
                        date.day == today.day;

                    return Calenda(
                      day: date.day.toString().padLeft(2, '0'),
                      date: _getWeekdayName(date),
                      isToday: isToday,
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileImage(String? imagePath) {
    final fallback =
        "https://i.pinimg.com/736x/3d/71/4f/3d714ff27bc67039cfc70c4b28cac922.jpg";

    if (imagePath == null || imagePath.isEmpty || imagePath == 'null') {
      return Image.network(fallback, width: 60, height: 60, fit: BoxFit.cover);
    }

    if (imagePath.startsWith('http')) {
      // Network image
      return Image.network(imagePath, width: 60, height: 60, fit: BoxFit.cover);
    }

    // Local file from image picker
    return Image.file(File(imagePath),
        width: 60, height: 60, fit: BoxFit.cover);
  }
}