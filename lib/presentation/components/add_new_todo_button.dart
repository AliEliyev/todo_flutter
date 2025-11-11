import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../domain/models/TodoModel.dart';
import '../viewmodel/TodoViewModel.dart';
import 'new_todo_bottom_sheet.dart';

class AddNewTodoButton extends StatelessWidget {
  const AddNewTodoButton({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: () {
        showNewTodoBottomSheet(
          context: context,
          onSubmit: (title, desc) {
            final newTodo = TodoModel(
              id: DateTime.now().millisecondsSinceEpoch,
              title: title,
              description: desc,
            );
            context.read<TodoViewModel>().addTodo(newTodo);
          },
        );
      },
      tooltip: 'Add Todo',
      shape: CircleBorder(),
      backgroundColor: Color(0xFFF76C6A),
      child: const Icon(Icons.add, size: 36, color: Colors.white),
    );
  }
}
