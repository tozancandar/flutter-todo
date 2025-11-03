import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:to_to_app/models/todo.dart';

class TodoProvider extends ChangeNotifier {
  final List<Todo> _todos = [];

  List<Todo> get todos => UnmodifiableListView(_todos);

  void addTodo(String title, String description) {
    final newTodo = Todo(
      id: DateTime.now().microsecondsSinceEpoch,
      title: title,
      description: description,
      creationDate: DateTime.now().toString(),
    );

    _todos.insert(0, newTodo);
    notifyListeners();
  }

  void deleteTodo(int id) {
    _todos.removeWhere((todo) => todo.id == id);
    notifyListeners();
  }
}
