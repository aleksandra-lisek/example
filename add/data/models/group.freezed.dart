// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'group.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GroupModel {

 String get id; String get title; String get description; String get userId;@TimestampConverter()@JsonKey(name: 'updatedAt') DateTime get updatedAt;@TimestampConverter()@JsonKey(name: 'createdAt') DateTime? get createdAt;@BoolToIntConverter() bool get isSynced;@BoolToIntConverter() bool get isDeleted; bool get hasAffirmations;
/// Create a copy of GroupModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupModelCopyWith<GroupModel> get copyWith => _$GroupModelCopyWithImpl<GroupModel>(this as GroupModel, _$identity);

  /// Serializes this GroupModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.isSynced, isSynced) || other.isSynced == isSynced)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.hasAffirmations, hasAffirmations) || other.hasAffirmations == hasAffirmations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,description,userId,updatedAt,createdAt,isSynced,isDeleted,hasAffirmations);

@override
String toString() {
  return 'GroupModel(id: $id, title: $title, description: $description, userId: $userId, updatedAt: $updatedAt, createdAt: $createdAt, isSynced: $isSynced, isDeleted: $isDeleted, hasAffirmations: $hasAffirmations)';
}


}

/// @nodoc
abstract mixin class $GroupModelCopyWith<$Res>  {
  factory $GroupModelCopyWith(GroupModel value, $Res Function(GroupModel) _then) = _$GroupModelCopyWithImpl;
@useResult
$Res call({
 String id, String title, String description, String userId,@TimestampConverter()@JsonKey(name: 'updatedAt') DateTime updatedAt,@TimestampConverter()@JsonKey(name: 'createdAt') DateTime? createdAt,@BoolToIntConverter() bool isSynced,@BoolToIntConverter() bool isDeleted, bool hasAffirmations
});




}
/// @nodoc
class _$GroupModelCopyWithImpl<$Res>
    implements $GroupModelCopyWith<$Res> {
  _$GroupModelCopyWithImpl(this._self, this._then);

  final GroupModel _self;
  final $Res Function(GroupModel) _then;

/// Create a copy of GroupModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? description = null,Object? userId = null,Object? updatedAt = null,Object? createdAt = freezed,Object? isSynced = null,Object? isDeleted = null,Object? hasAffirmations = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,isSynced: null == isSynced ? _self.isSynced : isSynced // ignore: cast_nullable_to_non_nullable
as bool,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,hasAffirmations: null == hasAffirmations ? _self.hasAffirmations : hasAffirmations // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [GroupModel].
extension GroupModelPatterns on GroupModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GroupModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GroupModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GroupModel value)  $default,){
final _that = this;
switch (_that) {
case _GroupModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GroupModel value)?  $default,){
final _that = this;
switch (_that) {
case _GroupModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String description,  String userId, @TimestampConverter()@JsonKey(name: 'updatedAt')  DateTime updatedAt, @TimestampConverter()@JsonKey(name: 'createdAt')  DateTime? createdAt, @BoolToIntConverter()  bool isSynced, @BoolToIntConverter()  bool isDeleted,  bool hasAffirmations)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GroupModel() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.userId,_that.updatedAt,_that.createdAt,_that.isSynced,_that.isDeleted,_that.hasAffirmations);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String description,  String userId, @TimestampConverter()@JsonKey(name: 'updatedAt')  DateTime updatedAt, @TimestampConverter()@JsonKey(name: 'createdAt')  DateTime? createdAt, @BoolToIntConverter()  bool isSynced, @BoolToIntConverter()  bool isDeleted,  bool hasAffirmations)  $default,) {final _that = this;
switch (_that) {
case _GroupModel():
return $default(_that.id,_that.title,_that.description,_that.userId,_that.updatedAt,_that.createdAt,_that.isSynced,_that.isDeleted,_that.hasAffirmations);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String description,  String userId, @TimestampConverter()@JsonKey(name: 'updatedAt')  DateTime updatedAt, @TimestampConverter()@JsonKey(name: 'createdAt')  DateTime? createdAt, @BoolToIntConverter()  bool isSynced, @BoolToIntConverter()  bool isDeleted,  bool hasAffirmations)?  $default,) {final _that = this;
switch (_that) {
case _GroupModel() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.userId,_that.updatedAt,_that.createdAt,_that.isSynced,_that.isDeleted,_that.hasAffirmations);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GroupModel extends GroupModel {
  const _GroupModel({required this.id, required this.title, this.description = '', required this.userId, @TimestampConverter()@JsonKey(name: 'updatedAt') required this.updatedAt, @TimestampConverter()@JsonKey(name: 'createdAt') this.createdAt, @BoolToIntConverter() this.isSynced = false, @BoolToIntConverter() this.isDeleted = false, this.hasAffirmations = false}): super._();
  factory _GroupModel.fromJson(Map<String, dynamic> json) => _$GroupModelFromJson(json);

@override final  String id;
@override final  String title;
@override@JsonKey() final  String description;
@override final  String userId;
@override@TimestampConverter()@JsonKey(name: 'updatedAt') final  DateTime updatedAt;
@override@TimestampConverter()@JsonKey(name: 'createdAt') final  DateTime? createdAt;
@override@JsonKey()@BoolToIntConverter() final  bool isSynced;
@override@JsonKey()@BoolToIntConverter() final  bool isDeleted;
@override@JsonKey() final  bool hasAffirmations;

/// Create a copy of GroupModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GroupModelCopyWith<_GroupModel> get copyWith => __$GroupModelCopyWithImpl<_GroupModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GroupModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GroupModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.isSynced, isSynced) || other.isSynced == isSynced)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.hasAffirmations, hasAffirmations) || other.hasAffirmations == hasAffirmations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,description,userId,updatedAt,createdAt,isSynced,isDeleted,hasAffirmations);

@override
String toString() {
  return 'GroupModel(id: $id, title: $title, description: $description, userId: $userId, updatedAt: $updatedAt, createdAt: $createdAt, isSynced: $isSynced, isDeleted: $isDeleted, hasAffirmations: $hasAffirmations)';
}


}

/// @nodoc
abstract mixin class _$GroupModelCopyWith<$Res> implements $GroupModelCopyWith<$Res> {
  factory _$GroupModelCopyWith(_GroupModel value, $Res Function(_GroupModel) _then) = __$GroupModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String description, String userId,@TimestampConverter()@JsonKey(name: 'updatedAt') DateTime updatedAt,@TimestampConverter()@JsonKey(name: 'createdAt') DateTime? createdAt,@BoolToIntConverter() bool isSynced,@BoolToIntConverter() bool isDeleted, bool hasAffirmations
});




}
/// @nodoc
class __$GroupModelCopyWithImpl<$Res>
    implements _$GroupModelCopyWith<$Res> {
  __$GroupModelCopyWithImpl(this._self, this._then);

  final _GroupModel _self;
  final $Res Function(_GroupModel) _then;

/// Create a copy of GroupModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? description = null,Object? userId = null,Object? updatedAt = null,Object? createdAt = freezed,Object? isSynced = null,Object? isDeleted = null,Object? hasAffirmations = null,}) {
  return _then(_GroupModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,isSynced: null == isSynced ? _self.isSynced : isSynced // ignore: cast_nullable_to_non_nullable
as bool,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,hasAffirmations: null == hasAffirmations ? _self.hasAffirmations : hasAffirmations // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
