// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SearchState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SearchState()';
}


}

/// @nodoc
class $SearchStateCopyWith<$Res>  {
$SearchStateCopyWith(SearchState _, $Res Function(SearchState) __);
}


/// Adds pattern-matching-related methods to [SearchState].
extension SearchStatePatterns on SearchState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SearchStateInitial value)?  initial,TResult Function( SearchStateInProgress value)?  inProgress,TResult Function( SearchStateSuccess value)?  success,TResult Function( SearchStateNotFound value)?  notFound,TResult Function( SearchStateFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SearchStateInitial() when initial != null:
return initial(_that);case SearchStateInProgress() when inProgress != null:
return inProgress(_that);case SearchStateSuccess() when success != null:
return success(_that);case SearchStateNotFound() when notFound != null:
return notFound(_that);case SearchStateFailed() when failed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SearchStateInitial value)  initial,required TResult Function( SearchStateInProgress value)  inProgress,required TResult Function( SearchStateSuccess value)  success,required TResult Function( SearchStateNotFound value)  notFound,required TResult Function( SearchStateFailed value)  failed,}){
final _that = this;
switch (_that) {
case SearchStateInitial():
return initial(_that);case SearchStateInProgress():
return inProgress(_that);case SearchStateSuccess():
return success(_that);case SearchStateNotFound():
return notFound(_that);case SearchStateFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SearchStateInitial value)?  initial,TResult? Function( SearchStateInProgress value)?  inProgress,TResult? Function( SearchStateSuccess value)?  success,TResult? Function( SearchStateNotFound value)?  notFound,TResult? Function( SearchStateFailed value)?  failed,}){
final _that = this;
switch (_that) {
case SearchStateInitial() when initial != null:
return initial(_that);case SearchStateInProgress() when inProgress != null:
return inProgress(_that);case SearchStateSuccess() when success != null:
return success(_that);case SearchStateNotFound() when notFound != null:
return notFound(_that);case SearchStateFailed() when failed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  inProgress,TResult Function( List<Company> companies,  Company? selectedCompany)?  success,TResult Function()?  notFound,TResult Function()?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SearchStateInitial() when initial != null:
return initial();case SearchStateInProgress() when inProgress != null:
return inProgress();case SearchStateSuccess() when success != null:
return success(_that.companies,_that.selectedCompany);case SearchStateNotFound() when notFound != null:
return notFound();case SearchStateFailed() when failed != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  inProgress,required TResult Function( List<Company> companies,  Company? selectedCompany)  success,required TResult Function()  notFound,required TResult Function()  failed,}) {final _that = this;
switch (_that) {
case SearchStateInitial():
return initial();case SearchStateInProgress():
return inProgress();case SearchStateSuccess():
return success(_that.companies,_that.selectedCompany);case SearchStateNotFound():
return notFound();case SearchStateFailed():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  inProgress,TResult? Function( List<Company> companies,  Company? selectedCompany)?  success,TResult? Function()?  notFound,TResult? Function()?  failed,}) {final _that = this;
switch (_that) {
case SearchStateInitial() when initial != null:
return initial();case SearchStateInProgress() when inProgress != null:
return inProgress();case SearchStateSuccess() when success != null:
return success(_that.companies,_that.selectedCompany);case SearchStateNotFound() when notFound != null:
return notFound();case SearchStateFailed() when failed != null:
return failed();case _:
  return null;

}
}

}

/// @nodoc


class SearchStateInitial implements SearchState {
  const SearchStateInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchStateInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SearchState.initial()';
}


}




/// @nodoc


class SearchStateInProgress implements SearchState {
  const SearchStateInProgress();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchStateInProgress);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SearchState.inProgress()';
}


}




/// @nodoc


class SearchStateSuccess implements SearchState {
  const SearchStateSuccess({final  List<Company> companies = const <Company>[], this.selectedCompany}): _companies = companies;
  

 final  List<Company> _companies;
@JsonKey() List<Company> get companies {
  if (_companies is EqualUnmodifiableListView) return _companies;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_companies);
}

 final  Company? selectedCompany;

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchStateSuccessCopyWith<SearchStateSuccess> get copyWith => _$SearchStateSuccessCopyWithImpl<SearchStateSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchStateSuccess&&const DeepCollectionEquality().equals(other._companies, _companies)&&(identical(other.selectedCompany, selectedCompany) || other.selectedCompany == selectedCompany));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_companies),selectedCompany);

@override
String toString() {
  return 'SearchState.success(companies: $companies, selectedCompany: $selectedCompany)';
}


}

/// @nodoc
abstract mixin class $SearchStateSuccessCopyWith<$Res> implements $SearchStateCopyWith<$Res> {
  factory $SearchStateSuccessCopyWith(SearchStateSuccess value, $Res Function(SearchStateSuccess) _then) = _$SearchStateSuccessCopyWithImpl;
@useResult
$Res call({
 List<Company> companies, Company? selectedCompany
});




}
/// @nodoc
class _$SearchStateSuccessCopyWithImpl<$Res>
    implements $SearchStateSuccessCopyWith<$Res> {
  _$SearchStateSuccessCopyWithImpl(this._self, this._then);

  final SearchStateSuccess _self;
  final $Res Function(SearchStateSuccess) _then;

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? companies = null,Object? selectedCompany = freezed,}) {
  return _then(SearchStateSuccess(
companies: null == companies ? _self._companies : companies // ignore: cast_nullable_to_non_nullable
as List<Company>,selectedCompany: freezed == selectedCompany ? _self.selectedCompany : selectedCompany // ignore: cast_nullable_to_non_nullable
as Company?,
  ));
}


}

/// @nodoc


class SearchStateNotFound implements SearchState {
  const SearchStateNotFound();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchStateNotFound);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SearchState.notFound()';
}


}




/// @nodoc


class SearchStateFailed implements SearchState {
  const SearchStateFailed();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchStateFailed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SearchState.failed()';
}


}




// dart format on
