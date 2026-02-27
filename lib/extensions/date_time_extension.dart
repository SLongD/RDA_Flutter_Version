
import 'package:flutter/material.dart';

extension DateTimeExtension on DateTime {
  String get toFormattedDate {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    final day = this.day.toString().padLeft(2, '0');
    final month = months[this.month - 1];
    final year = this.year;

    return '$day $month, $year';
  }

  String buildDurationText(DateTime? startTime, DateTime? endTime) {
    if (startTime == null || endTime == null) {
      return '--';
    }
    
    final now = DateTime.now();
    final start = DateTime(now.year, now.month, now.day, startTime.hour, startTime.minute);
    final end = DateTime(now.year, now.month, now.day, endTime.hour, endTime.minute);
    final actualEnd = end.isBefore(start) ? end.add(const Duration(days: 1)) : end;
    final duration = actualEnd.difference(start);
    final hours = duration.inHours;
    final minutes = duration.inMinutes % 60;
    
    if (hours <= 0 && minutes <= 0) {
      return '--:--';
    }

    // Format output
    if (hours == 0) {
      return '$minutes Minutes';
    } else if (minutes == 0) {
      return hours == 1 ? '1 Hour' : '$hours Hours';
    } else {
      return '$hours Hours $minutes Minutes';
    }
  }

  String formatLeaveDate(String pattern) {
    final day = this.day.toString().padLeft(2, '0');
    final month = this.month.toString().padLeft(2, '0');
    final year = this.year.toString();

    final hour = this.hour.toString().padLeft(2, '0');
    final minute = this.minute.toString().padLeft(2, '0');
    final second = this.second.toString().padLeft(2, '0');

    return pattern
        .replaceAll('dd', day)
        .replaceAll('MM', month)
        .replaceAll('yyyy', year);
        // .replaceAll('HH', hour)
        // .replaceAll('mm', minute)
        // .replaceAll('ss', second);
  }

  String toDdMmYyyy() {
    final day = this.day.toString().padLeft(2, '0');
    final month = this.month.toString().padLeft(2, '0');
    final year = this.year.toString();

    return '$day-$month-$year';
  }

}

extension TimeOfDayExtension on TimeOfDay {

  String get toFormattedTime {
    final hour = hourOfPeriod == 0 ? 12 : hourOfPeriod;
    final minute = this.minute.toString().padLeft(2, '0');
    final period = this.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hour:$minute $period';
  }

  String buildDurationText(TimeOfDay? startTime, TimeOfDay? endTime) {
  if (startTime == null || endTime == null) {
    return '--';
  }
  final now = DateTime.now();
  final start = DateTime(now.year, now.month, now.day, startTime.hour, startTime.minute);
  final end = DateTime(now.year, now.month, now.day, endTime.hour, endTime.minute);
  final actualEnd = end.isBefore(start) ? end.add(Duration(days: 1)) : end;
  final duration = actualEnd.difference(start);
  final hours = duration.inHours;
  final minutes = duration.inMinutes % 60;
  
  if (hours <= 0 && minutes <= 0) {
    return '--:--';
  }

  if (hours == 0) {
    return '$minutes Minutes';
  } else if (minutes == 0) {
    return hours == 1 ? '1 Hour' : '$hours Hours';
  } else {
    return '$hours Hours $minutes Minutes';
  }
}

}