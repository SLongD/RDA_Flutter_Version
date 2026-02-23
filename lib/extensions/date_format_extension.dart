
import 'package:intl/intl.dart';

extension DateFormatExtension on String {
  
  String get toFormattedDate {
    final date = DateTime.tryParse(this);
    if (date == null) return this;

    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    final day = date.day.toString().padLeft(2, '0');
    final month = months[date.month - 1];
    final year = date.year;

    return '$day $month, $year';
  }

  String toFormattedStringDate() {
    try {
      final DateTime parsedDate = DateTime.parse(this);
      return DateFormat('dd MMM, yyyy').format(parsedDate);
    } catch (e) {
      return this; // return original if invalid
    }
  }

  DateTime toDateTime() {
    // Split the string: "10 Jun, 2025" -> ["10", "Jun,", "2025"]
    List<String> parts = split(' ');
    
    String day = parts[0];
    String month = parts[1].replaceAll(',', ''); // Remove comma
    String year = parts[2];
    
    // Convert month abbreviation to number
    int monthNumber = _getMonthNumber(month);
    
    return DateTime(int.parse(year), monthNumber, int.parse(day));
  }
  
  int _getMonthNumber(String month) {
    const months = {
      'Jan': 1, 'Feb': 2, 'Mar': 3, 'Apr': 4, 'May': 5, 'Jun': 6,
      'Jul': 7, 'Aug': 8, 'Sep': 9, 'Oct': 10, 'Nov': 11, 'Dec': 12
    };
    return months[month] ?? 1;
  }

  String get toFormattedTime {
    if (isEmpty) return '-';
    
    // Parse the time string (assuming format "HH:MM:SS")
    final parts = split(':');
    if (parts.length < 2) return this;
    
    final hour = int.tryParse(parts[0]);
    final minute = int.tryParse(parts[1]);
    
    if (hour == null || minute == null) return this;
    
    // Determine AM/PM
    final period = hour >= 12 ? 'PM' : 'AM';
    
    // Convert to 12-hour format
    int hour12 = hour % 12;
    hour12 = hour12 == 0 ? 12 : hour12; // Convert 0 to 12 for 12 AM
    
    // Format with leading zero for minutes
    final minuteStr = minute.toString().padLeft(2, '0');
    
    return '$hour12:$minuteStr $period';
  }

  String toFormattedTimeString() {
    try {
      final dateTime = DateTime.parse(this).toLocal();
      return DateFormat('hh:mm a').format(dateTime);
    } catch (e) {
      return this; // fallback if parsing fails
    }
  }

}

