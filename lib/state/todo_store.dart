import 'package:flutter/foundation.dart';

import '../models/todo.dart';

class TodoStore extends ChangeNotifier {
  final List<Todo> _todos = [];

  List<Todo> get todos => List.unmodifiable(_todos);

  Todo? findById(String id) {
    for (final todo in _todos) {
      if (todo.id == id) return todo;
    }
    return null;
  }

  void save({
    String? id,
    required String title,
    String note = '',
    DateTime? dueDate,
  }) {
    final existingIndex = id == null
        ? -1
        : _todos.indexWhere((todo) => todo.id == id);

    if (existingIndex == -1) {
      _todos.add(
        Todo(
          id: id ?? DateTime.now().microsecondsSinceEpoch.toString(),
          title: title,
          note: note,
          dueDate: dueDate,
        ),
      );
    } else {
      _todos[existingIndex] = _todos[existingIndex].copyWith(
        title: title,
        note: note,
        dueDate: dueDate,
        clearDueDate: dueDate == null,
      );
    }

    notifyListeners();
  }

  void toggleCompleted(String id) {
    final index = _todos.indexWhere((todo) => todo.id == id);
    if (index == -1) return;

    final todo = _todos[index];
    _todos[index] = todo.copyWith(isCompleted: !todo.isCompleted);
    notifyListeners();
  }

  Todo? remove(String id) {
    final index = _todos.indexWhere((todo) => todo.id == id);
    if (index == -1) return null;

    final removedTodo = _todos.removeAt(index);
    notifyListeners();
    return removedTodo;
  }

  void restore(Todo todo, {int? index}) {
    if (_todos.any((item) => item.id == todo.id)) return;

    var insertAt = _todos.length;
    if (index != null) {
      insertAt = index;
      if (insertAt < 0) insertAt = 0;
      if (insertAt > _todos.length) insertAt = _todos.length;
    }

    _todos.insert(insertAt, todo);
    notifyListeners();
  }
}
