import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String value;
  final ValueChanged<String> onValueChange;
  final String label;
  final bool singleLine;

  const CustomTextField({
    super.key,
    required this.value,
    required this.label,
    required this.onValueChange,
    this.singleLine = false
});

  @override
  Widget build(BuildContext context) {
    final white = Colors.white;

    return TextField(
      controller: TextEditingController(text: value)
      ..selection = TextSelection.collapsed(offset: value.length),
      onChanged: onValueChange,
      maxLines: singleLine ? 1 : null,
      style: TextStyle(color: white),
      cursorColor: white,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: white.withValues(alpha: 0.5)),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: white)
        ),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: white.withValues(alpha: 0.5))
        )
      ),
    );
  }
}
