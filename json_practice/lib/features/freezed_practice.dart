import 'package:json_practice/models/todo_freezed.dart';

import 'dart:convert';

void main() {
  final TodoFreezed todo = TodoFreezed(id: 1, title: "freezed test");

  print(todo.toString());

  final updatedTodo = todo.copyWith(id: 2);
  print(updatedTodo.toString());

  final updatedTodos = todo.copyWith(
    id: 5,
    title: "new title",
    notes: "Test",
    priority: 1,
  );
  print(updatedTodos);

  final notestonull = updatedTodos.copyWith(notes: null);
  print(notestonull.toString());

  final todojson = todo.toJson();
  print(todojson);

  final todoFromJson = TodoFreezed.fromJson(todojson);
  print(todoFromJson);

  final List<TodoFreezed> todoList = [
    TodoFreezed(id: 1, title: "ajf"),
    TodoFreezed(id: 2, title: "sljgfn"),
    TodoFreezed(id: 3, title: "jkafh"),
    TodoFreezed(id: 4, title: "skjhfsiolj"),
    TodoFreezed(id: 5, title: "skaujhf"),
  ];

  final List<Map<String, dynamic>> serializedTodos = todoList
      .map((item) => item.toJson())
      .toList();

  final encodedTo = jsonEncode(serializedTodos);

  print(encodedTo);

  final List<dynamic> decodeto = jsonDecode(encodedTo) as List<dynamic>;

  final List<TodoFreezed> reDoneTodo = decodeto
      .map((item) => TodoFreezed.fromJson(item))
      .toList();

  print(reDoneTodo);

  final Map<String, dynamic> incompleteTodo = {'id': 22, 'title': 'Hello'};

  final finaltodo = TodoFreezed.fromJson(incompleteTodo);

  print(finaltodo);
}
