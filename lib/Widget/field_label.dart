import 'package:flutter/material.dart';
import 'package:flutter_start/extensions/date_format_extension.dart';

class FieldLabel extends StatelessWidget {
  final String? label;
  final String? value;
  final IconData? icon;
  final double? width;
  final bool? isNoIcon;
  final double? height;
  
  const FieldLabel({
    super.key, 
    this.label, 
    this.value, 
    this.icon, 
    this.width, 
    this.isNoIcon,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        color: Colors.transparent,
        width: width,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label ?? "Start Date",
              style: TextStyle(
                fontSize: 16,
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 7),
            
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
              width: width,
              height: height,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Colors.grey.shade100,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (isNoIcon != true) ...[
                    Icon(
                      icon ?? Icons.calendar_month_outlined,
                      color: Colors.lightBlue,
                    ),
                    const SizedBox(width: 10),
                  ],
                  Expanded(
                    child: Text(
                      (value ?? "2024-06-01").toFormattedStringDate(),
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                        height: 1.5
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}