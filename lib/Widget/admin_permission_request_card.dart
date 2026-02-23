
import 'package:flutter/material.dart';
import 'package:flutter_start/Model/Enum/request_status_color.dart';
import 'package:flutter_start/Model/permission_model.dart';
import 'package:flutter_start/extensions/date_format_extension.dart';

class AdminPermissionRequestCard extends StatelessWidget {
  final PermissionModel? requestData; 

  const AdminPermissionRequestCard({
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
                    backgroundImage: NetworkImage(requestData?.user?.image?? "https://i.pinimg.com/736x/3d/71/4f/3d714ff27bc67039cfc70c4b28cac922.jpg"),
                    radius: 30,
                  ),
                  const SizedBox(height: 5),
                  Text(requestData?.user?.username?? "No NO", 
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                    ),
                  )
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
                borderRadius: BorderRadius.circular(16)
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
                              fontSize: 16,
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
                        fontSize: 14,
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
                                fontSize: 12,
                                color: Colors.blue,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(width: 15),
                  
                        Row(
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.alarm, size: 20, color: Colors.blue),
                                const SizedBox(width: 4),
                                Text(
                                  requestData?.requestTime ?? '09:00 AM',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.blue,
                                  ),
                                ),
                                const SizedBox(width: 20),
                                Text("Student",
                                  style: TextStyle(
                                    color:Colors.red,
                                    fontSize: 12
                                  ),
                                )
                              ],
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