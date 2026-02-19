

import 'package:flutter/material.dart';
import 'package:flutter_start/ViewModel/request_form_view_model.dart';
import 'package:provider/provider.dart';

class CheckBoxLabel extends StatefulWidget {
  final String label;

  final ValueChanged<bool>? onChanged;

  const CheckBoxLabel({
    super.key,
    required this.label,
    this.onChanged,
  });

  @override
  State<CheckBoxLabel> createState() => _CheckBoxLabelState();
}

class _CheckBoxLabelState extends State<CheckBoxLabel> {
  String selectedShift = '';
  @override
  Widget build(BuildContext context) {
    final vm = context.read<RequestFormViewModel>();
    final bool isSelected = vm.selectedShift == widget.label;
    return InkWell(
      onTap: () {
        vm.updateShift( widget.label);
      },
      child: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              border: Border.all(
                color: isSelected ? Colors.blue : Colors.grey.shade400,
                width: 1.5,
              ),
              borderRadius: BorderRadius.circular(4),
              color: isSelected ? Colors.blue : Colors.transparent,
            ),
            child: isSelected
                ? const Icon(Icons.check, size: 14, color: Colors.white)
                : null,
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              widget.label,
              style: const TextStyle(fontSize: 12, color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }
}