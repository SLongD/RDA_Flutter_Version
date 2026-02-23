
import 'package:flutter/material.dart';
import 'package:flutter_start/Model/attendance_model.dart';
import 'package:flutter_start/extensions/date_format_extension.dart';

class AdminAttendanceCard extends StatelessWidget {
  
  final AttendanceModel? attendanceModel;
  const AdminAttendanceCard({
    super.key,
    this.attendanceModel,
  });

  Color getStatusColor() {
    switch (attendanceModel?.status) {
      case 'Present':
        return const Color.fromARGB(255, 0, 153, 0);
      case 'Late':
        return const Color.fromARGB(255, 255, 153, 0);
      case 'Absent':
        return const Color.fromARGB(255, 255, 0, 0);
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            // Left blue border
            Container(
              width: 13,
              decoration: BoxDecoration(
                color: getStatusColor(),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16),
                  bottomLeft: Radius.circular(16),
                ),
              ),
            ),
            
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 25,
                          backgroundImage: NetworkImage(attendanceModel?.user?.image?? "https://i.pinimg.com/736x/3d/71/4f/3d714ff27bc67039cfc70c4b28cac922.jpg"),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "${attendanceModel?.user?.firstName} ${attendanceModel?.user?.lastName}",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            Text(
                              attendanceModel?.user?.role?? "Student",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                        Spacer(),
                        Text((attendanceModel?.attendanceDate ?? "2025-10-01").toFormattedStringDate(),
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: 30),
                    Row(
                      children: [
                        Expanded(
                          flex: 10, 
                          child: _buildTimeSection(
                            icon: Icons.login_rounded,
                            time: attendanceModel?.checkInTime?.toFormattedTime,
                            label: 'Check-In',
                            color: Colors.blue,
                          ),
                        ),
                        const Spacer(flex: 4), 
                        Expanded(
                          flex: 10, 
                          child: _buildTimeSection(
                            icon: Icons.logout_rounded,
                            time: attendanceModel?.checkOutTime?.toFormattedTime,
                            label: 'Check-Out',
                            color: Colors.blue,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeSection({
    required IconData icon,
    required String? time,
    required String label,
    required Color color,
  }) {
    return Row(
      children: [
        Container(
          width: 45,
          height: 45,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(
            icon,
            color: color,
            size: 24,
          ),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              time ?? "N/A",
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                color: color,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

