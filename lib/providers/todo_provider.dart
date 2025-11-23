import 'package:flutter/material.dart';
import '../data/todo_storage.dart';
import '../models/todo.dart';

class TodoProvider extends ChangeNotifier {
  final TodoStorage storage;
  List<Todo> todos = [];

  TodoProvider({required this.storage}) {
    _load();
  }

  Future<void> _load() async {
    todos = await storage.loadTodos();
    notifyListeners();
  }

  Future<void> addTodo(Todo todo) async {
    todos.insert(0, todo);
    await storage.saveTodos(todos);
    notifyListeners();
  }

  Future<void> toggleDone(Todo todo) async {
    todo.done = !todo.done;
    await storage.saveTodos(todos);
    notifyListeners();
  }

  Future<void> deleteTodo(Todo todo) async {
    todos.removeWhere((e) => e.id == todo.id);
    await storage.saveTodos(todos);
    notifyListeners();
  }
}
