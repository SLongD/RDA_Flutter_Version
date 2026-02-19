

import 'package:flutter/material.dart';

class SwitcherLabel extends StatefulWidget {
  const SwitcherLabel({super.key});
  
  @override
  State<SwitcherLabel> createState() => _SwitcherLabel();
}

class _SwitcherLabel extends State<SwitcherLabel> {
  bool isOn = false;

  @override
  Widget build(BuildContext context) {
    return Switch(
      value: isOn,
      onChanged: (bool value){
        setState(() {
          isOn = value;
        });
      },
      activeColor: Colors.green,
      inactiveThumbColor: Colors.grey,
    );
  }
}