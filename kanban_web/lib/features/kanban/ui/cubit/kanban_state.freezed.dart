// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'kanban_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$KanbanState {

 bool get isLoading; List<KanbanColumn> get columns; String? get errorMessage; String? get infoMessage; bool get isSaving;
/// Create a copy of KanbanState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KanbanStateCopyWith<KanbanState> get copyWith => _$KanbanStateCopyWithImpl<KanbanState>(this as KanbanState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is KanbanState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other.columns, columns)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.infoMessage, infoMessage) || other.infoMessage == infoMessage)&&(identical(other.isSaving, isSaving) || other.isSaving == isSaving));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(columns),errorMessage,infoMessage,isSaving);

@override
String toString() {
  return 'KanbanState(isLoading: $isLoading, columns: $columns, errorMessage: $errorMessage, infoMessage: $infoMessage, isSaving: $isSaving)';
}


}

/// @nodoc
abstract mixin class $KanbanStateCopyWith<$Res>  {
  factory $KanbanStateCopyWith(KanbanState value, $Res Function(KanbanState) _then) = _$KanbanStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, List<KanbanColumn> columns, String? errorMessage, String? infoMessage, bool isSaving
});




}
/// @nodoc
class _$KanbanStateCopyWithImpl<$Res>
    implements $KanbanStateCopyWith<$Res> {
  _$KanbanStateCopyWithImpl(this._self, this._then);

  final KanbanState _self;
  final $Res Function(KanbanState) _then;

/// Create a copy of KanbanState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? columns = null,Object? errorMessage = freezed,Object? infoMessage = freezed,Object? isSaving = null,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,columns: null == columns ? _self.columns : columns // ignore: cast_nullable_to_non_nullable
as List<KanbanColumn>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,infoMessage: freezed == infoMessage ? _self.infoMessage : infoMessage // ignore: cast_nullable_to_non_nullable
as String?,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [KanbanState].
extension KanbanStatePatterns on KanbanState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _KanbanState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _KanbanState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _KanbanState value)  $default,){
final _that = this;
switch (_that) {
case _KanbanState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _KanbanState value)?  $default,){
final _that = this;
switch (_that) {
case _KanbanState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  List<KanbanColumn> columns,  String? errorMessage,  String? infoMessage,  bool isSaving)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _KanbanState() when $default != null:
return $default(_that.isLoading,_that.columns,_that.errorMessage,_that.infoMessage,_that.isSaving);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  List<KanbanColumn> columns,  String? errorMessage,  String? infoMessage,  bool isSaving)  $default,) {final _that = this;
switch (_that) {
case _KanbanState():
return $default(_that.isLoading,_that.columns,_that.errorMessage,_that.infoMessage,_that.isSaving);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  List<KanbanColumn> columns,  String? errorMessage,  String? infoMessage,  bool isSaving)?  $default,) {final _that = this;
switch (_that) {
case _KanbanState() when $default != null:
return $default(_that.isLoading,_that.columns,_that.errorMessage,_that.infoMessage,_that.isSaving);case _:
  return null;

}
}

}

/// @nodoc


class _KanbanState extends KanbanState {
  const _KanbanState({this.isLoading = false, final  List<KanbanColumn> columns = const <KanbanColumn>[], this.errorMessage, this.infoMessage, this.isSaving = false}): _columns = columns,super._();
  

@override@JsonKey() final  bool isLoading;
 final  List<KanbanColumn> _columns;
@override@JsonKey() List<KanbanColumn> get columns {
  if (_columns is EqualUnmodifiableListView) return _columns;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_columns);
}

@override final  String? errorMessage;
@override final  String? infoMessage;
@override@JsonKey() final  bool isSaving;

/// Create a copy of KanbanState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$KanbanStateCopyWith<_KanbanState> get copyWith => __$KanbanStateCopyWithImpl<_KanbanState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _KanbanState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other._columns, _columns)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.infoMessage, infoMessage) || other.infoMessage == infoMessage)&&(identical(other.isSaving, isSaving) || other.isSaving == isSaving));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(_columns),errorMessage,infoMessage,isSaving);

@override
String toString() {
  return 'KanbanState(isLoading: $isLoading, columns: $columns, errorMessage: $errorMessage, infoMessage: $infoMessage, isSaving: $isSaving)';
}


}

/// @nodoc
abstract mixin class _$KanbanStateCopyWith<$Res> implements $KanbanStateCopyWith<$Res> {
  factory _$KanbanStateCopyWith(_KanbanState value, $Res Function(_KanbanState) _then) = __$KanbanStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, List<KanbanColumn> columns, String? errorMessage, String? infoMessage, bool isSaving
});




}
/// @nodoc
class __$KanbanStateCopyWithImpl<$Res>
    implements _$KanbanStateCopyWith<$Res> {
  __$KanbanStateCopyWithImpl(this._self, this._then);

  final _KanbanState _self;
  final $Res Function(_KanbanState) _then;

/// Create a copy of KanbanState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? columns = null,Object? errorMessage = freezed,Object? infoMessage = freezed,Object? isSaving = null,}) {
  return _then(_KanbanState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,columns: null == columns ? _self._columns : columns // ignore: cast_nullable_to_non_nullable
as List<KanbanColumn>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,infoMessage: freezed == infoMessage ? _self.infoMessage : infoMessage // ignore: cast_nullable_to_non_nullable
as String?,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
