import 'package:flutter/material.dart';

class Calenda extends StatelessWidget {
  final String day;
  final String date;
  final bool isToday;
  final bool isSelected;
  final VoidCallback onTap;

  const Calenda({
    super.key,
    required this.day,
    required this.date,
    required this.isToday,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color borderColor;
    Color textColor;

    if (isToday) {
      borderColor = Colors.lightBlue;
      textColor = Colors.lightBlue;
    } else if (isSelected) {
      borderColor = Colors.green;
      textColor = Colors.green;
    } else {
      borderColor = const Color.fromARGB(47, 0, 0, 0);
      textColor = Colors.black;
    }

    return GestureDetector(
      onTap: isToday ? null : onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: borderColor, width: 0.5),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                day,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                date,
                style: TextStyle(fontSize: 9, color: textColor.withValues(alpha: 0.7)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}