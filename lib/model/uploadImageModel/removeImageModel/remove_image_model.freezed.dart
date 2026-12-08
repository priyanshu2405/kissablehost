// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'remove_image_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RemoveImageBody {

 int get image_id;
/// Create a copy of RemoveImageBody
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RemoveImageBodyCopyWith<RemoveImageBody> get copyWith => _$RemoveImageBodyCopyWithImpl<RemoveImageBody>(this as RemoveImageBody, _$identity);

  /// Serializes this RemoveImageBody to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RemoveImageBody&&(identical(other.image_id, image_id) || other.image_id == image_id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,image_id);

@override
String toString() {
  return 'RemoveImageBody(image_id: $image_id)';
}


}

/// @nodoc
abstract mixin class $RemoveImageBodyCopyWith<$Res>  {
  factory $RemoveImageBodyCopyWith(RemoveImageBody value, $Res Function(RemoveImageBody) _then) = _$RemoveImageBodyCopyWithImpl;
@useResult
$Res call({
 int image_id
});




}
/// @nodoc
class _$RemoveImageBodyCopyWithImpl<$Res>
    implements $RemoveImageBodyCopyWith<$Res> {
  _$RemoveImageBodyCopyWithImpl(this._self, this._then);

  final RemoveImageBody _self;
  final $Res Function(RemoveImageBody) _then;

/// Create a copy of RemoveImageBody
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? image_id = null,}) {
  return _then(_self.copyWith(
image_id: null == image_id ? _self.image_id : image_id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [RemoveImageBody].
extension RemoveImageBodyPatterns on RemoveImageBody {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RemoveImageBody value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RemoveImageBody() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RemoveImageBody value)  $default,){
final _that = this;
switch (_that) {
case _RemoveImageBody():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RemoveImageBody value)?  $default,){
final _that = this;
switch (_that) {
case _RemoveImageBody() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int image_id)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RemoveImageBody() when $default != null:
return $default(_that.image_id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int image_id)  $default,) {final _that = this;
switch (_that) {
case _RemoveImageBody():
return $default(_that.image_id);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int image_id)?  $default,) {final _that = this;
switch (_that) {
case _RemoveImageBody() when $default != null:
return $default(_that.image_id);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RemoveImageBody implements RemoveImageBody {
  const _RemoveImageBody({required this.image_id});
  factory _RemoveImageBody.fromJson(Map<String, dynamic> json) => _$RemoveImageBodyFromJson(json);

@override final  int image_id;

/// Create a copy of RemoveImageBody
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RemoveImageBodyCopyWith<_RemoveImageBody> get copyWith => __$RemoveImageBodyCopyWithImpl<_RemoveImageBody>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RemoveImageBodyToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RemoveImageBody&&(identical(other.image_id, image_id) || other.image_id == image_id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,image_id);

@override
String toString() {
  return 'RemoveImageBody(image_id: $image_id)';
}


}

/// @nodoc
abstract mixin class _$RemoveImageBodyCopyWith<$Res> implements $RemoveImageBodyCopyWith<$Res> {
  factory _$RemoveImageBodyCopyWith(_RemoveImageBody value, $Res Function(_RemoveImageBody) _then) = __$RemoveImageBodyCopyWithImpl;
@override @useResult
$Res call({
 int image_id
});




}
/// @nodoc
class __$RemoveImageBodyCopyWithImpl<$Res>
    implements _$RemoveImageBodyCopyWith<$Res> {
  __$RemoveImageBodyCopyWithImpl(this._self, this._then);

  final _RemoveImageBody _self;
  final $Res Function(_RemoveImageBody) _then;

/// Create a copy of RemoveImageBody
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? image_id = null,}) {
  return _then(_RemoveImageBody(
image_id: null == image_id ? _self.image_id : image_id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$RemoveImageResponse {

 int get statusCode; bool get status; String get message; String? get error;
/// Create a copy of RemoveImageResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RemoveImageResponseCopyWith<RemoveImageResponse> get copyWith => _$RemoveImageResponseCopyWithImpl<RemoveImageResponse>(this as RemoveImageResponse, _$identity);

  /// Serializes this RemoveImageResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RemoveImageResponse&&(identical(other.statusCode, statusCode) || other.statusCode == statusCode)&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,statusCode,status,message,error);

@override
String toString() {
  return 'RemoveImageResponse(statusCode: $statusCode, status: $status, message: $message, error: $error)';
}


}

/// @nodoc
abstract mixin class $RemoveImageResponseCopyWith<$Res>  {
  factory $RemoveImageResponseCopyWith(RemoveImageResponse value, $Res Function(RemoveImageResponse) _then) = _$RemoveImageResponseCopyWithImpl;
@useResult
$Res call({
 int statusCode, bool status, String message, String? error
});




}
/// @nodoc
class _$RemoveImageResponseCopyWithImpl<$Res>
    implements $RemoveImageResponseCopyWith<$Res> {
  _$RemoveImageResponseCopyWithImpl(this._self, this._then);

  final RemoveImageResponse _self;
  final $Res Function(RemoveImageResponse) _then;

/// Create a copy of RemoveImageResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? statusCode = null,Object? status = null,Object? message = null,Object? error = freezed,}) {
  return _then(_self.copyWith(
statusCode: null == statusCode ? _self.statusCode : statusCode // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [RemoveImageResponse].
extension RemoveImageResponsePatterns on RemoveImageResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RemoveImageResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RemoveImageResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RemoveImageResponse value)  $default,){
final _that = this;
switch (_that) {
case _RemoveImageResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RemoveImageResponse value)?  $default,){
final _that = this;
switch (_that) {
case _RemoveImageResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int statusCode,  bool status,  String message,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RemoveImageResponse() when $default != null:
return $default(_that.statusCode,_that.status,_that.message,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int statusCode,  bool status,  String message,  String? error)  $default,) {final _that = this;
switch (_that) {
case _RemoveImageResponse():
return $default(_that.statusCode,_that.status,_that.message,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int statusCode,  bool status,  String message,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _RemoveImageResponse() when $default != null:
return $default(_that.statusCode,_that.status,_that.message,_that.error);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RemoveImageResponse implements RemoveImageResponse {
  const _RemoveImageResponse({this.statusCode = 0, this.status = false, this.message = "", this.error});
  factory _RemoveImageResponse.fromJson(Map<String, dynamic> json) => _$RemoveImageResponseFromJson(json);

@override@JsonKey() final  int statusCode;
@override@JsonKey() final  bool status;
@override@JsonKey() final  String message;
@override final  String? error;

/// Create a copy of RemoveImageResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RemoveImageResponseCopyWith<_RemoveImageResponse> get copyWith => __$RemoveImageResponseCopyWithImpl<_RemoveImageResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RemoveImageResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RemoveImageResponse&&(identical(other.statusCode, statusCode) || other.statusCode == statusCode)&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,statusCode,status,message,error);

@override
String toString() {
  return 'RemoveImageResponse(statusCode: $statusCode, status: $status, message: $message, error: $error)';
}


}

/// @nodoc
abstract mixin class _$RemoveImageResponseCopyWith<$Res> implements $RemoveImageResponseCopyWith<$Res> {
  factory _$RemoveImageResponseCopyWith(_RemoveImageResponse value, $Res Function(_RemoveImageResponse) _then) = __$RemoveImageResponseCopyWithImpl;
@override @useResult
$Res call({
 int statusCode, bool status, String message, String? error
});




}
/// @nodoc
class __$RemoveImageResponseCopyWithImpl<$Res>
    implements _$RemoveImageResponseCopyWith<$Res> {
  __$RemoveImageResponseCopyWithImpl(this._self, this._then);

  final _RemoveImageResponse _self;
  final $Res Function(_RemoveImageResponse) _then;

/// Create a copy of RemoveImageResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? statusCode = null,Object? status = null,Object? message = null,Object? error = freezed,}) {
  return _then(_RemoveImageResponse(
statusCode: null == statusCode ? _self.statusCode : statusCode // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
