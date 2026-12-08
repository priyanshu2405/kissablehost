// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'upload_image_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UploadImageRequestBody {

 String get type;// 1 = before, 2 = after
 String get booking_id;
/// Create a copy of UploadImageRequestBody
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UploadImageRequestBodyCopyWith<UploadImageRequestBody> get copyWith => _$UploadImageRequestBodyCopyWithImpl<UploadImageRequestBody>(this as UploadImageRequestBody, _$identity);

  /// Serializes this UploadImageRequestBody to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UploadImageRequestBody&&(identical(other.type, type) || other.type == type)&&(identical(other.booking_id, booking_id) || other.booking_id == booking_id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,booking_id);

@override
String toString() {
  return 'UploadImageRequestBody(type: $type, booking_id: $booking_id)';
}


}

/// @nodoc
abstract mixin class $UploadImageRequestBodyCopyWith<$Res>  {
  factory $UploadImageRequestBodyCopyWith(UploadImageRequestBody value, $Res Function(UploadImageRequestBody) _then) = _$UploadImageRequestBodyCopyWithImpl;
@useResult
$Res call({
 String type, String booking_id
});




}
/// @nodoc
class _$UploadImageRequestBodyCopyWithImpl<$Res>
    implements $UploadImageRequestBodyCopyWith<$Res> {
  _$UploadImageRequestBodyCopyWithImpl(this._self, this._then);

  final UploadImageRequestBody _self;
  final $Res Function(UploadImageRequestBody) _then;

/// Create a copy of UploadImageRequestBody
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? booking_id = null,}) {
  return _then(_self.copyWith(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,booking_id: null == booking_id ? _self.booking_id : booking_id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [UploadImageRequestBody].
extension UploadImageRequestBodyPatterns on UploadImageRequestBody {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UploadImageRequestBody value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UploadImageRequestBody() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UploadImageRequestBody value)  $default,){
final _that = this;
switch (_that) {
case _UploadImageRequestBody():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UploadImageRequestBody value)?  $default,){
final _that = this;
switch (_that) {
case _UploadImageRequestBody() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String type,  String booking_id)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UploadImageRequestBody() when $default != null:
return $default(_that.type,_that.booking_id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String type,  String booking_id)  $default,) {final _that = this;
switch (_that) {
case _UploadImageRequestBody():
return $default(_that.type,_that.booking_id);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String type,  String booking_id)?  $default,) {final _that = this;
switch (_that) {
case _UploadImageRequestBody() when $default != null:
return $default(_that.type,_that.booking_id);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UploadImageRequestBody implements UploadImageRequestBody {
   _UploadImageRequestBody({required this.type, required this.booking_id});
  factory _UploadImageRequestBody.fromJson(Map<String, dynamic> json) => _$UploadImageRequestBodyFromJson(json);

@override final  String type;
// 1 = before, 2 = after
@override final  String booking_id;

/// Create a copy of UploadImageRequestBody
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UploadImageRequestBodyCopyWith<_UploadImageRequestBody> get copyWith => __$UploadImageRequestBodyCopyWithImpl<_UploadImageRequestBody>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UploadImageRequestBodyToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UploadImageRequestBody&&(identical(other.type, type) || other.type == type)&&(identical(other.booking_id, booking_id) || other.booking_id == booking_id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,booking_id);

@override
String toString() {
  return 'UploadImageRequestBody(type: $type, booking_id: $booking_id)';
}


}

/// @nodoc
abstract mixin class _$UploadImageRequestBodyCopyWith<$Res> implements $UploadImageRequestBodyCopyWith<$Res> {
  factory _$UploadImageRequestBodyCopyWith(_UploadImageRequestBody value, $Res Function(_UploadImageRequestBody) _then) = __$UploadImageRequestBodyCopyWithImpl;
@override @useResult
$Res call({
 String type, String booking_id
});




}
/// @nodoc
class __$UploadImageRequestBodyCopyWithImpl<$Res>
    implements _$UploadImageRequestBodyCopyWith<$Res> {
  __$UploadImageRequestBodyCopyWithImpl(this._self, this._then);

  final _UploadImageRequestBody _self;
  final $Res Function(_UploadImageRequestBody) _then;

/// Create a copy of UploadImageRequestBody
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? booking_id = null,}) {
  return _then(_UploadImageRequestBody(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,booking_id: null == booking_id ? _self.booking_id : booking_id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$UploadImageResponse {

 int get status_code; bool get status; String get message; List<dynamic> get data;
/// Create a copy of UploadImageResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UploadImageResponseCopyWith<UploadImageResponse> get copyWith => _$UploadImageResponseCopyWithImpl<UploadImageResponse>(this as UploadImageResponse, _$identity);

  /// Serializes this UploadImageResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UploadImageResponse&&(identical(other.status_code, status_code) || other.status_code == status_code)&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.data, data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status_code,status,message,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'UploadImageResponse(status_code: $status_code, status: $status, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class $UploadImageResponseCopyWith<$Res>  {
  factory $UploadImageResponseCopyWith(UploadImageResponse value, $Res Function(UploadImageResponse) _then) = _$UploadImageResponseCopyWithImpl;
@useResult
$Res call({
 int status_code, bool status, String message, List<dynamic> data
});




}
/// @nodoc
class _$UploadImageResponseCopyWithImpl<$Res>
    implements $UploadImageResponseCopyWith<$Res> {
  _$UploadImageResponseCopyWithImpl(this._self, this._then);

  final UploadImageResponse _self;
  final $Res Function(UploadImageResponse) _then;

/// Create a copy of UploadImageResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status_code = null,Object? status = null,Object? message = null,Object? data = null,}) {
  return _then(_self.copyWith(
status_code: null == status_code ? _self.status_code : status_code // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [UploadImageResponse].
extension UploadImageResponsePatterns on UploadImageResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UploadImageResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UploadImageResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UploadImageResponse value)  $default,){
final _that = this;
switch (_that) {
case _UploadImageResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UploadImageResponse value)?  $default,){
final _that = this;
switch (_that) {
case _UploadImageResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int status_code,  bool status,  String message,  List<dynamic> data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UploadImageResponse() when $default != null:
return $default(_that.status_code,_that.status,_that.message,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int status_code,  bool status,  String message,  List<dynamic> data)  $default,) {final _that = this;
switch (_that) {
case _UploadImageResponse():
return $default(_that.status_code,_that.status,_that.message,_that.data);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int status_code,  bool status,  String message,  List<dynamic> data)?  $default,) {final _that = this;
switch (_that) {
case _UploadImageResponse() when $default != null:
return $default(_that.status_code,_that.status,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UploadImageResponse implements UploadImageResponse {
   _UploadImageResponse({this.status_code = 0, this.status = false, this.message = "", final  List<dynamic> data = const []}): _data = data;
  factory _UploadImageResponse.fromJson(Map<String, dynamic> json) => _$UploadImageResponseFromJson(json);

@override@JsonKey() final  int status_code;
@override@JsonKey() final  bool status;
@override@JsonKey() final  String message;
 final  List<dynamic> _data;
@override@JsonKey() List<dynamic> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}


/// Create a copy of UploadImageResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UploadImageResponseCopyWith<_UploadImageResponse> get copyWith => __$UploadImageResponseCopyWithImpl<_UploadImageResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UploadImageResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UploadImageResponse&&(identical(other.status_code, status_code) || other.status_code == status_code)&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other._data, _data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status_code,status,message,const DeepCollectionEquality().hash(_data));

@override
String toString() {
  return 'UploadImageResponse(status_code: $status_code, status: $status, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$UploadImageResponseCopyWith<$Res> implements $UploadImageResponseCopyWith<$Res> {
  factory _$UploadImageResponseCopyWith(_UploadImageResponse value, $Res Function(_UploadImageResponse) _then) = __$UploadImageResponseCopyWithImpl;
@override @useResult
$Res call({
 int status_code, bool status, String message, List<dynamic> data
});




}
/// @nodoc
class __$UploadImageResponseCopyWithImpl<$Res>
    implements _$UploadImageResponseCopyWith<$Res> {
  __$UploadImageResponseCopyWithImpl(this._self, this._then);

  final _UploadImageResponse _self;
  final $Res Function(_UploadImageResponse) _then;

/// Create a copy of UploadImageResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status_code = null,Object? status = null,Object? message = null,Object? data = null,}) {
  return _then(_UploadImageResponse(
status_code: null == status_code ? _self.status_code : status_code // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<dynamic>,
  ));
}


}

// dart format on
