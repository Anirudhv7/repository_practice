// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'todo_freezed.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TodoFreezed {

 int get id; String get title; bool get isCompleted; String? get notes; int get priority;
/// Create a copy of TodoFreezed
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TodoFreezedCopyWith<TodoFreezed> get copyWith => _$TodoFreezedCopyWithImpl<TodoFreezed>(this as TodoFreezed, _$identity);

  /// Serializes this TodoFreezed to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TodoFreezed;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TodoFreezed&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.isCompleted, _this.isCompleted) || other.isCompleted == _this.isCompleted)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.priority, _this.priority) || other.priority == _this.priority));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TodoFreezed;
  return Object.hash(runtimeType,_this.id,_this.title,_this.isCompleted,_this.notes,_this.priority);
}

@override
String toString() {
  final _this = this as TodoFreezed;
  return 'TodoFreezed(id: ${_this.id}, title: ${_this.title}, isCompleted: ${_this.isCompleted}, notes: ${_this.notes}, priority: ${_this.priority})';
}


}

/// @nodoc
abstract mixin class $TodoFreezedCopyWith<$Res>  {
  factory $TodoFreezedCopyWith(TodoFreezed value, $Res Function(TodoFreezed) _then) = _$TodoFreezedCopyWithImpl;
@useResult
$Res call({
 int id, String title, bool isCompleted, String? notes, int priority
});




}
/// @nodoc
class _$TodoFreezedCopyWithImpl<$Res>
    implements $TodoFreezedCopyWith<$Res> {
  _$TodoFreezedCopyWithImpl(this._self, this._then);

  final TodoFreezed _self;
  final $Res Function(TodoFreezed) _then;

/// Create a copy of TodoFreezed
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? isCompleted = null,Object? notes = freezed,Object? priority = null,}) {
  return _then(TodoFreezed(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TodoFreezed].
extension TodoFreezedPatterns on TodoFreezed {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TodoFreezed value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TodoFreezed() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TodoFreezed value)  $default,){
final _that = this;
switch (_that) {
case _TodoFreezed():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TodoFreezed value)?  $default,){
final _that = this;
switch (_that) {
case _TodoFreezed() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  bool isCompleted,  String? notes,  int priority)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TodoFreezed() when $default != null:
return $default(_that.id,_that.title,_that.isCompleted,_that.notes,_that.priority);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  bool isCompleted,  String? notes,  int priority)  $default,) {final _that = this;
switch (_that) {
case _TodoFreezed():
return $default(_that.id,_that.title,_that.isCompleted,_that.notes,_that.priority);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  bool isCompleted,  String? notes,  int priority)?  $default,) {final _that = this;
switch (_that) {
case _TodoFreezed() when $default != null:
return $default(_that.id,_that.title,_that.isCompleted,_that.notes,_that.priority);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TodoFreezed implements TodoFreezed {
  const _TodoFreezed({required this.id, required this.title, this.isCompleted = false, this.notes, this.priority = 2});
  factory _TodoFreezed.fromJson(Map<String, dynamic> json) => _$TodoFreezedFromJson(json);

@override final  int id;
@override final  String title;
@override@JsonKey() final  bool isCompleted;
@override final  String? notes;
@override@JsonKey() final  int priority;

/// Create a copy of TodoFreezed
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TodoFreezedCopyWith<_TodoFreezed> get copyWith => __$TodoFreezedCopyWithImpl<_TodoFreezed>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TodoFreezedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TodoFreezed&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.isCompleted, isCompleted) || other.isCompleted == isCompleted)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.priority, priority) || other.priority == priority));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,isCompleted,notes,priority);
}

@override
String toString() {
    return 'TodoFreezed(id: $id, title: $title, isCompleted: $isCompleted, notes: $notes, priority: $priority)';
}


}

/// @nodoc
abstract mixin class _$TodoFreezedCopyWith<$Res> implements $TodoFreezedCopyWith<$Res> {
  factory _$TodoFreezedCopyWith(_TodoFreezed value, $Res Function(_TodoFreezed) _then) = __$TodoFreezedCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, bool isCompleted, String? notes, int priority
});




}
/// @nodoc
class __$TodoFreezedCopyWithImpl<$Res>
    implements _$TodoFreezedCopyWith<$Res> {
  __$TodoFreezedCopyWithImpl(this._self, this._then);

  final _TodoFreezed _self;
  final $Res Function(_TodoFreezed) _then;

/// Create a copy of TodoFreezed
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? isCompleted = null,Object? notes = freezed,Object? priority = null,}) {
  return _then(_TodoFreezed(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
