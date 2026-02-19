

import 'package:flutter/material.dart';
import 'package:flutter_start/CustomComponent/app_bar_component.dart';
import 'package:flutter_start/CustomComponent/custom_tab_bar.dart';

class RequestScreen extends StatelessWidget {
  const RequestScreen({super.key});

  //final ValueChanged<bool>? onFabMenuOpenChanged;

  @override
  Widget build(BuildContext context) {
    
    return Column(
      children: [
        AppBarComponent(),
        Expanded(
          child: CustomTabBar(),
        ),
      ],
    );
  }
}