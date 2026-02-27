import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_start/ViewModel/auth_view_model.dart';
import 'package:flutter_start/ViewModel/leave_view_model.dart';
import 'package:flutter_start/ViewModel/request_form_view_model.dart';
import 'package:flutter_start/Widget/check_box_label.dart';
import 'package:flutter_start/Widget/date_pick_label.dart';
import 'package:flutter_start/Widget/field_label.dart';
import 'package:flutter_start/Widget/text_field_label.dart';
import 'package:flutter_start/extensions/date_time_extension.dart';
import 'package:flutter_start/http/models/request/leave_request.dart';
import 'package:provider/provider.dart';

class LeaveRequestBottomSheet extends StatefulWidget {
  const LeaveRequestBottomSheet({super.key});

  @override
  State<LeaveRequestBottomSheet> createState() =>
      _LeaveRequestBottomSheetState();
}

class _LeaveRequestBottomSheetState extends State<LeaveRequestBottomSheet> {
  DateTime? startDate;
  DateTime? endDate;
  String selectedShift = '';
  final TextEditingController reasonController = TextEditingController();

  @override
  void dispose() {
    reasonController.dispose();
    super.dispose();
  }

  String _buildDurationText() {
    if (startDate == null || endDate == null) {
      return '--';
    }

    final days = endDate!.difference(startDate!).inDays + 1;
    if (days <= 0) {
      return '--';
    }

    return days == 1 ? '1 Day off' : '$days Days off';
  }

  final authVM = AuthViewmodel();

  String _generateId() {
    const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
    final random = Random();
    return List.generate(8, (index) => chars[random.nextInt(chars.length)])
        .join();
  }

  Future<void> _showAlert(BuildContext context,
      {required String title, required String message}) {
    return showDialog<void>(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final statusBarHeight = MediaQuery.of(context).padding.top;

    return Consumer2<RequestFormViewModel, LeaveViewModel>(
      builder: (context, vm, lvm, child) {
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
                        const SizedBox(height: 40),
                        Center(
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: const Text(
                              'Leave Request',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Monthly Leave Status Warning
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.amber.shade50,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.amber.shade200),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.warning_amber,
                                  color: Colors.amber.shade700, size: 20),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: const [
                                    Text(
                                      'Monthly Leave Status',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 13,
                                      ),
                                    ),
                                    SizedBox(height: 7),
                                    Text(
                                      'Used this month: 0',
                                      style: TextStyle(
                                          fontSize: 12, color: Colors.black87),
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      'Remaining before warning: 5',
                                      style: TextStyle(
                                          fontSize: 12, color: Colors.black87),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Date Fields
                        Row(
                          children: [
                            DatePickLabel(
                              label: 'Start Date',
                              startDate: startDate,
                              onDateChanged: (date) {
                                setState(() {
                                  startDate = date;
                                });
                              },
                            ),
                            const SizedBox(width: 16),
                            DatePickLabel(
                              label: 'End Date',
                              startDate: endDate,
                              onDateChanged: (date) {
                                setState(() {
                                  endDate = date;
                                });
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),

                        // Shift Selection
                        const Text(
                          'Shift',
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: CheckBoxLabel(
                                label: 'Morning',
                                onChanged: (value) => {
                                  vm.updateShift('Morning'),
                                },
                              ),
                            ),
                            Expanded(
                              child: CheckBoxLabel(
                                label: 'Afternoon',
                                onChanged: (value) => {
                                  vm.updateShift('Afternoon'),
                                },
                              ),
                            ),
                            Expanded(
                              child: CheckBoxLabel(
                                label: 'Full-Day',
                                onChanged: (value) => {
                                  vm.updateShift('Full_Day'),
                                },
                              ),
                            ),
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

                        TextFieldLabel(),

                        const SizedBox(height: 24),

                        // Submit Button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () async {
                              // Validate required fields
                              if (startDate == null ||
                                  endDate == null ||
                                  vm.selectedShift == null ||
                                  vm.reasonController.text.isEmpty) {
                                await _showAlert(
                                  context,
                                  title: 'Incomplete Information',
                                  message:
                                      'Please fill in all required fields before submitting.',
                                );
                                return;
                              }

                        
                                // Call your API
                                await lvm.postLeaveRequest(
                                  vm.selectedShift?.toUpperCase(),
                                  LeaveRequest(
                                    startedDate: startDate?.toDdMmYyyy(),
                                    endedDate: endDate?.toDdMmYyyy(),
                                    reason: vm.reasonController.text,
                                  ),
                                );

                                // Show success alert after creation
                                if (lvm.status == "CREATED") {
                                  await _showAlert(
                                    context,
                                    title: 'Success',
                                    message:
                                        'Your leave request has been submitted successfully.',
                                  );

                                  vm.updateMenuOpen(false);
                                  Navigator.pop(context); // close bottom sheet
                                } else {
                                    await _showAlert(
                                    context,
                                    title: 'Error',
                                    message:lvm.errorMessage?? "",
                                  );
                                }
                             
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
                        SizedBox(
                            height: MediaQuery.of(context).viewInsets.bottom),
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
                  shadowColor: Colors.black.withValues(alpha: 0.2),
                ),
                child: const Icon(Icons.close, size: 18),
              ),
            ),
          ],
        );
      },
    );
  }
}
