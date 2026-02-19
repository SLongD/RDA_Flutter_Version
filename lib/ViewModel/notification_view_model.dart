
import 'package:flutter/material.dart';

class NotificationViewModel extends ChangeNotifier {
  int notificationCount = 9;

  // void increment() {
  //   notificationCount++;
  //   notifyListeners();
  // }

  void reset() {
    notificationCount = 0;
    notifyListeners();
  }
  void updateNotificationCounter(int notCounter){
    notificationCount = notCounter;
    notifyListeners();
  }
}
