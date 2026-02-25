import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_start/Model/permission_model.dart';
import 'package:flutter_start/ViewModel/auth_view_model.dart';
import 'package:flutter_start/ViewModel/permission_view_model.dart';
import 'package:flutter_start/ViewModel/request_form_view_model.dart';
import 'package:flutter_start/Widget/category_label.dart';
import 'package:flutter_start/Widget/check_box_label.dart';
import 'package:flutter_start/Widget/date_pick_label.dart';
import 'package:flutter_start/Widget/time_pick_label.dart';
import 'package:flutter_start/extensions/date_time_extension.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';

class PermissionRequestBottomsheet extends StatefulWidget {
  const PermissionRequestBottomsheet({super.key});

  @override
  State<PermissionRequestBottomsheet> createState() =>
      _PermissionRequestBottomsheetState();
}

class _PermissionRequestBottomsheetState
    extends State<PermissionRequestBottomsheet> {
  DateTime? startDate;
  TimeOfDay? time;
  String selectedShift = '';
  final TextEditingController reasonController = TextEditingController();

  @override
  void dispose() {
    reasonController.dispose();
    super.dispose();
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

    return Consumer2<RequestFormViewModel, PermissionViewModel>(
      builder: (context, vm, pvm, child) {
        return Stack(
          children: [
            Container(
              height: MediaQuery.of(context).size.height,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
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
                              'Permission Request',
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
                            CategoryLabel(
                              label: "Category",
                              items: vm.categories,
                              selectedValue: vm.selectedCategory,
                              onSelected: (value){
                                setState(() {
                                  vm.updateCategory(value);
                                });
                              },
                              icon: LucideIcons.calendar,
                              isNoIcon: false,
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        Row(
                          children: [
                            DatePickLabel(
                              label: 'Date',
                              startDate: startDate,
                              onDateChanged: (date) {
                                setState(() {
                                  startDate = date;
                                });
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),

                        Row(
                          children: [
                            TimePickLabel(
                              label: 'Arrive Time',
                              initialTime: time,
                              onTimeChanged: (newTime) {
                                setState(() {
                                  time = newTime;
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
                                onChanged: (value) {
                                  vm.updateShift('Morning');
                                },
                              ),
                            ),
                            Expanded(
                              child: CheckBoxLabel(
                                label: 'Afternoon',
                                onChanged: (value) {
                                  vm.updateShift('Afternoon');
                                },
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        // Reason for Leave
                        RichText(
                          text: TextSpan(
                            text: 'Reason for Leave ',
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
                              borderSide:
                                  BorderSide(color: Colors.grey.shade100),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(
                                  color: Colors.lightBlue, width: 1.5),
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
                              if (startDate == null || time == null) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content:
                                        Text('Please select date and time'),
                                  ),
                                );
                                return;
                              }

                              if (reasonController.text.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Please provide a reason'),
                                  ),
                                );
                                return;
                              }

                              pvm.addPermission(PermissionModel(
                                  id: _generateId(),
                                  name: 'Permission',
                                  description: reasonController.text,
                                  category: vm.selectedCategory ?? 'No select',
                                  requestDate: startDate.toString(),
                                  status: 'Pending',
                                  requestTime:
                                      time?.toFormattedTime ?? 'No set',
                                  shift: vm.selectedShift ?? "No Shift",
                                  user: authVM.currentUser,
                                  createdAt: DateTime.now().toString(),
                                  updatedAt: DateTime.now().toString()));
                              vm.updateMenuOpen(false);
                              vm.updateCategory('');
                              vm.updateShift('');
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
                  shadowColor: Colors.black.withValues(alpha: 0.3),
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
