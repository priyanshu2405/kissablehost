// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'end_work_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EndWorkBody {

 String get user_id; String get booking_id; double get latitude; double get longitude;
/// Create a copy of EndWorkBody
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EndWorkBodyCopyWith<EndWorkBody> get copyWith => _$EndWorkBodyCopyWithImpl<EndWorkBody>(this as EndWorkBody, _$identity);

  /// Serializes this EndWorkBody to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EndWorkBody&&(identical(other.user_id, user_id) || other.user_id == user_id)&&(identical(other.booking_id, booking_id) || other.booking_id == booking_id)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,user_id,booking_id,latitude,longitude);

@override
String toString() {
  return 'EndWorkBody(user_id: $user_id, booking_id: $booking_id, latitude: $latitude, longitude: $longitude)';
}


}

/// @nodoc
abstract mixin class $EndWorkBodyCopyWith<$Res>  {
  factory $EndWorkBodyCopyWith(EndWorkBody value, $Res Function(EndWorkBody) _then) = _$EndWorkBodyCopyWithImpl;
@useResult
$Res call({
 String user_id, String booking_id, double latitude, double longitude
});




}
/// @nodoc
class _$EndWorkBodyCopyWithImpl<$Res>
    implements $EndWorkBodyCopyWith<$Res> {
  _$EndWorkBodyCopyWithImpl(this._self, this._then);

  final EndWorkBody _self;
  final $Res Function(EndWorkBody) _then;

/// Create a copy of EndWorkBody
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


/// Adds pattern-matching-related methods to [EndWorkBody].
extension EndWorkBodyPatterns on EndWorkBody {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EndWorkBody value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EndWorkBody() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EndWorkBody value)  $default,){
final _that = this;
switch (_that) {
case _EndWorkBody():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EndWorkBody value)?  $default,){
final _that = this;
switch (_that) {
case _EndWorkBody() when $default != null:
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
case _EndWorkBody() when $default != null:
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
case _EndWorkBody():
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
case _EndWorkBody() when $default != null:
return $default(_that.user_id,_that.booking_id,_that.latitude,_that.longitude);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EndWorkBody implements EndWorkBody {
  const _EndWorkBody({required this.user_id, required this.booking_id, required this.latitude, required this.longitude});
  factory _EndWorkBody.fromJson(Map<String, dynamic> json) => _$EndWorkBodyFromJson(json);

@override final  String user_id;
@override final  String booking_id;
@override final  double latitude;
@override final  double longitude;

/// Create a copy of EndWorkBody
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EndWorkBodyCopyWith<_EndWorkBody> get copyWith => __$EndWorkBodyCopyWithImpl<_EndWorkBody>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EndWorkBodyToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EndWorkBody&&(identical(other.user_id, user_id) || other.user_id == user_id)&&(identical(other.booking_id, booking_id) || other.booking_id == booking_id)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,user_id,booking_id,latitude,longitude);

@override
String toString() {
  return 'EndWorkBody(user_id: $user_id, booking_id: $booking_id, latitude: $latitude, longitude: $longitude)';
}


}

/// @nodoc
abstract mixin class _$EndWorkBodyCopyWith<$Res> implements $EndWorkBodyCopyWith<$Res> {
  factory _$EndWorkBodyCopyWith(_EndWorkBody value, $Res Function(_EndWorkBody) _then) = __$EndWorkBodyCopyWithImpl;
@override @useResult
$Res call({
 String user_id, String booking_id, double latitude, double longitude
});




}
/// @nodoc
class __$EndWorkBodyCopyWithImpl<$Res>
    implements _$EndWorkBodyCopyWith<$Res> {
  __$EndWorkBodyCopyWithImpl(this._self, this._then);

  final _EndWorkBody _self;
  final $Res Function(_EndWorkBody) _then;

/// Create a copy of EndWorkBody
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? user_id = null,Object? booking_id = null,Object? latitude = null,Object? longitude = null,}) {
  return _then(_EndWorkBody(
user_id: null == user_id ? _self.user_id : user_id // ignore: cast_nullable_to_non_nullable
as String,booking_id: null == booking_id ? _self.booking_id : booking_id // ignore: cast_nullable_to_non_nullable
as String,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$EndWorkResponse {

 int get status_code; bool get status; String get message; String? get error; WorkProgress? get data;
/// Create a copy of EndWorkResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EndWorkResponseCopyWith<EndWorkResponse> get copyWith => _$EndWorkResponseCopyWithImpl<EndWorkResponse>(this as EndWorkResponse, _$identity);

  /// Serializes this EndWorkResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EndWorkResponse&&(identical(other.status_code, status_code) || other.status_code == status_code)&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message)&&(identical(other.error, error) || other.error == error)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status_code,status,message,error,data);

@override
String toString() {
  return 'EndWorkResponse(status_code: $status_code, status: $status, message: $message, error: $error, data: $data)';
}


}

/// @nodoc
abstract mixin class $EndWorkResponseCopyWith<$Res>  {
  factory $EndWorkResponseCopyWith(EndWorkResponse value, $Res Function(EndWorkResponse) _then) = _$EndWorkResponseCopyWithImpl;
@useResult
$Res call({
 int status_code, bool status, String message, String? error, WorkProgress? data
});


$WorkProgressCopyWith<$Res>? get data;

}
/// @nodoc
class _$EndWorkResponseCopyWithImpl<$Res>
    implements $EndWorkResponseCopyWith<$Res> {
  _$EndWorkResponseCopyWithImpl(this._self, this._then);

  final EndWorkResponse _self;
  final $Res Function(EndWorkResponse) _then;

/// Create a copy of EndWorkResponse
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
/// Create a copy of EndWorkResponse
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


/// Adds pattern-matching-related methods to [EndWorkResponse].
extension EndWorkResponsePatterns on EndWorkResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EndWorkResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EndWorkResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EndWorkResponse value)  $default,){
final _that = this;
switch (_that) {
case _EndWorkResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EndWorkResponse value)?  $default,){
final _that = this;
switch (_that) {
case _EndWorkResponse() when $default != null:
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
case _EndWorkResponse() when $default != null:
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
case _EndWorkResponse():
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
case _EndWorkResponse() when $default != null:
return $default(_that.status_code,_that.status,_that.message,_that.error,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EndWorkResponse implements EndWorkResponse {
  const _EndWorkResponse({this.status_code = 0, this.status = false, this.message = "", this.error, this.data});
  factory _EndWorkResponse.fromJson(Map<String, dynamic> json) => _$EndWorkResponseFromJson(json);

@override@JsonKey() final  int status_code;
@override@JsonKey() final  bool status;
@override@JsonKey() final  String message;
@override final  String? error;
@override final  WorkProgress? data;

/// Create a copy of EndWorkResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EndWorkResponseCopyWith<_EndWorkResponse> get copyWith => __$EndWorkResponseCopyWithImpl<_EndWorkResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EndWorkResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EndWorkResponse&&(identical(other.status_code, status_code) || other.status_code == status_code)&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message)&&(identical(other.error, error) || other.error == error)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status_code,status,message,error,data);

@override
String toString() {
  return 'EndWorkResponse(status_code: $status_code, status: $status, message: $message, error: $error, data: $data)';
}


}

/// @nodoc
abstract mixin class _$EndWorkResponseCopyWith<$Res> implements $EndWorkResponseCopyWith<$Res> {
  factory _$EndWorkResponseCopyWith(_EndWorkResponse value, $Res Function(_EndWorkResponse) _then) = __$EndWorkResponseCopyWithImpl;
@override @useResult
$Res call({
 int status_code, bool status, String message, String? error, WorkProgress? data
});


@override $WorkProgressCopyWith<$Res>? get data;

}
/// @nodoc
class __$EndWorkResponseCopyWithImpl<$Res>
    implements _$EndWorkResponseCopyWith<$Res> {
  __$EndWorkResponseCopyWithImpl(this._self, this._then);

  final _EndWorkResponse _self;
  final $Res Function(_EndWorkResponse) _then;

/// Create a copy of EndWorkResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status_code = null,Object? status = null,Object? message = null,Object? error = freezed,Object? data = freezed,}) {
  return _then(_EndWorkResponse(
status_code: null == status_code ? _self.status_code : status_code // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as WorkProgress?,
  ));
}

/// Create a copy of EndWorkResponse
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

// dart format on
