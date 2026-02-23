import 'package:flutter/material.dart';
import 'package:flutter_start/Model/Enum/request_status_color.dart';
import 'package:flutter_start/Model/overtime_model.dart';
import 'package:flutter_start/extensions/date_format_extension.dart';
import 'package:lucide_icons/lucide_icons.dart';

class StudentOvertimeCard extends StatelessWidget {
  final OvertimeModel? requestData;

  const StudentOvertimeCard({
    super.key,
    this.requestData,
  });

  @override
  Widget build(BuildContext context) {
    RequestStatusColor colorStatus =
        RequestStatusColor.fromStatus(requestData?.status);
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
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
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(width: 10),

            Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    backgroundImage: NetworkImage(requestData?.user?.image ??
                        "https://i.pinimg.com/736x/3d/71/4f/3d714ff27bc67039cfc70c4b28cac922.jpg"),
                    radius: 35,
                  ),
                  const SizedBox(height: 5),
                ],
              ),
            ),

            const SizedBox(width: 15),
            // Left colored border
            Container(
              margin: EdgeInsets.symmetric(vertical: 16),
              width: 4,
              decoration: BoxDecoration(
                  color: colorStatus.getStatusColor(),
                  borderRadius: BorderRadius.circular(16)),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Text(
                            requestData?.user?.username ?? "Kimlong",
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                            maxLines: 1,
                            softWrap: true,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    Row(
                      children: [
                        Icon(
                          LucideIcons.scrollText,
                          color: Colors.grey,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            requestData?.description ?? 'No description',
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.grey,
                            ),
                            maxLines: 1,
                            softWrap: true,
                            overflow: TextOverflow.visible,
                          ),
                        )
                      ],
                    ),
                    const SizedBox(height: 15),
                    Row(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              const Icon(LucideIcons.calendarCheck,
                                  size: 20, color: Colors.blue),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  (requestData?.requestDate ?? '2025-10-26')
                                      .toFormattedStringDate(),
                                  style: const TextStyle(
                                      fontSize: 12, color: Colors.blue),
                                  maxLines: 1,
                                  overflow: TextOverflow.visible,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: Row(
                            children: [
                              const Icon(LucideIcons.alarmClock,
                                  size: 20, color: Colors.blue),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  requestData?.requestTime ?? '09:00 AM',
                                  style: const TextStyle(
                                      fontSize: 12, color: Colors.blue),
                                  maxLines: 1,
                                  overflow: TextOverflow.visible,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    )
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
