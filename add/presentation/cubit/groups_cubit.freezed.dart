// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'groups_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GroupsState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GroupsState()';
}


}

/// @nodoc
class $GroupsStateCopyWith<$Res>  {
$GroupsStateCopyWith(GroupsState _, $Res Function(GroupsState) __);
}


/// Adds pattern-matching-related methods to [GroupsState].
extension GroupsStatePatterns on GroupsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( GroupsInitial value)?  initial,TResult Function( GroupsLoading value)?  loading,TResult Function( GroupsLoaded value)?  loaded,TResult Function( GroupsError value)?  error,TResult Function( GroupsSuccess value)?  success,TResult Function( GroupSelected value)?  selected,TResult Function( GroupsEmpty value)?  empty,required TResult orElse(),}){
final _that = this;
switch (_that) {
case GroupsInitial() when initial != null:
return initial(_that);case GroupsLoading() when loading != null:
return loading(_that);case GroupsLoaded() when loaded != null:
return loaded(_that);case GroupsError() when error != null:
return error(_that);case GroupsSuccess() when success != null:
return success(_that);case GroupSelected() when selected != null:
return selected(_that);case GroupsEmpty() when empty != null:
return empty(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( GroupsInitial value)  initial,required TResult Function( GroupsLoading value)  loading,required TResult Function( GroupsLoaded value)  loaded,required TResult Function( GroupsError value)  error,required TResult Function( GroupsSuccess value)  success,required TResult Function( GroupSelected value)  selected,required TResult Function( GroupsEmpty value)  empty,}){
final _that = this;
switch (_that) {
case GroupsInitial():
return initial(_that);case GroupsLoading():
return loading(_that);case GroupsLoaded():
return loaded(_that);case GroupsError():
return error(_that);case GroupsSuccess():
return success(_that);case GroupSelected():
return selected(_that);case GroupsEmpty():
return empty(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( GroupsInitial value)?  initial,TResult? Function( GroupsLoading value)?  loading,TResult? Function( GroupsLoaded value)?  loaded,TResult? Function( GroupsError value)?  error,TResult? Function( GroupsSuccess value)?  success,TResult? Function( GroupSelected value)?  selected,TResult? Function( GroupsEmpty value)?  empty,}){
final _that = this;
switch (_that) {
case GroupsInitial() when initial != null:
return initial(_that);case GroupsLoading() when loading != null:
return loading(_that);case GroupsLoaded() when loaded != null:
return loaded(_that);case GroupsError() when error != null:
return error(_that);case GroupsSuccess() when success != null:
return success(_that);case GroupSelected() when selected != null:
return selected(_that);case GroupsEmpty() when empty != null:
return empty(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<GroupEntity> groups)?  loaded,TResult Function( String message)?  error,TResult Function( String message)?  success,TResult Function( GroupEntity group)?  selected,TResult Function()?  empty,required TResult orElse(),}) {final _that = this;
switch (_that) {
case GroupsInitial() when initial != null:
return initial();case GroupsLoading() when loading != null:
return loading();case GroupsLoaded() when loaded != null:
return loaded(_that.groups);case GroupsError() when error != null:
return error(_that.message);case GroupsSuccess() when success != null:
return success(_that.message);case GroupSelected() when selected != null:
return selected(_that.group);case GroupsEmpty() when empty != null:
return empty();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<GroupEntity> groups)  loaded,required TResult Function( String message)  error,required TResult Function( String message)  success,required TResult Function( GroupEntity group)  selected,required TResult Function()  empty,}) {final _that = this;
switch (_that) {
case GroupsInitial():
return initial();case GroupsLoading():
return loading();case GroupsLoaded():
return loaded(_that.groups);case GroupsError():
return error(_that.message);case GroupsSuccess():
return success(_that.message);case GroupSelected():
return selected(_that.group);case GroupsEmpty():
return empty();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<GroupEntity> groups)?  loaded,TResult? Function( String message)?  error,TResult? Function( String message)?  success,TResult? Function( GroupEntity group)?  selected,TResult? Function()?  empty,}) {final _that = this;
switch (_that) {
case GroupsInitial() when initial != null:
return initial();case GroupsLoading() when loading != null:
return loading();case GroupsLoaded() when loaded != null:
return loaded(_that.groups);case GroupsError() when error != null:
return error(_that.message);case GroupsSuccess() when success != null:
return success(_that.message);case GroupSelected() when selected != null:
return selected(_that.group);case GroupsEmpty() when empty != null:
return empty();case _:
  return null;

}
}

}

/// @nodoc


class GroupsInitial implements GroupsState {
  const GroupsInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupsInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GroupsState.initial()';
}


}




