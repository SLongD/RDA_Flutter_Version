

import 'package:flutter/material.dart';
import 'package:flutter_start/ViewModel/permission_view_model.dart';
import 'package:flutter_start/Widget/request_card.dart';
import 'package:flutter_start/Feature/Request/Student/permission_detail.dart';
import 'package:provider/provider.dart';

class PermissionTab extends StatelessWidget {
  const PermissionTab({super.key});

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
                        PermissionDetail(detailData: vmp.permissionData[index]),
                  ),
                );
              },
              child: RequestCard(
                requestData: vmp.permissionData[index],
              ),
            );
          },
        )
      ),
    );
  }
}

