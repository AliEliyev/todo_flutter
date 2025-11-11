import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_flutter/presentation/components/add_new_todo_button.dart';
import 'package:todo_flutter/presentation/components/filter_dialog.dart';
import 'package:todo_flutter/presentation/viewmodel/TodoViewModel.dart';

import 'components/todo_item.dart';

class MainView extends StatelessWidget {
  const MainView({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<TodoViewModel>();
    final todos = viewModel.todoState;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text("LIST OF TODO"),
        leading: Icon(Icons.list, size: 36),
        actions: [
          IconButton(
            onPressed: () async {
              await showFilterDialog(
                context: context,
                selectedFilter: viewModel.currentFilter,
                onFilterSelected: viewModel.filterTodo,
              );
            },
            icon: Icon(Icons.filter_list),
          ),
        ],
        foregroundColor: Color(0xFFF76C6A),
      ),
      body:
          todos.isEmpty
              ? const Center(child: Text("No Todos Yet"))
              : ListView.builder(
                itemCount: todos.length,
                itemBuilder: (context, index) {
                  return TodoUiItem(
                    item: todos[index],
                    onClickDelete: viewModel.deleteTodo,
                    onClickCheckbox: viewModel.updateTodo,
                  );
                },
              ),
      floatingActionButton: AddNewTodoButton(),
    );
  }
}
