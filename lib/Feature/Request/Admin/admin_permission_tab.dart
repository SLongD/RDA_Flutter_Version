

import 'package:flutter/material.dart';
import 'package:flutter_start/Feature/Request/Admin/admin_permission_detail.dart';
import 'package:flutter_start/ViewModel/permission_view_model.dart';
import 'package:flutter_start/Widget/admin_request_card.dart';
import 'package:flutter_start/Widget/request_card.dart';
import 'package:flutter_start/Feature/Request/Student/permission_detail.dart';
import 'package:provider/provider.dart';

class AdminPermissionTab extends StatelessWidget {
  const AdminPermissionTab({super.key});

  @override
  Widget build(BuildContext context) {
    final vmp = context.watch<PermissionViewModel>();
    return Container(
      color: Colors.grey.shade200,
      child: MediaQuery.removePadding(
        context: context,
        removeTop: true,
      child:  ListView.builder(
          itemCount: vmp.permissionData.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        AdminPermissionDetail(detailData: vmp.permissionData[index]),
                  ),
                );
              },
              child: AdminRequestCard(
                requestData: vmp.permissionData[index],
              ),
            );
          },
        )
      ),
    );
  }
}

