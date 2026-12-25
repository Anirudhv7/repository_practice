import 'package:freezed_annotation/freezed_annotation.dart';

part 'todo_freezed.freezed.dart';
part 'todo_freezed.g.dart';

@freezed
abstract class TodoFreezed with _$TodoFreezed {
  const factory TodoFreezed({
    required int id,
    required String title,
    @Default(false) bool isCompleted,
    String? notes,
    @Default(2) int priority,
  }) = _TodoFreezed;

  factory TodoFreezed.fromJson(Map<String, dynamic> json) =>
      _$TodoFreezedFromJson(json);
}
