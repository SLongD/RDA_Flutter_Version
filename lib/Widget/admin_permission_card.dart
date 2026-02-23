import 'package:flutter/material.dart';
import 'package:flutter_start/Model/Enum/request_status_color.dart';
import 'package:flutter_start/Model/permission_model.dart';
import 'package:flutter_start/extensions/date_format_extension.dart';


class AdminPermissionCard extends StatelessWidget {
  final PermissionModel? permissionModel;
  const AdminPermissionCard({
    super.key,
    this.permissionModel,
  });

  Color getStatusColor() {
    switch (permissionModel?.status) {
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
    RequestStatusColor statusColor = RequestStatusColor.fromStatus(permissionModel?.status);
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
                color: statusColor.getStatusColor(),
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
                        CircleAvatar(
                          radius: 25,
                          backgroundImage:
                              NetworkImage(permissionModel?.user?.image?? "https://i.pinimg.com/736x/3d/71/4f/3d714ff27bc67039cfc70c4b28cac922.jpg"),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "${permissionModel?.user?.firstName?? "No name"} ${permissionModel?.user?.lastName?? "No name"}",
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
                            color: statusColor.getStatusBackgroundColor(),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: statusColor.getStatusColor()),
                          ),
                          child: Text(
                            permissionModel?.status ?? 'Pending',
                            style: TextStyle(
                              fontSize: 12,
                              color: statusColor.getStatusColor(),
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
                                  permissionModel?.requestDate.toFormattedDate?? "",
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
                                  permissionModel?.shift?? "Moring",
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
                                permissionModel?.description?? "I want to relax",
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