/// @nodoc


class GroupsLoading implements GroupsState {
  const GroupsLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GroupsState.loading()';
}


}




/// @nodoc


class GroupsLoaded implements GroupsState {
  const GroupsLoaded(final  List<GroupEntity> groups): _groups = groups;
  

 final  List<GroupEntity> _groups;
 List<GroupEntity> get groups {
  if (_groups is EqualUnmodifiableListView) return _groups;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_groups);
}


/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupsLoadedCopyWith<GroupsLoaded> get copyWith => _$GroupsLoadedCopyWithImpl<GroupsLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupsLoaded&&const DeepCollectionEquality().equals(other._groups, _groups));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_groups));

@override
String toString() {
  return 'GroupsState.loaded(groups: $groups)';
}


}

/// @nodoc
abstract mixin class $GroupsLoadedCopyWith<$Res> implements $GroupsStateCopyWith<$Res> {
  factory $GroupsLoadedCopyWith(GroupsLoaded value, $Res Function(GroupsLoaded) _then) = _$GroupsLoadedCopyWithImpl;
@useResult
$Res call({
 List<GroupEntity> groups
});




}
/// @nodoc
class _$GroupsLoadedCopyWithImpl<$Res>
    implements $GroupsLoadedCopyWith<$Res> {
  _$GroupsLoadedCopyWithImpl(this._self, this._then);

  final GroupsLoaded _self;
  final $Res Function(GroupsLoaded) _then;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? groups = null,}) {
  return _then(GroupsLoaded(
null == groups ? _self._groups : groups // ignore: cast_nullable_to_non_nullable
as List<GroupEntity>,
  ));
}


}

/// @nodoc


class GroupsError implements GroupsState {
  const GroupsError(this.message);
  

 final  String message;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupsErrorCopyWith<GroupsError> get copyWith => _$GroupsErrorCopyWithImpl<GroupsError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupsError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'GroupsState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $GroupsErrorCopyWith<$Res> implements $GroupsStateCopyWith<$Res> {
  factory $GroupsErrorCopyWith(GroupsError value, $Res Function(GroupsError) _then) = _$GroupsErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$GroupsErrorCopyWithImpl<$Res>
    implements $GroupsErrorCopyWith<$Res> {
  _$GroupsErrorCopyWithImpl(this._self, this._then);

  final GroupsError _self;
  final $Res Function(GroupsError) _then;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(GroupsError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class GroupsSuccess implements GroupsState {
  const GroupsSuccess(this.message);
  

 final  String message;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupsSuccessCopyWith<GroupsSuccess> get copyWith => _$GroupsSuccessCopyWithImpl<GroupsSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupsSuccess&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'GroupsState.success(message: $message)';
}


}

/// @nodoc
abstract mixin class $GroupsSuccessCopyWith<$Res> implements $GroupsStateCopyWith<$Res> {
  factory $GroupsSuccessCopyWith(GroupsSuccess value, $Res Function(GroupsSuccess) _then) = _$GroupsSuccessCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$GroupsSuccessCopyWithImpl<$Res>
    implements $GroupsSuccessCopyWith<$Res> {
  _$GroupsSuccessCopyWithImpl(this._self, this._then);

  final GroupsSuccess _self;
  final $Res Function(GroupsSuccess) _then;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(GroupsSuccess(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class GroupSelected implements GroupsState {
  const GroupSelected(this.group);
  

 final  GroupEntity group;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupSelectedCopyWith<GroupSelected> get copyWith => _$GroupSelectedCopyWithImpl<GroupSelected>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupSelected&&(identical(other.group, group) || other.group == group));
}


@override
int get hashCode => Object.hash(runtimeType,group);

@override
String toString() {
  return 'GroupsState.selected(group: $group)';
}


}

/// @nodoc
abstract mixin class $GroupSelectedCopyWith<$Res> implements $GroupsStateCopyWith<$Res> {
  factory $GroupSelectedCopyWith(GroupSelected value, $Res Function(GroupSelected) _then) = _$GroupSelectedCopyWithImpl;
@useResult
$Res call({
 GroupEntity group
});




}
/// @nodoc
class _$GroupSelectedCopyWithImpl<$Res>
    implements $GroupSelectedCopyWith<$Res> {
  _$GroupSelectedCopyWithImpl(this._self, this._then);

  final GroupSelected _self;
  final $Res Function(GroupSelected) _then;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? group = null,}) {
  return _then(GroupSelected(
null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as GroupEntity,
  ));
}


}

/// @nodoc


class GroupsEmpty implements GroupsState {
  const GroupsEmpty();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupsEmpty);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GroupsState.empty()';
}


}




// dart format on
