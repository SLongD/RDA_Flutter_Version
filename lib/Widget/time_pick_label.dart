import 'package:flutter/material.dart';

class TimePickLabel extends StatefulWidget {
  final String? label;
  final TimeOfDay? initialTime;
  final ValueChanged<TimeOfDay?>? onTimeChanged; 
  
  const TimePickLabel({
    super.key, 
    this.label, 
    this.initialTime,
    this.onTimeChanged, // Changed to onTimeChanged
  });
  
  @override
  State<TimePickLabel> createState() => _TimePickLabelState();
}

class _TimePickLabelState extends State<TimePickLabel> {
  // Remove internal selectedTime state

  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: widget.initialTime ?? TimeOfDay.now(), // ✅ Use widget.initialTime
      builder: (BuildContext context, Widget? child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),
          child: child!,
        );
      },
    );
    
    if (picked != null) {
      // Just notify parent, don't store locally
      widget.onTimeChanged?.call(picked);
    }
  }

  String _formatTime(TimeOfDay time) {
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod; // ✅ Fix: show 12 instead of 0
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hour:$minute $period';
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
            onTap: () => _selectTime(context),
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
                    widget.initialTime != null // ✅ Use widget.initialTime
                        ? _formatTime(widget.initialTime!)
                        : 'hh:mm AM/PM',
                    style: TextStyle(
                      color: widget.initialTime != null
                          ? Colors.black
                          : Colors.grey.shade500,
                      fontSize: 16,
                    ),
                  ),
                  Icon(Icons.access_time,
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