// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'assign_user_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AssignUserResponse {

 bool get success; String get type; String get message; AssignUserData? get data;
/// Create a copy of AssignUserResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AssignUserResponseCopyWith<AssignUserResponse> get copyWith => _$AssignUserResponseCopyWithImpl<AssignUserResponse>(this as AssignUserResponse, _$identity);

  /// Serializes this AssignUserResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AssignUserResponse&&(identical(other.success, success) || other.success == success)&&(identical(other.type, type) || other.type == type)&&(identical(other.message, message) || other.message == message)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,success,type,message,data);

@override
String toString() {
  return 'AssignUserResponse(success: $success, type: $type, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class $AssignUserResponseCopyWith<$Res>  {
  factory $AssignUserResponseCopyWith(AssignUserResponse value, $Res Function(AssignUserResponse) _then) = _$AssignUserResponseCopyWithImpl;
@useResult
$Res call({
 bool success, String type, String message, AssignUserData? data
});


$AssignUserDataCopyWith<$Res>? get data;

}
/// @nodoc
class _$AssignUserResponseCopyWithImpl<$Res>
    implements $AssignUserResponseCopyWith<$Res> {
  _$AssignUserResponseCopyWithImpl(this._self, this._then);

  final AssignUserResponse _self;
  final $Res Function(AssignUserResponse) _then;

/// Create a copy of AssignUserResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = null,Object? type = null,Object? message = null,Object? data = freezed,}) {
  return _then(_self.copyWith(
success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as AssignUserData?,
  ));
}
/// Create a copy of AssignUserResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AssignUserDataCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $AssignUserDataCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [AssignUserResponse].
extension AssignUserResponsePatterns on AssignUserResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AssignUserResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AssignUserResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AssignUserResponse value)  $default,){
final _that = this;
switch (_that) {
case _AssignUserResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AssignUserResponse value)?  $default,){
final _that = this;
switch (_that) {
case _AssignUserResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool success,  String type,  String message,  AssignUserData? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AssignUserResponse() when $default != null:
return $default(_that.success,_that.type,_that.message,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool success,  String type,  String message,  AssignUserData? data)  $default,) {final _that = this;
switch (_that) {
case _AssignUserResponse():
return $default(_that.success,_that.type,_that.message,_that.data);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool success,  String type,  String message,  AssignUserData? data)?  $default,) {final _that = this;
switch (_that) {
case _AssignUserResponse() when $default != null:
return $default(_that.success,_that.type,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AssignUserResponse implements AssignUserResponse {
  const _AssignUserResponse({this.success = false, this.type = "", this.message = "", this.data});
  factory _AssignUserResponse.fromJson(Map<String, dynamic> json) => _$AssignUserResponseFromJson(json);

@override@JsonKey() final  bool success;
@override@JsonKey() final  String type;
@override@JsonKey() final  String message;
@override final  AssignUserData? data;

/// Create a copy of AssignUserResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AssignUserResponseCopyWith<_AssignUserResponse> get copyWith => __$AssignUserResponseCopyWithImpl<_AssignUserResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AssignUserResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AssignUserResponse&&(identical(other.success, success) || other.success == success)&&(identical(other.type, type) || other.type == type)&&(identical(other.message, message) || other.message == message)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,success,type,message,data);

@override
String toString() {
  return 'AssignUserResponse(success: $success, type: $type, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$AssignUserResponseCopyWith<$Res> implements $AssignUserResponseCopyWith<$Res> {
  factory _$AssignUserResponseCopyWith(_AssignUserResponse value, $Res Function(_AssignUserResponse) _then) = __$AssignUserResponseCopyWithImpl;
@override @useResult
$Res call({
 bool success, String type, String message, AssignUserData? data
});


@override $AssignUserDataCopyWith<$Res>? get data;

}
/// @nodoc
class __$AssignUserResponseCopyWithImpl<$Res>
    implements _$AssignUserResponseCopyWith<$Res> {
  __$AssignUserResponseCopyWithImpl(this._self, this._then);

  final _AssignUserResponse _self;
  final $Res Function(_AssignUserResponse) _then;

/// Create a copy of AssignUserResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = null,Object? type = null,Object? message = null,Object? data = freezed,}) {
  return _then(_AssignUserResponse(
success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as AssignUserData?,
  ));
}

/// Create a copy of AssignUserResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AssignUserDataCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $AssignUserDataCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$AssignUserData {

/// ORDER id, even if a pet id was sent
 int get booking_id; int get assigned_count; int get pet_count; String get pet_names; List<AssignedPet> get pets;
/// Create a copy of AssignUserData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AssignUserDataCopyWith<AssignUserData> get copyWith => _$AssignUserDataCopyWithImpl<AssignUserData>(this as AssignUserData, _$identity);

  /// Serializes this AssignUserData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AssignUserData&&(identical(other.booking_id, booking_id) || other.booking_id == booking_id)&&(identical(other.assigned_count, assigned_count) || other.assigned_count == assigned_count)&&(identical(other.pet_count, pet_count) || other.pet_count == pet_count)&&(identical(other.pet_names, pet_names) || other.pet_names == pet_names)&&const DeepCollectionEquality().equals(other.pets, pets));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,booking_id,assigned_count,pet_count,pet_names,const DeepCollectionEquality().hash(pets));

@override
String toString() {
  return 'AssignUserData(booking_id: $booking_id, assigned_count: $assigned_count, pet_count: $pet_count, pet_names: $pet_names, pets: $pets)';
}


}

/// @nodoc
abstract mixin class $AssignUserDataCopyWith<$Res>  {
  factory $AssignUserDataCopyWith(AssignUserData value, $Res Function(AssignUserData) _then) = _$AssignUserDataCopyWithImpl;
@useResult
$Res call({
 int booking_id, int assigned_count, int pet_count, String pet_names, List<AssignedPet> pets
});




}
/// @nodoc
class _$AssignUserDataCopyWithImpl<$Res>
    implements $AssignUserDataCopyWith<$Res> {
  _$AssignUserDataCopyWithImpl(this._self, this._then);

  final AssignUserData _self;
  final $Res Function(AssignUserData) _then;

/// Create a copy of AssignUserData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? booking_id = null,Object? assigned_count = null,Object? pet_count = null,Object? pet_names = null,Object? pets = null,}) {
  return _then(_self.copyWith(
booking_id: null == booking_id ? _self.booking_id : booking_id // ignore: cast_nullable_to_non_nullable
as int,assigned_count: null == assigned_count ? _self.assigned_count : assigned_count // ignore: cast_nullable_to_non_nullable
as int,pet_count: null == pet_count ? _self.pet_count : pet_count // ignore: cast_nullable_to_non_nullable
as int,pet_names: null == pet_names ? _self.pet_names : pet_names // ignore: cast_nullable_to_non_nullable
as String,pets: null == pets ? _self.pets : pets // ignore: cast_nullable_to_non_nullable
as List<AssignedPet>,
  ));
}

}


/// Adds pattern-matching-related methods to [AssignUserData].
extension AssignUserDataPatterns on AssignUserData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AssignUserData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AssignUserData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AssignUserData value)  $default,){
final _that = this;
switch (_that) {
case _AssignUserData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AssignUserData value)?  $default,){
final _that = this;
switch (_that) {
case _AssignUserData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int booking_id,  int assigned_count,  int pet_count,  String pet_names,  List<AssignedPet> pets)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AssignUserData() when $default != null:
return $default(_that.booking_id,_that.assigned_count,_that.pet_count,_that.pet_names,_that.pets);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int booking_id,  int assigned_count,  int pet_count,  String pet_names,  List<AssignedPet> pets)  $default,) {final _that = this;
switch (_that) {
case _AssignUserData():
return $default(_that.booking_id,_that.assigned_count,_that.pet_count,_that.pet_names,_that.pets);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int booking_id,  int assigned_count,  int pet_count,  String pet_names,  List<AssignedPet> pets)?  $default,) {final _that = this;
switch (_that) {
case _AssignUserData() when $default != null:
return $default(_that.booking_id,_that.assigned_count,_that.pet_count,_that.pet_names,_that.pets);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AssignUserData implements AssignUserData {
  const _AssignUserData({this.booking_id = 0, this.assigned_count = 0, this.pet_count = 0, this.pet_names = "", final  List<AssignedPet> pets = const <AssignedPet>[]}): _pets = pets;
  factory _AssignUserData.fromJson(Map<String, dynamic> json) => _$AssignUserDataFromJson(json);

/// ORDER id, even if a pet id was sent
@override@JsonKey() final  int booking_id;
@override@JsonKey() final  int assigned_count;
@override@JsonKey() final  int pet_count;
@override@JsonKey() final  String pet_names;
 final  List<AssignedPet> _pets;
@override@JsonKey() List<AssignedPet> get pets {
  if (_pets is EqualUnmodifiableListView) return _pets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pets);
}


/// Create a copy of AssignUserData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AssignUserDataCopyWith<_AssignUserData> get copyWith => __$AssignUserDataCopyWithImpl<_AssignUserData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AssignUserDataToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AssignUserData&&(identical(other.booking_id, booking_id) || other.booking_id == booking_id)&&(identical(other.assigned_count, assigned_count) || other.assigned_count == assigned_count)&&(identical(other.pet_count, pet_count) || other.pet_count == pet_count)&&(identical(other.pet_names, pet_names) || other.pet_names == pet_names)&&const DeepCollectionEquality().equals(other._pets, _pets));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,booking_id,assigned_count,pet_count,pet_names,const DeepCollectionEquality().hash(_pets));

@override
String toString() {
  return 'AssignUserData(booking_id: $booking_id, assigned_count: $assigned_count, pet_count: $pet_count, pet_names: $pet_names, pets: $pets)';
}


}

/// @nodoc
abstract mixin class _$AssignUserDataCopyWith<$Res> implements $AssignUserDataCopyWith<$Res> {
  factory _$AssignUserDataCopyWith(_AssignUserData value, $Res Function(_AssignUserData) _then) = __$AssignUserDataCopyWithImpl;
@override @useResult
$Res call({
 int booking_id, int assigned_count, int pet_count, String pet_names, List<AssignedPet> pets
});




}
/// @nodoc
class __$AssignUserDataCopyWithImpl<$Res>
    implements _$AssignUserDataCopyWith<$Res> {
  __$AssignUserDataCopyWithImpl(this._self, this._then);

  final _AssignUserData _self;
  final $Res Function(_AssignUserData) _then;

/// Create a copy of AssignUserData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? booking_id = null,Object? assigned_count = null,Object? pet_count = null,Object? pet_names = null,Object? pets = null,}) {
  return _then(_AssignUserData(
booking_id: null == booking_id ? _self.booking_id : booking_id // ignore: cast_nullable_to_non_nullable
as int,assigned_count: null == assigned_count ? _self.assigned_count : assigned_count // ignore: cast_nullable_to_non_nullable
as int,pet_count: null == pet_count ? _self.pet_count : pet_count // ignore: cast_nullable_to_non_nullable
as int,pet_names: null == pet_names ? _self.pet_names : pet_names // ignore: cast_nullable_to_non_nullable
as String,pets: null == pets ? _self._pets : pets // ignore: cast_nullable_to_non_nullable
as List<AssignedPet>,
  ));
}


}


