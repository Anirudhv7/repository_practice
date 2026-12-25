import 'dart:convert';

import 'package:json_practice/models/todo.dart';

void main() {
  final Map<String, dynamic> todoMap = Todo(
    id: 1,
    title: "learn Dart",
    isCompleted: true,
    notes: "Writtend by Hand",
    priority: 3,
  ).toJson();
  print(todoMap);
  final String encodedTodo = jsonEncode(todoMap);
  print(encodedTodo);

  final Map<String, dynamic> decodedTodo = jsonDecode(encodedTodo);

  final restoredTodo = Todo.fromJson(decodedTodo);

  print(restoredTodo.runtimeType);
  print(restoredTodo.id);
  print(restoredTodo.title);
  print(restoredTodo.isCompleted);
  print(restoredTodo.notes);
  print(restoredTodo.priority);
}
