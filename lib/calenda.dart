import 'package:flutter/material.dart';

class Calenda extends StatelessWidget {

  final String day;
  final String date;
  final bool isToday;
  const Calenda({super.key, required this.day, required this.date, required this.isToday});


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(
            color: isToday ? Colors.lightBlue : const Color.fromARGB(47, 0, 0, 0),
            width: 0.5,
          ),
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
                color: isToday ? Colors.lightBlue : Colors.black,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              date,
              style: TextStyle(
                fontSize: 9,
                color: isToday ? Colors.lightBlue : Colors.black45,
              ),
            ),
          ],
        ),
      ),
    );
  }

}