/// @nodoc
mixin _$AssignedPet {

 int get booking_id; String get pet_name; String get slot_time; String get status;
/// Create a copy of AssignedPet
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AssignedPetCopyWith<AssignedPet> get copyWith => _$AssignedPetCopyWithImpl<AssignedPet>(this as AssignedPet, _$identity);

  /// Serializes this AssignedPet to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AssignedPet&&(identical(other.booking_id, booking_id) || other.booking_id == booking_id)&&(identical(other.pet_name, pet_name) || other.pet_name == pet_name)&&(identical(other.slot_time, slot_time) || other.slot_time == slot_time)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,booking_id,pet_name,slot_time,status);

@override
String toString() {
  return 'AssignedPet(booking_id: $booking_id, pet_name: $pet_name, slot_time: $slot_time, status: $status)';
}


}

/// @nodoc
abstract mixin class $AssignedPetCopyWith<$Res>  {
  factory $AssignedPetCopyWith(AssignedPet value, $Res Function(AssignedPet) _then) = _$AssignedPetCopyWithImpl;
@useResult
$Res call({
 int booking_id, String pet_name, String slot_time, String status
});




}
/// @nodoc
class _$AssignedPetCopyWithImpl<$Res>
    implements $AssignedPetCopyWith<$Res> {
  _$AssignedPetCopyWithImpl(this._self, this._then);

  final AssignedPet _self;
  final $Res Function(AssignedPet) _then;

/// Create a copy of AssignedPet
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? booking_id = null,Object? pet_name = null,Object? slot_time = null,Object? status = null,}) {
  return _then(_self.copyWith(
booking_id: null == booking_id ? _self.booking_id : booking_id // ignore: cast_nullable_to_non_nullable
as int,pet_name: null == pet_name ? _self.pet_name : pet_name // ignore: cast_nullable_to_non_nullable
as String,slot_time: null == slot_time ? _self.slot_time : slot_time // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AssignedPet].
extension AssignedPetPatterns on AssignedPet {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AssignedPet value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AssignedPet() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AssignedPet value)  $default,){
final _that = this;
switch (_that) {
case _AssignedPet():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AssignedPet value)?  $default,){
final _that = this;
switch (_that) {
case _AssignedPet() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int booking_id,  String pet_name,  String slot_time,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AssignedPet() when $default != null:
return $default(_that.booking_id,_that.pet_name,_that.slot_time,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int booking_id,  String pet_name,  String slot_time,  String status)  $default,) {final _that = this;
switch (_that) {
case _AssignedPet():
return $default(_that.booking_id,_that.pet_name,_that.slot_time,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int booking_id,  String pet_name,  String slot_time,  String status)?  $default,) {final _that = this;
switch (_that) {
case _AssignedPet() when $default != null:
return $default(_that.booking_id,_that.pet_name,_that.slot_time,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AssignedPet implements AssignedPet {
  const _AssignedPet({this.booking_id = 0, this.pet_name = "", this.slot_time = "", this.status = ""});
  factory _AssignedPet.fromJson(Map<String, dynamic> json) => _$AssignedPetFromJson(json);

@override@JsonKey() final  int booking_id;
@override@JsonKey() final  String pet_name;
@override@JsonKey() final  String slot_time;
@override@JsonKey() final  String status;

/// Create a copy of AssignedPet
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AssignedPetCopyWith<_AssignedPet> get copyWith => __$AssignedPetCopyWithImpl<_AssignedPet>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AssignedPetToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AssignedPet&&(identical(other.booking_id, booking_id) || other.booking_id == booking_id)&&(identical(other.pet_name, pet_name) || other.pet_name == pet_name)&&(identical(other.slot_time, slot_time) || other.slot_time == slot_time)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,booking_id,pet_name,slot_time,status);

@override
String toString() {
  return 'AssignedPet(booking_id: $booking_id, pet_name: $pet_name, slot_time: $slot_time, status: $status)';
}


}

/// @nodoc
abstract mixin class _$AssignedPetCopyWith<$Res> implements $AssignedPetCopyWith<$Res> {
  factory _$AssignedPetCopyWith(_AssignedPet value, $Res Function(_AssignedPet) _then) = __$AssignedPetCopyWithImpl;
@override @useResult
$Res call({
 int booking_id, String pet_name, String slot_time, String status
});




}
/// @nodoc
class __$AssignedPetCopyWithImpl<$Res>
    implements _$AssignedPetCopyWith<$Res> {
  __$AssignedPetCopyWithImpl(this._self, this._then);

  final _AssignedPet _self;
  final $Res Function(_AssignedPet) _then;

/// Create a copy of AssignedPet
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? booking_id = null,Object? pet_name = null,Object? slot_time = null,Object? status = null,}) {
  return _then(_AssignedPet(
booking_id: null == booking_id ? _self.booking_id : booking_id // ignore: cast_nullable_to_non_nullable
as int,pet_name: null == pet_name ? _self.pet_name : pet_name // ignore: cast_nullable_to_non_nullable
as String,slot_time: null == slot_time ? _self.slot_time : slot_time // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
