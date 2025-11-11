import 'package:flutter/material.dart';
import 'package:todo_flutter/domain/models/FilterOption.dart';

Future<void> showFilterDialog({
  required BuildContext context,
  required FilterOption selectedFilter,
  required ValueChanged<FilterOption> onFilterSelected,
}) async {
  await showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children:
              FilterOption.values.map((option) {
                final isSelected = option == selectedFilter;
                return InkWell(
                  onTap: () {
                    onFilterSelected(option);
                    Navigator.pop(context);
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Row(
                      children: [
                        Radio<FilterOption>(
                          value: option,
                          groupValue: selectedFilter,
                          onChanged: (_) {
                            onFilterSelected(option);
                            Navigator.pop(context);
                          },
                          activeColor: const Color(0xFFFF6B6B),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          option.label,
                          style: TextStyle(
                            color:
                                isSelected
                                    ? const Color(0xFFFF6B6B)
                                    : Colors.black,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
        ),
      );
    },
  );
}
