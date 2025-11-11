import 'package:flutter/material.dart';
import 'package:todo_flutter/domain/models/TodoModel.dart';
import 'new_todo_bottom_sheet_widget.dart';

Future<void> showNewTodoBottomSheet({
  required BuildContext context,
  TodoModel? item,
}) async {
  await showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Color(0xFFF79E89),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (context) {
      return NewTodoBottomSheet(
        item: item,
      );
    },
  );
}
