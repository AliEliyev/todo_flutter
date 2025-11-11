import 'package:flutter/foundation.dart';
import 'package:todo_flutter/domain/models/FilterOption.dart';
import '../../domain/models/TodoModel.dart';

class TodoViewModel extends ChangeNotifier{

  List<TodoModel> _allTodo = [
    TodoModel(title: "Title", description: "description")
  ];
  List<TodoModel> _todoState = [];
  List<TodoModel> get todoState => _todoState;

  FilterOption currentFilter = FilterOption.all;

  TodoViewModel() {
    refreshCurrentFilter();
  }

  Future<void> deleteTodo(TodoModel item) async {
    _allTodo = _allTodo.where((e) => e.id != item.id).toList();
    await refreshCurrentFilter();
  }

  Future<void> addTodo(TodoModel item) async {
    _allTodo = [..._allTodo,item];
    await refreshCurrentFilter();
  }

  Future<void> updateTodo(TodoModel item) async{
    _allTodo = _allTodo.map((e){
      if(e.id == item.id){
        return item;
      }
      return e;
    }).toList();
    await refreshCurrentFilter();
  }

  Future<void> filterTodo(FilterOption filter) async{
    currentFilter = filter;

    switch(filter){

      case FilterOption.all:
        _todoState = _allTodo;
        break;
      case FilterOption.completed:
        _todoState = _allTodo.where((e) => e.isCompleted).toList();
        break;
      case FilterOption.active:
        _todoState = _allTodo.where((e) => !e.isCompleted).toList();
        break;
    }

    notifyListeners();
  }

  Future<void> refreshCurrentFilter() async {
    await filterTodo(currentFilter);
  }
}