import 'dart:convert';

import 'package:json_practice/models/todo_freezed.dart';
import 'package:test/test.dart';

void main() {
  test('todo round-trips through JSON', () {
    const todo = TodoFreezed(
      id: 1,
      title: 'Learn Dart',
      isCompleted: true,
      notes: 'Practice serialization',
      priority: 3,
    );

    final decoded =
        jsonDecode(jsonEncode(todo.toJson())) as Map<String, dynamic>;
    expect(TodoFreezed.fromJson(decoded), todo);
  });

  test('todo JSON applies defaults when optional keys are absent', () {
    final todo = TodoFreezed.fromJson({'id': 1, 'title': 'Learn Dart'});

    expect(todo, const TodoFreezed(id: 1, title: 'Learn Dart'));
    expect(todo.isCompleted, isFalse);
    expect(todo.priority, 2);
    expect(todo.notes, isNull);
  });
}
