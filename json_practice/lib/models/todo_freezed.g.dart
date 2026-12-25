// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'todo_freezed.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TodoFreezed _$TodoFreezedFromJson(Map<String, dynamic> json) => _TodoFreezed(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  isCompleted: json['isCompleted'] as bool? ?? false,
  notes: json['notes'] as String?,
  priority: (json['priority'] as num?)?.toInt() ?? 2,
);

Map<String, dynamic> _$TodoFreezedToJson(_TodoFreezed instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'isCompleted': instance.isCompleted,
      'notes': instance.notes,
      'priority': instance.priority,
    };
