
import 'package:flutter/material.dart';
import 'package:flutter_start/Model/Enum/request_status_color.dart';
import 'package:flutter_start/Model/i_request_card_data.dart';
import 'package:flutter_start/extensions/date_format_extension.dart';

class RequestCard extends StatelessWidget {
  final IRequestCardData? requestData; 

  const RequestCard({
    super.key,
    this.requestData,
  }) ;
  
  @override
  Widget build(BuildContext context) {
    RequestStatusColor colorStatus = RequestStatusColor.fromStatus(requestData?.status);
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha:  0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            // Left colored border
            Container(
              width: 13,
              decoration: BoxDecoration(
                color: colorStatus.getStatusColor(),
                borderRadius: const BorderRadius.only(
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
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Text(
                            requestData?.name ?? 'Leave Request',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                          decoration: BoxDecoration(
                            color: colorStatus.getStatusBackgroundColor(),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: colorStatus.getStatusColor()),
                          ),
                          child: Text(
                            requestData?.status ?? 'Pending',
                            style: TextStyle(
                              fontSize: 12,
                              color: colorStatus.getStatusColor(),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Text(
                      requestData?.description ?? 'No description',
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 15),
                    Row(
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.calendar_month, size: 20, color: Colors.blue),
                            const SizedBox(width: 4),
                            Text(
                              (requestData?.requestDate ?? '2025-10-26').toFormattedStringDate(),
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.blue,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(width: 15),
                        Row(
                          children: [
                            const Icon(Icons.alarm, size: 20, color: Colors.blue),
                            const SizedBox(width: 4),
                            Text(
                              requestData?.requestTime ?? '09:00 AM',
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.blue,
                              ),
                            ),
                          ],
                        )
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