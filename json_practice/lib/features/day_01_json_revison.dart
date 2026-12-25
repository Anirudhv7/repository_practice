import 'dart:convert';

import 'package:json_practice/models/todo_revison.dart';

void main() {
  final Map<String, dynamic> todos = TodoRevison(
    id: 1,
    title: "Revison Test",
    isCompleted: true,
    // notes: "Hand Written without any help",
    priority: 3,
  ).toJson();
  print(todos);

  final String encodedTodos = jsonEncode(todos);
  print(encodedTodos);

  final Map<String, dynamic> decodedTodos = jsonDecode(encodedTodos);
  final fianlTodo = TodoRevison.fromJson(decodedTodos);

  print(fianlTodo.runtimeType);
  print(fianlTodo.id);
  print(fianlTodo.title);
  print(fianlTodo.isCompleted);
  print(fianlTodo.notes);
  print(fianlTodo.priority);

  final updatedTodo = fianlTodo.copyWith(title: "New todo with copyWith");

  print(updatedTodo.runtimeType);
  print(updatedTodo.id);
  print(updatedTodo.title);
  print(updatedTodo.isCompleted);
  print(updatedTodo.notes);
  print(updatedTodo.priority);

  final allUpdates = fianlTodo.copyWith(
    id: 4,
    title: "All 5 updates",
    isCompleted: false,
    priority: 11,
  );
  print(allUpdates.runtimeType);
  print(allUpdates.id);
  print(allUpdates.title);
  print(allUpdates.isCompleted);
  print(allUpdates.notes);
  print(allUpdates.priority);

  final noUpdates = fianlTodo.copyWith();
  print(jsonEncode(noUpdates.toJson()));
}
