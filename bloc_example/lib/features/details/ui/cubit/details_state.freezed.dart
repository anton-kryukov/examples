// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'details_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DetailsState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DetailsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DetailsState()';
}


}

/// @nodoc
class $DetailsStateCopyWith<$Res>  {
$DetailsStateCopyWith(DetailsState _, $Res Function(DetailsState) __);
}


/// Adds pattern-matching-related methods to [DetailsState].
extension DetailsStatePatterns on DetailsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DetailsStateInitial value)?  initial,TResult Function( DetailsStateInProgress value)?  inProgress,TResult Function( DetailsStateSuccess value)?  success,TResult Function( DetailsStateNotFound value)?  notFound,TResult Function( DetailsStateFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DetailsStateInitial() when initial != null:
return initial(_that);case DetailsStateInProgress() when inProgress != null:
return inProgress(_that);case DetailsStateSuccess() when success != null:
return success(_that);case DetailsStateNotFound() when notFound != null:
return notFound(_that);case DetailsStateFailed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DetailsStateInitial value)  initial,required TResult Function( DetailsStateInProgress value)  inProgress,required TResult Function( DetailsStateSuccess value)  success,required TResult Function( DetailsStateNotFound value)  notFound,required TResult Function( DetailsStateFailed value)  failed,}){
final _that = this;
switch (_that) {
case DetailsStateInitial():
return initial(_that);case DetailsStateInProgress():
return inProgress(_that);case DetailsStateSuccess():
return success(_that);case DetailsStateNotFound():
return notFound(_that);case DetailsStateFailed():
return failed(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DetailsStateInitial value)?  initial,TResult? Function( DetailsStateInProgress value)?  inProgress,TResult? Function( DetailsStateSuccess value)?  success,TResult? Function( DetailsStateNotFound value)?  notFound,TResult? Function( DetailsStateFailed value)?  failed,}){
final _that = this;
switch (_that) {
case DetailsStateInitial() when initial != null:
return initial(_that);case DetailsStateInProgress() when inProgress != null:
return inProgress(_that);case DetailsStateSuccess() when success != null:
return success(_that);case DetailsStateNotFound() when notFound != null:
return notFound(_that);case DetailsStateFailed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  inProgress,TResult Function( Company company)?  success,TResult Function()?  notFound,TResult Function()?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DetailsStateInitial() when initial != null:
return initial();case DetailsStateInProgress() when inProgress != null:
return inProgress();case DetailsStateSuccess() when success != null:
return success(_that.company);case DetailsStateNotFound() when notFound != null:
return notFound();case DetailsStateFailed() when failed != null:
return failed();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  inProgress,required TResult Function( Company company)  success,required TResult Function()  notFound,required TResult Function()  failed,}) {final _that = this;
switch (_that) {
case DetailsStateInitial():
return initial();case DetailsStateInProgress():
return inProgress();case DetailsStateSuccess():
return success(_that.company);case DetailsStateNotFound():
return notFound();case DetailsStateFailed():
return failed();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  inProgress,TResult? Function( Company company)?  success,TResult? Function()?  notFound,TResult? Function()?  failed,}) {final _that = this;
switch (_that) {
case DetailsStateInitial() when initial != null:
return initial();case DetailsStateInProgress() when inProgress != null:
return inProgress();case DetailsStateSuccess() when success != null:
return success(_that.company);case DetailsStateNotFound() when notFound != null:
return notFound();case DetailsStateFailed() when failed != null:
return failed();case _:
  return null;

}
}

}

/// @nodoc


class DetailsStateInitial implements DetailsState {
  const DetailsStateInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DetailsStateInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DetailsState.initial()';
}


}




/// @nodoc


class DetailsStateInProgress implements DetailsState {
  const DetailsStateInProgress();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DetailsStateInProgress);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DetailsState.inProgress()';
}


}




/// @nodoc


class DetailsStateSuccess implements DetailsState {
   DetailsStateSuccess({required this.company});
  

 final  Company company;

/// Create a copy of DetailsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DetailsStateSuccessCopyWith<DetailsStateSuccess> get copyWith => _$DetailsStateSuccessCopyWithImpl<DetailsStateSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DetailsStateSuccess&&(identical(other.company, company) || other.company == company));
}


@override
int get hashCode => Object.hash(runtimeType,company);

@override
String toString() {
  return 'DetailsState.success(company: $company)';
}


}

/// @nodoc
abstract mixin class $DetailsStateSuccessCopyWith<$Res> implements $DetailsStateCopyWith<$Res> {
  factory $DetailsStateSuccessCopyWith(DetailsStateSuccess value, $Res Function(DetailsStateSuccess) _then) = _$DetailsStateSuccessCopyWithImpl;
@useResult
$Res call({
 Company company
});




}
/// @nodoc
class _$DetailsStateSuccessCopyWithImpl<$Res>
    implements $DetailsStateSuccessCopyWith<$Res> {
  _$DetailsStateSuccessCopyWithImpl(this._self, this._then);

  final DetailsStateSuccess _self;
  final $Res Function(DetailsStateSuccess) _then;

/// Create a copy of DetailsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? company = null,}) {
  return _then(DetailsStateSuccess(
company: null == company ? _self.company : company // ignore: cast_nullable_to_non_nullable
as Company,
  ));
}


}

/// @nodoc


class DetailsStateNotFound implements DetailsState {
  const DetailsStateNotFound();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DetailsStateNotFound);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DetailsState.notFound()';
}


}




/// @nodoc


class DetailsStateFailed implements DetailsState {
  const DetailsStateFailed();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DetailsStateFailed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DetailsState.failed()';
}


}




// dart format on
