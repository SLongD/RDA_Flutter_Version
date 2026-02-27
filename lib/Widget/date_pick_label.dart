import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class DatePickLabel extends StatefulWidget {
  final String? label;
  final DateTime? startDate;
  final ValueChanged<DateTime?>? onDateChanged; // Add callback
  
  const DatePickLabel({
    super.key, 
    this.label, 
    this.startDate,
    this.onDateChanged, // Add this
  });
  
  @override
  State<DatePickLabel> createState() => _DatePickLabel();
}

class _DatePickLabel extends State<DatePickLabel> {
  DateTime? startDate;
  String selectedShift = '';

  @override
  void initState() {
    super.initState();
    startDate = widget.startDate;
  }

  Future<void> _selectDate(BuildContext context, bool isStartDate) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: startDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() {
        if (isStartDate) {
          startDate = picked;
        }
      });
      // Notify parent widget
      widget.onDateChanged?.call(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.label ?? '',
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          InkWell(
            onTap: () => _selectDate(context, true),
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 14,
              ),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    startDate != null
                        ? '${startDate!.day.toString().padLeft(2, '0')}/${startDate!.month.toString().padLeft(2, '0')}/${startDate!.year}'
                        : 'mm/dd/yyyy',
                    style: TextStyle(
                      color: startDate != null
                          ? Colors.black
                          : Colors.grey.shade500,
                      fontSize: 16,
                    ),
                  ),
                  Icon(Icons.calendar_today,
                      size: 18, color: Colors.grey.shade600),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

void _showDatePicker(BuildContext context) {
  showCupertinoModalPopup(
    context: context,
    builder: (_) => Container(
      height: 250,
      color: const Color.fromARGB(255, 255, 255, 255),
      child: Column(
        children: [
          // Optional: Add a "Done" button at the top
          SizedBox(
            height: 200,
            child: CupertinoDatePicker(
              initialDateTime: DateTime.now(),
              mode: CupertinoDatePickerMode.date, // Can be date, time, or dateAndTime
              onDateTimeChanged: (val) {
                print("Selected date: $val");
              },
            ),
          ),
        ],
      ),
    ),
  );
}
