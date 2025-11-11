import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {
  final TextEditingController? controller;
  final ValueChanged<String> onValueChange;
  final String label;
  final bool singleLine;

  const CustomTextField({
    super.key,
    this.controller,
    required this.label,
    required this.onValueChange,
    this.singleLine = false,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late final TextEditingController controller;

  @override
  void initState() {
    controller = widget.controller ?? TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final white = Colors.white;

    return TextField(
      controller:
          controller
            ..selection = TextSelection.collapsed(
              offset: controller.text.length,
            ),
      onChanged: widget.onValueChange,
      maxLines: widget.singleLine ? 1 : null,
      style: TextStyle(color: white),
      cursorColor: white,
      decoration: InputDecoration(
        labelText: widget.label,
        labelStyle: TextStyle(color: white.withValues(alpha: 0.5)),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: white),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: white.withValues(alpha: 0.5)),
        ),
      ),
    );
  }
}
