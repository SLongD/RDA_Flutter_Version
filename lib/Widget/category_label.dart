import 'package:flutter/material.dart';
import 'package:flutter_start/ViewModel/request_form_view_model.dart';
import 'package:provider/provider.dart';

class CategoryLabel extends StatefulWidget {
  final String label;
  final List<String> items;
  final String? selectedValue;
  final Function(String) onSelected;

  final IconData? icon; 
  final double? width; 
  final bool? isNoIcon; 
  final double? height;

  const CategoryLabel({
    super.key,
    required this.label,
    required this.items,
    required this.selectedValue,
    required this.onSelected,
    this.icon, 
    this.width, 
    this.isNoIcon, 
    this.height,
  });

  @override
  State<CategoryLabel> createState() => _CategoryLabelState();
}

class _CategoryLabelState extends State<CategoryLabel> {
  final GlobalKey _buttonKey = GlobalKey();

  void _showMenu(BuildContext context, RequestFormViewModel vm) {
    final RenderBox renderBox =
        _buttonKey.currentContext!.findRenderObject() as RenderBox;
    final Size size = renderBox.size;
    final Offset offset = renderBox.localToGlobal(Offset.zero);

    showMenu<String>(
      context: context,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      constraints: BoxConstraints(
        minWidth: size.width,
        maxWidth: size.width,
      ),
      position: RelativeRect.fromLTRB(
        offset.dx,
        offset.dy + size.height + 4,
        offset.dx + size.width,
        offset.dy + size.height,
      ),
      items: widget.items.map((String category) {
        return PopupMenuItem<String>(
          value: category,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
          child: SizedBox(
            width: double.infinity,
            child: Text(category),
          ),
        );
      }).toList(),
    ).then((value) {
      if (value != null) {
        widget.onSelected(value);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<RequestFormViewModel>();

    Widget content = Container(
      color: Colors.white,
      width: widget.width ?? double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.label ?? "Category",
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 7),
          GestureDetector(
            onTap: () => _showMenu(context, vm),
            child: Container(
              key: _buttonKey,
              width: double.infinity,
              height: widget.height,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: widget.selectedValue != null &&
                            widget.selectedValue!.isNotEmpty
                        ? Text(
                            widget.selectedValue!,
                            style: const TextStyle(color: Colors.black),
                          )
                        : const Text(
                            "Select Category",
                            style: TextStyle(color: Colors.grey),
                          ),
                  ),
                  if (widget.isNoIcon != true)
                    const Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: Colors.grey,
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );

    return widget.width == null ? Expanded(child: content) : content;
  }
}