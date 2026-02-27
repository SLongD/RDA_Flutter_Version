
import 'package:flutter/material.dart';
import 'package:flutter_start/Notification/notification_view.dart';
import 'package:flutter_start/ViewModel/notification_view_model.dart';
import 'package:flutter_start/ViewModel/user_view_model.dart';
import 'package:flutter_start/Widget/profile_image.dart';
import 'package:flutter_start/calenda.dart';
import 'package:provider/provider.dart';

class AppBarComponent extends StatefulWidget {
  const AppBarComponent({super.key});

  @override
  State<AppBarComponent> createState() => _AppBarComponentState();
}

class _AppBarComponentState extends State<AppBarComponent> {
  int? selectedIndex;

  List<DateTime> getCurrentWeekDates() {
    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
    return List.generate(7, (index) => startOfWeek.add(Duration(days: index)));
  }

  String _getWeekdayName(DateTime date) {
    const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return days[date.weekday - 1];
  }
  @override
  void initState(){
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top - 10;
    final weekDates = getCurrentWeekDates();
    final today = DateTime.now();
    final notivm = context.watch<NotificationViewModel>();
    final currentUserVM = context.watch<UserViewModel>();

    return Container(
      color: Colors.grey.shade200,
      padding: EdgeInsets.only(top: topPadding),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                ProfileImage(imagePath: currentUserVM.currentUserPayload?.userInfo.image_url),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      currentUserVM.currentUserPayload?.fullName?? "",
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black45,
                      ),
                    ),
                    Text(
                      currentUserVM.currentUserPayload?.userInfo.role ?? "Student",
                      style: const TextStyle(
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
                    IconButton(
                      icon: const Icon(Icons.notifications),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const NotificationView()),
                        );
                      },
                    ),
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
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          SizedBox(
            height: 80,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(weekDates.length, (i) {
                  final date = weekDates[i];
                  final isToday = date.year == today.year &&
                      date.month == today.month &&
                      date.day == today.day;

                  return Calenda(
                    day: date.day.toString().padLeft(2, '0'),
                    date: _getWeekdayName(date),
                    isToday: isToday,
                    isSelected: selectedIndex == i,
                    onTap: () {
                      setState(() {
                        selectedIndex = selectedIndex == i ? null : i;
                      });
                    },
                  );
                }),
              ),
            ),
          ),
        ],
      ),
    );
  }

}