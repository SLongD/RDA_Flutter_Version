import 'package:flutter/material.dart';
import 'package:flutter_start/Model/Enum/request_status_color.dart';
import 'package:flutter_start/Model/attendance_model.dart';
import 'package:flutter_start/extensions/date_format_extension.dart';

class AdminPermissionCard extends StatelessWidget {
  final AttendanceModel? attendanceModel;
  const AdminPermissionCard({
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
      padding: EdgeInsets.symmetric(vertical: 10),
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
              margin: EdgeInsets.fromLTRB(0, 12, 0, 140),
              width: 8,
              decoration: BoxDecoration(
                color: getStatusColor(),
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(16),
                  bottomRight: Radius.circular(16),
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
                        const CircleAvatar(
                          radius: 25,
                          backgroundImage:
                              AssetImage('assets/image_avarta.jpg'),
                        ),
                        const SizedBox(width: 12),
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Eang Kimlong',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            Text(
                              'PVH',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                        Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 9, vertical: 5),
                          decoration: BoxDecoration(
                            color: getStatusColor().withValues(alpha: 0.09),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: getStatusColor()),
                          ),
                          child: Text(
                            attendanceModel?.status ?? 'Pending',
                            style: TextStyle(
                              fontSize: 12,
                              color: getStatusColor(),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Divider(
                      color: Colors.grey.shade200,
                      thickness: 2,
                    ),
                    const SizedBox(height: 10),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        // Left column — Date + Shift
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Date",
                                  style: TextStyle(color: Colors.grey, fontSize: 14),
                                ),
                                Text(
                                  "27-08-2025",
                                  style: TextStyle(color: Colors.black, fontSize: 16),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Shift",
                                  style: TextStyle(color: Colors.grey, fontSize: 14),
                                ),
                                Text(
                                  "Morning",
                                  style: TextStyle(color: Colors.black, fontSize: 16),
                                ),
                              ],
                            ),
                          ],
                        ),

                        const SizedBox(width: 40),

                        // Right column — Reason (fills remaining width + wraps text)
                        Flexible(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                "Reason",
                                style: TextStyle(color: Colors.grey, fontSize: 14),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                "Dear teacher , My name is Sou Phallin . I would like to ask permission for being late today because my motorcycle is broken . Thank teacher",
                                style: TextStyle(color: Colors.black, fontSize: 16),
                                softWrap: true,         
                                maxLines: 3,
                                overflow: TextOverflow.visible, 
                              ),
                            ],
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
}
