import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_flutter/presentation/components/todo_item.dart';
import 'package:todo_flutter/presentation/viewmodel/TodoViewModel.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => TodoViewModel())],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
      ),
      home: const MainView(),
    );
  }
}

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
        actions: [IconButton(onPressed: () {}, icon: Icon(Icons.filter_list))],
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
                      onClickCheckbox: viewModel.updateTodo);
                },
              ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        tooltip: 'Increment',
        shape: CircleBorder(),
        backgroundColor: Color(0xFFF76C6A),
        child: const Icon(Icons.add, size: 36, color: Colors.white),
      ),
    );
  }
}
