// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'start_work_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StartWorkBody {

 String get user_id; String get booking_id; double get latitude; double get longitude;
/// Create a copy of StartWorkBody
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StartWorkBodyCopyWith<StartWorkBody> get copyWith => _$StartWorkBodyCopyWithImpl<StartWorkBody>(this as StartWorkBody, _$identity);

  /// Serializes this StartWorkBody to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StartWorkBody&&(identical(other.user_id, user_id) || other.user_id == user_id)&&(identical(other.booking_id, booking_id) || other.booking_id == booking_id)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,user_id,booking_id,latitude,longitude);

@override
String toString() {
  return 'StartWorkBody(user_id: $user_id, booking_id: $booking_id, latitude: $latitude, longitude: $longitude)';
}


}

/// @nodoc
abstract mixin class $StartWorkBodyCopyWith<$Res>  {
  factory $StartWorkBodyCopyWith(StartWorkBody value, $Res Function(StartWorkBody) _then) = _$StartWorkBodyCopyWithImpl;
@useResult
$Res call({
 String user_id, String booking_id, double latitude, double longitude
});




}
/// @nodoc
class _$StartWorkBodyCopyWithImpl<$Res>
    implements $StartWorkBodyCopyWith<$Res> {
  _$StartWorkBodyCopyWithImpl(this._self, this._then);

  final StartWorkBody _self;
  final $Res Function(StartWorkBody) _then;

/// Create a copy of StartWorkBody
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? user_id = null,Object? booking_id = null,Object? latitude = null,Object? longitude = null,}) {
  return _then(_self.copyWith(
user_id: null == user_id ? _self.user_id : user_id // ignore: cast_nullable_to_non_nullable
as String,booking_id: null == booking_id ? _self.booking_id : booking_id // ignore: cast_nullable_to_non_nullable
as String,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [StartWorkBody].
extension StartWorkBodyPatterns on StartWorkBody {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StartWorkBody value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StartWorkBody() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StartWorkBody value)  $default,){
final _that = this;
switch (_that) {
case _StartWorkBody():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StartWorkBody value)?  $default,){
final _that = this;
switch (_that) {
case _StartWorkBody() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String user_id,  String booking_id,  double latitude,  double longitude)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StartWorkBody() when $default != null:
return $default(_that.user_id,_that.booking_id,_that.latitude,_that.longitude);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String user_id,  String booking_id,  double latitude,  double longitude)  $default,) {final _that = this;
switch (_that) {
case _StartWorkBody():
return $default(_that.user_id,_that.booking_id,_that.latitude,_that.longitude);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String user_id,  String booking_id,  double latitude,  double longitude)?  $default,) {final _that = this;
switch (_that) {
case _StartWorkBody() when $default != null:
return $default(_that.user_id,_that.booking_id,_that.latitude,_that.longitude);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StartWorkBody implements StartWorkBody {
  const _StartWorkBody({required this.user_id, required this.booking_id, required this.latitude, required this.longitude});
  factory _StartWorkBody.fromJson(Map<String, dynamic> json) => _$StartWorkBodyFromJson(json);

@override final  String user_id;
@override final  String booking_id;
@override final  double latitude;
@override final  double longitude;

/// Create a copy of StartWorkBody
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StartWorkBodyCopyWith<_StartWorkBody> get copyWith => __$StartWorkBodyCopyWithImpl<_StartWorkBody>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StartWorkBodyToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StartWorkBody&&(identical(other.user_id, user_id) || other.user_id == user_id)&&(identical(other.booking_id, booking_id) || other.booking_id == booking_id)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,user_id,booking_id,latitude,longitude);

@override
String toString() {
  return 'StartWorkBody(user_id: $user_id, booking_id: $booking_id, latitude: $latitude, longitude: $longitude)';
}


}

/// @nodoc
abstract mixin class _$StartWorkBodyCopyWith<$Res> implements $StartWorkBodyCopyWith<$Res> {
  factory _$StartWorkBodyCopyWith(_StartWorkBody value, $Res Function(_StartWorkBody) _then) = __$StartWorkBodyCopyWithImpl;
@override @useResult
$Res call({
 String user_id, String booking_id, double latitude, double longitude
});




}
/// @nodoc
class __$StartWorkBodyCopyWithImpl<$Res>
    implements _$StartWorkBodyCopyWith<$Res> {
  __$StartWorkBodyCopyWithImpl(this._self, this._then);

  final _StartWorkBody _self;
  final $Res Function(_StartWorkBody) _then;

/// Create a copy of StartWorkBody
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? user_id = null,Object? booking_id = null,Object? latitude = null,Object? longitude = null,}) {
  return _then(_StartWorkBody(
user_id: null == user_id ? _self.user_id : user_id // ignore: cast_nullable_to_non_nullable
as String,booking_id: null == booking_id ? _self.booking_id : booking_id // ignore: cast_nullable_to_non_nullable
as String,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$StartWorkResponse {

 int get status_code; bool get status; String get message; String? get error; WorkProgress? get data;
/// Create a copy of StartWorkResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StartWorkResponseCopyWith<StartWorkResponse> get copyWith => _$StartWorkResponseCopyWithImpl<StartWorkResponse>(this as StartWorkResponse, _$identity);

  /// Serializes this StartWorkResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StartWorkResponse&&(identical(other.status_code, status_code) || other.status_code == status_code)&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message)&&(identical(other.error, error) || other.error == error)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status_code,status,message,error,data);

@override
String toString() {
  return 'StartWorkResponse(status_code: $status_code, status: $status, message: $message, error: $error, data: $data)';
}


}

/// @nodoc
abstract mixin class $StartWorkResponseCopyWith<$Res>  {
  factory $StartWorkResponseCopyWith(StartWorkResponse value, $Res Function(StartWorkResponse) _then) = _$StartWorkResponseCopyWithImpl;
@useResult
$Res call({
 int status_code, bool status, String message, String? error, WorkProgress? data
});


$WorkProgressCopyWith<$Res>? get data;

}
/// @nodoc
class _$StartWorkResponseCopyWithImpl<$Res>
    implements $StartWorkResponseCopyWith<$Res> {
  _$StartWorkResponseCopyWithImpl(this._self, this._then);

  final StartWorkResponse _self;
  final $Res Function(StartWorkResponse) _then;

/// Create a copy of StartWorkResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status_code = null,Object? status = null,Object? message = null,Object? error = freezed,Object? data = freezed,}) {
  return _then(_self.copyWith(
status_code: null == status_code ? _self.status_code : status_code // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as WorkProgress?,
  ));
}
/// Create a copy of StartWorkResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorkProgressCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $WorkProgressCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [StartWorkResponse].
extension StartWorkResponsePatterns on StartWorkResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StartWorkResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StartWorkResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StartWorkResponse value)  $default,){
final _that = this;
switch (_that) {
case _StartWorkResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StartWorkResponse value)?  $default,){
final _that = this;
switch (_that) {
case _StartWorkResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int status_code,  bool status,  String message,  String? error,  WorkProgress? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StartWorkResponse() when $default != null:
return $default(_that.status_code,_that.status,_that.message,_that.error,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int status_code,  bool status,  String message,  String? error,  WorkProgress? data)  $default,) {final _that = this;
switch (_that) {
case _StartWorkResponse():
return $default(_that.status_code,_that.status,_that.message,_that.error,_that.data);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int status_code,  bool status,  String message,  String? error,  WorkProgress? data)?  $default,) {final _that = this;
switch (_that) {
case _StartWorkResponse() when $default != null:
return $default(_that.status_code,_that.status,_that.message,_that.error,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StartWorkResponse implements StartWorkResponse {
  const _StartWorkResponse({this.status_code = 0, this.status = false, this.message = "", this.error, this.data});
  factory _StartWorkResponse.fromJson(Map<String, dynamic> json) => _$StartWorkResponseFromJson(json);

@override@JsonKey() final  int status_code;
@override@JsonKey() final  bool status;
@override@JsonKey() final  String message;
@override final  String? error;
@override final  WorkProgress? data;

/// Create a copy of StartWorkResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StartWorkResponseCopyWith<_StartWorkResponse> get copyWith => __$StartWorkResponseCopyWithImpl<_StartWorkResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StartWorkResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StartWorkResponse&&(identical(other.status_code, status_code) || other.status_code == status_code)&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message)&&(identical(other.error, error) || other.error == error)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status_code,status,message,error,data);

@override
String toString() {
  return 'StartWorkResponse(status_code: $status_code, status: $status, message: $message, error: $error, data: $data)';
}


}

/// @nodoc
abstract mixin class _$StartWorkResponseCopyWith<$Res> implements $StartWorkResponseCopyWith<$Res> {
  factory _$StartWorkResponseCopyWith(_StartWorkResponse value, $Res Function(_StartWorkResponse) _then) = __$StartWorkResponseCopyWithImpl;
@override @useResult
$Res call({
 int status_code, bool status, String message, String? error, WorkProgress? data
});


@override $WorkProgressCopyWith<$Res>? get data;

}
/// @nodoc
class __$StartWorkResponseCopyWithImpl<$Res>
    implements _$StartWorkResponseCopyWith<$Res> {
  __$StartWorkResponseCopyWithImpl(this._self, this._then);

  final _StartWorkResponse _self;
  final $Res Function(_StartWorkResponse) _then;

/// Create a copy of StartWorkResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status_code = null,Object? status = null,Object? message = null,Object? error = freezed,Object? data = freezed,}) {
  return _then(_StartWorkResponse(
status_code: null == status_code ? _self.status_code : status_code // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as WorkProgress?,
  ));
}

/// Create a copy of StartWorkResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorkProgressCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $WorkProgressCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$WorkProgress {

 int get booking_id; int get pet_index; int get pet_count; int get pets_remaining; bool get is_last_pet;
/// Create a copy of WorkProgress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkProgressCopyWith<WorkProgress> get copyWith => _$WorkProgressCopyWithImpl<WorkProgress>(this as WorkProgress, _$identity);

  /// Serializes this WorkProgress to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkProgress&&(identical(other.booking_id, booking_id) || other.booking_id == booking_id)&&(identical(other.pet_index, pet_index) || other.pet_index == pet_index)&&(identical(other.pet_count, pet_count) || other.pet_count == pet_count)&&(identical(other.pets_remaining, pets_remaining) || other.pets_remaining == pets_remaining)&&(identical(other.is_last_pet, is_last_pet) || other.is_last_pet == is_last_pet));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,booking_id,pet_index,pet_count,pets_remaining,is_last_pet);

@override
String toString() {
  return 'WorkProgress(booking_id: $booking_id, pet_index: $pet_index, pet_count: $pet_count, pets_remaining: $pets_remaining, is_last_pet: $is_last_pet)';
}


}

/// @nodoc
abstract mixin class $WorkProgressCopyWith<$Res>  {
  factory $WorkProgressCopyWith(WorkProgress value, $Res Function(WorkProgress) _then) = _$WorkProgressCopyWithImpl;
@useResult
$Res call({
 int booking_id, int pet_index, int pet_count, int pets_remaining, bool is_last_pet
});




}
/// @nodoc
class _$WorkProgressCopyWithImpl<$Res>
    implements $WorkProgressCopyWith<$Res> {
  _$WorkProgressCopyWithImpl(this._self, this._then);

  final WorkProgress _self;
  final $Res Function(WorkProgress) _then;

/// Create a copy of WorkProgress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? booking_id = null,Object? pet_index = null,Object? pet_count = null,Object? pets_remaining = null,Object? is_last_pet = null,}) {
  return _then(_self.copyWith(
booking_id: null == booking_id ? _self.booking_id : booking_id // ignore: cast_nullable_to_non_nullable
as int,pet_index: null == pet_index ? _self.pet_index : pet_index // ignore: cast_nullable_to_non_nullable
as int,pet_count: null == pet_count ? _self.pet_count : pet_count // ignore: cast_nullable_to_non_nullable
as int,pets_remaining: null == pets_remaining ? _self.pets_remaining : pets_remaining // ignore: cast_nullable_to_non_nullable
as int,is_last_pet: null == is_last_pet ? _self.is_last_pet : is_last_pet // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkProgress].
extension WorkProgressPatterns on WorkProgress {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkProgress value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkProgress() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkProgress value)  $default,){
final _that = this;
switch (_that) {
case _WorkProgress():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkProgress value)?  $default,){
final _that = this;
switch (_that) {
case _WorkProgress() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int booking_id,  int pet_index,  int pet_count,  int pets_remaining,  bool is_last_pet)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkProgress() when $default != null:
return $default(_that.booking_id,_that.pet_index,_that.pet_count,_that.pets_remaining,_that.is_last_pet);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int booking_id,  int pet_index,  int pet_count,  int pets_remaining,  bool is_last_pet)  $default,) {final _that = this;
switch (_that) {
case _WorkProgress():
return $default(_that.booking_id,_that.pet_index,_that.pet_count,_that.pets_remaining,_that.is_last_pet);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int booking_id,  int pet_index,  int pet_count,  int pets_remaining,  bool is_last_pet)?  $default,) {final _that = this;
switch (_that) {
case _WorkProgress() when $default != null:
return $default(_that.booking_id,_that.pet_index,_that.pet_count,_that.pets_remaining,_that.is_last_pet);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WorkProgress implements WorkProgress {
  const _WorkProgress({this.booking_id = 0, this.pet_index = 0, this.pet_count = 0, this.pets_remaining = 0, this.is_last_pet = false});
  factory _WorkProgress.fromJson(Map<String, dynamic> json) => _$WorkProgressFromJson(json);

@override@JsonKey() final  int booking_id;
@override@JsonKey() final  int pet_index;
@override@JsonKey() final  int pet_count;
@override@JsonKey() final  int pets_remaining;
@override@JsonKey() final  bool is_last_pet;

/// Create a copy of WorkProgress
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkProgressCopyWith<_WorkProgress> get copyWith => __$WorkProgressCopyWithImpl<_WorkProgress>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WorkProgressToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkProgress&&(identical(other.booking_id, booking_id) || other.booking_id == booking_id)&&(identical(other.pet_index, pet_index) || other.pet_index == pet_index)&&(identical(other.pet_count, pet_count) || other.pet_count == pet_count)&&(identical(other.pets_remaining, pets_remaining) || other.pets_remaining == pets_remaining)&&(identical(other.is_last_pet, is_last_pet) || other.is_last_pet == is_last_pet));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,booking_id,pet_index,pet_count,pets_remaining,is_last_pet);

@override
String toString() {
  return 'WorkProgress(booking_id: $booking_id, pet_index: $pet_index, pet_count: $pet_count, pets_remaining: $pets_remaining, is_last_pet: $is_last_pet)';
}


}

/// @nodoc
abstract mixin class _$WorkProgressCopyWith<$Res> implements $WorkProgressCopyWith<$Res> {
  factory _$WorkProgressCopyWith(_WorkProgress value, $Res Function(_WorkProgress) _then) = __$WorkProgressCopyWithImpl;
@override @useResult
$Res call({
 int booking_id, int pet_index, int pet_count, int pets_remaining, bool is_last_pet
});




}
/// @nodoc
class __$WorkProgressCopyWithImpl<$Res>
    implements _$WorkProgressCopyWith<$Res> {
  __$WorkProgressCopyWithImpl(this._self, this._then);

  final _WorkProgress _self;
  final $Res Function(_WorkProgress) _then;

/// Create a copy of WorkProgress
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? booking_id = null,Object? pet_index = null,Object? pet_count = null,Object? pets_remaining = null,Object? is_last_pet = null,}) {
  return _then(_WorkProgress(
booking_id: null == booking_id ? _self.booking_id : booking_id // ignore: cast_nullable_to_non_nullable
as int,pet_index: null == pet_index ? _self.pet_index : pet_index // ignore: cast_nullable_to_non_nullable
as int,pet_count: null == pet_count ? _self.pet_count : pet_count // ignore: cast_nullable_to_non_nullable
as int,pets_remaining: null == pets_remaining ? _self.pets_remaining : pets_remaining // ignore: cast_nullable_to_non_nullable
as int,is_last_pet: null == is_last_pet ? _self.is_last_pet : is_last_pet // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
