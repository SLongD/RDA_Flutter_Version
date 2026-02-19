import 'package:flutter/material.dart';
import 'package:flutter_start/Notification/notification_view.dart';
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
                  const CircleAvatar(
                    radius: 25,
                    backgroundImage: AssetImage('assets/luffy_gear5.png'),
                  ),
                  const SizedBox(width: 12),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Monkey D. Luffy',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black45,
                        ),
                      ),
                      Text(
                        'Trainee',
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
}