import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../domain/models/FilterOption.dart';
import '../viewmodel/TodoViewModel.dart';

class FilterDialog extends StatelessWidget {
  const FilterDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final viewmodel = context.read<TodoViewModel>();
    final selectedFilter = viewmodel.currentFilter;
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
              viewmodel.filterTodo(option);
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
                      viewmodel.filterTodo(option);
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
  }
}
