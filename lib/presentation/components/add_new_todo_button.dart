import 'package:flutter/material.dart';
import 'new_todo_fun.dart';

class AddNewTodoButton extends StatelessWidget {
  const AddNewTodoButton({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: () {
        showNewTodoBottomSheet(context: context);
      },
      tooltip: 'Add Todo',
      shape: CircleBorder(),
      backgroundColor: Color(0xFFF76C6A),
      child: const Icon(Icons.add, size: 36, color: Colors.white),
    );
  }
}
