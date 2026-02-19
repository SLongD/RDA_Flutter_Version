
import 'package:flutter/material.dart';
import 'package:flutter_start/CustomComponent/admin_app_bar.dart';
import 'package:flutter_start/CustomComponent/admin_custom_tab_bar.dart';
class AdminRequestScreen extends StatelessWidget {
  const AdminRequestScreen({super.key});

  //final ValueChanged<bool>? onFabMenuOpenChanged;

  @override
  Widget build(BuildContext context) {
    
    return Column(
      children: [
        AdminAppBar(),
        Expanded(
          child: AdminCustomTabBar(),
        ),
      ],
    );
  }
}