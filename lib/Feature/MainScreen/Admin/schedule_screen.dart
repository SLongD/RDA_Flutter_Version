import 'package:flutter/material.dart';
import 'package:flutter_start/CustomComponent/admin_app_bar.dart';
import 'package:flutter_start/Widget/schedule_card.dart';
import 'package:flutter_start/service/excel_upload_service.dart';

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> with SingleTickerProviderStateMixin {
  bool _isFabOpen = false;
  late AnimationController _animationController;
  late Animation<double> _slideAnimation;
  late Animation<double> _fadeAnimation;

  // Sample data - replace with your actual data source
  final List<Map<String, dynamic>> scheduleData = [
    {
      'name': 'Vey Sievlang',
      'shift': 'Morning',
      'type': 'Weekend',
      'startTime': '08:00 am',
      'endTime': '12:00 pm',
      'duration': '4-hour',
      'color': Colors.green,
    },
    {
      'name': 'Chea Menglim',
      'shift': 'Afternoon',
      'type': 'Weekend',
      'startTime': '01:30 pm',
      'endTime': '05:30 pm',
      'duration': '2-hour',
      'color': Colors.orange,
    },
    {
      'name': 'Sovan Lynna',
      'shift': 'Evening',
      'type': 'Weekend',
      'startTime': '06:00 pm',
      'endTime': '09:00 pm',
      'duration': '3-hour',
      'color': Colors.black87,
    },
  ];


  

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    
    _slideAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _toggleFab() {
    setState(() {
      _isFabOpen = !_isFabOpen;
      if (_isFabOpen) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    });
  }

  // ─── NEW: Upload handler ───────────────────────────────────────────────────
  Future<void> _uploadExcel() async {
    _toggleFab();

    //setState(() => _isUploading = true);

    try {
      final parsedData = await ExcelUploadService.pickAndParseExcel();

      if (parsedData == null) {
        // User cancelled — do nothing
        return;
      }

      if (parsedData.isEmpty) {
        _showSnackbar('Excel file is empty or has no data rows.', isError: true);
        return;
      }

      // Map parsed Excel rows → your scheduleData format
      // Adjust the key names to match your Excel column headers exactly
      final newSchedules = parsedData.map((row) {
        return {
          'name': row['Name'] ?? '',
          'shift': row['Shift'] ?? '',
          'type': row['Type'] ?? '',
          'startTime': row['Start Time'] ?? '',
          'endTime': row['End Time'] ?? '',
          'duration': row['Duration'] ?? '',
          'color': _colorFromShift(row['Shift'] ?? ''),
        };
      }).toList();

      setState(() {
        scheduleData.addAll(newSchedules);
      });

      _showSnackbar('✓ ${newSchedules.length} schedules imported successfully!');
    } catch (e) {
      _showSnackbar('Failed to upload: $e', isError: true);
    } finally {
      //setState(() => _isUploading = false);
    }
  }

  // Map shift name → color (customize as needed)
  Color _colorFromShift(String shift) {
    switch (shift.toLowerCase()) {
      case 'morning':
        return Colors.green;
      case 'afternoon':
        return Colors.orange;
      case 'evening':
        return Colors.black87;
      default:
        return Colors.blue;
    }
  }

  void _showSnackbar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red.shade600 : Colors.green.shade600,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: Stack(
        children: [
          Column(
            children: [
              AdminAppBar(),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title with filter icon
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Schedule List',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          IconButton(
                            icon: Icon(
                              Icons.tune,
                              color: Colors.blue[700],
                              size: 28,
                            ),
                            onPressed: () {
                              // Add filter functionality
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      
                      // Schedule List
                      Expanded(
                        child: MediaQuery.removePadding(
                          removeTop: true, // Remove top padding
                          removeBottom: true, // Optionally remove bottom padding too
                          context: context,
                          child: ListView.builder(
                            itemCount: scheduleData.length,
                            itemBuilder: (context, index) {
                              return ScheduleCard(
                                data: scheduleData[index],
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // Dark overlay when FAB menu is open
          if (_isFabOpen)
            Positioned.fill(
              child: GestureDetector(
                onTap: _toggleFab,
                child: Container(
                  color: Colors.black.withValues(alpha: 0.2),
                ),
              ),
            ),

        
          // Animated FAB Menu
          Positioned(
            right: 16,
            bottom: 16,
            child: AnimatedBuilder(
              animation: _animationController,
              builder: (context, child) {
                return Container(
                  width: _isFabOpen ? 250 : 70, // Expand width when open
                  height: 70,

                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      // Upload Excel Button
                      if (_isFabOpen)
                        Positioned(
                          right: 5,
                          bottom: 0,
                          child: FadeTransition(
                            opacity: _fadeAnimation,
                            child: SlideTransition(
                              position: Tween<Offset>(
                                begin: const Offset(0.5, 0),
                                end: Offset.zero,
                              ).animate(_slideAnimation),
                              child: Container(
                                padding: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(50),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withValues(alpha: 0.1),
                                      blurRadius: 4,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      width: 50,
                                      height: 50,
                                      decoration: BoxDecoration(
                                        color: Colors.blue[700],
                                        shape: BoxShape.circle,
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.blue.withValues(alpha: 0.3),
                                            blurRadius: 8,
                                            offset: const Offset(0, 4),
                                          ),
                                        ],
                                      ),
                                      child: Material(
                                        color: Colors.transparent,
                                        child: InkWell(
                                          onTap: _uploadExcel,
                                          customBorder: const CircleBorder(),
                                          child: const Center(
                                            child: Icon(
                                              Icons.file_upload_outlined,
                                              color: Colors.white,
                                              size: 28,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 5,
                                      ),
                                      child: const Text(
                                        'Upload Excel',
                                        style: TextStyle(
                                          color: Colors.lightBlue,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 60)
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      
                      // Main FAB
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            color: Colors.blue[400],
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.blue.withValues(alpha: 0.3),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: _toggleFab,
                              customBorder: const CircleBorder(),
                              child: Center(
                                child: AnimatedRotation(
                                  turns: _isFabOpen ? 0.125 : 0,
                                  duration: const Duration(milliseconds: 300),
                                  child: Icon(
                                    _isFabOpen ? Icons.close : Icons.add,
                                    color: Colors.white,
                                    size: 32,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

        ],
      ),
    );
  }
}


  