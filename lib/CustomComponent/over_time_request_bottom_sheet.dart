
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_start/Model/overtime_model.dart';
import 'package:flutter_start/ViewModel/auth_view_model.dart';
import 'package:flutter_start/ViewModel/over_time_view_model.dart';
import 'package:flutter_start/ViewModel/request_form_view_model.dart';
import 'package:flutter_start/Widget/date_pick_label.dart';
import 'package:flutter_start/Widget/field_label.dart';
import 'package:flutter_start/Widget/time_pick_label.dart';
import 'package:flutter_start/extensions/date_time_extension.dart';
import 'package:provider/provider.dart';

class OverTimeRequestBottomsheet extends StatefulWidget {
  const OverTimeRequestBottomsheet({super.key});

  @override
  State<OverTimeRequestBottomsheet> createState() => _OverTimeRequestBottomsheet();
}

class _OverTimeRequestBottomsheet extends State<OverTimeRequestBottomsheet> {
  TimeOfDay? startTime;
  TimeOfDay? endTime;
  DateTime? date;
  String selectedShift = '';
  final TextEditingController reasonController = TextEditingController();

  @override
  void dispose() {
    reasonController.dispose();
    super.dispose();
  }

  String _buildDurationText() {
  if (startTime == null || endTime == null) {
    return '--';
  }
  final now = DateTime.now();
  final start = DateTime(now.year, now.month, now.day, startTime!.hour, startTime!.minute);
  final end = DateTime(now.year, now.month, now.day, endTime!.hour, endTime!.minute);
  final actualEnd = end.isBefore(start) ? end.add(Duration(days: 1)) : end;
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
  
  final authVM = AuthViewmodel();

  String _generateId() {
    const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
    final random = Random();
    return List.generate(8, (index) => chars[random.nextInt(chars.length)]).join();
  }

  @override
  Widget build(BuildContext context) {
    final statusBarHeight = MediaQuery.of(context).padding.top;
    return Consumer2<RequestFormViewModel, OverTimeViewModel>(builder: (context,vm, ovm, child){
      return Stack(
        children: [
          Container(
            height: MediaQuery.of(context).size.height,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header
                      const SizedBox(height: 60),
                      Center(
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: Column(
                            children: [
                              const Text(
                                'Overtime Request',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const Text(
                                'Submit a leave request by filling out the form below.',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      // Date Fields
                      Row(
                        children: [
                          DatePickLabel(
                            label: 'Date',
                            startDate: date,
                            onDateChanged: (date) {
                              setState(() {
                                this.date = date;
                              });
                            },
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),
                      Row(
                        children: [
                          TimePickLabel(
                            label: 'Start Time',
                            initialTime: startTime,
                            onTimeChanged: (time) {
                              setState(() {
                                startTime = time;
                              });
                            }
                          ),
                          const SizedBox(width: 16),
                          TimePickLabel(
                            label: 'End Time',
                            initialTime: endTime,
                            onTimeChanged: (time) {
                              setState(() {
                                endTime = time;
                              });
                            }
                          )
                        ],
                      ),
                      const SizedBox(height: 20),
          
                      Row(
                        children: [
                          FieldLabel(
                            label: 'Duration',
                            value: _buildDurationText(),
                            icon: Icons.alarm,
                            isNoIcon: false,
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      // Reason for Leave
                      RichText(
                        text: TextSpan(
                          text: 'Objective for Overtime',
                          style: const TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                            color: Colors.black,
                          ),
                          children: const [
                            TextSpan(
                              text: '*',
                              style: TextStyle(color: Colors.red),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: reasonController,
                        maxLines: 8,
                        decoration: InputDecoration(
                          filled: true, 
                          fillColor: Colors.grey.shade100,
                          hintText: 'Please provide a detailed reason...',
                          hintStyle: TextStyle(color: Colors.grey.shade400),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Colors.grey.shade100),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(color: Colors.lightBlue, width: 1.5),
                          ),
                          contentPadding: const EdgeInsets.all(12),
                        ),
                      ),
                      const SizedBox(height: 24),
          
                      // Submit Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            // Handle submit
                            ovm.addOvertime(
                              OvertimeModel(
                                id: _generateId(), 
                                name: "Overtime Request", 
                                description: reasonController.text, 
                                requestDate: date?.toFormattedDate?? "No Date", 
                                status: "Pending", 
                                startTime: startTime?.toFormattedTime?? "No Time", 
                                endTime: endTime?.toFormattedTime?? "No Time", 
                                duration: _buildDurationText(), 
                                user: authVM.currentUser,
                                createdAt: DateTime.now().toString(), 
                                updatedAt: DateTime.now().toString(),
                              ),
                            );
                            vm.updateMenuOpen(false);
                            Navigator.pop(context);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              Icon(Icons.send, size: 20, color: Colors.white),
                              SizedBox(width: 10),
                              Text(
                                'Submit',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: MediaQuery.of(context).viewInsets.bottom),
                    ],
                  ),
                ),
              ),
            ),
          ),
          
          // Close Button 
          Positioned(
            top: statusBarHeight + 50,
            right: 16,
            child: ElevatedButton(
              onPressed: () {
                vm.updateMenuOpen(false);
                Navigator.pop(context);
              }, 
              style: ElevatedButton.styleFrom(
                shape: const CircleBorder(),
                padding: const EdgeInsets.all(10),
                minimumSize: Size.zero,
                backgroundColor: Colors.grey.shade300,
                foregroundColor: Colors.black87,
                elevation: 3,
                shadowColor: Colors.black.withValues(alpha:  0.3),
              ),
              child: const Icon(Icons.close, size: 18),
            ),
          ),
        ],
      );
    });
  }
}
