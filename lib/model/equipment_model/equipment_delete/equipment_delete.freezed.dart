// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'equipment_delete.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EquipmentDeleteRequest {

/// API expects `unique_id` not `equipment_id`
@JsonKey(name: 'unique_id') String get uniqueId;
/// Create a copy of EquipmentDeleteRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EquipmentDeleteRequestCopyWith<EquipmentDeleteRequest> get copyWith => _$EquipmentDeleteRequestCopyWithImpl<EquipmentDeleteRequest>(this as EquipmentDeleteRequest, _$identity);

  /// Serializes this EquipmentDeleteRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EquipmentDeleteRequest&&(identical(other.uniqueId, uniqueId) || other.uniqueId == uniqueId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,uniqueId);

@override
String toString() {
  return 'EquipmentDeleteRequest(uniqueId: $uniqueId)';
}


}

/// @nodoc
abstract mixin class $EquipmentDeleteRequestCopyWith<$Res>  {
  factory $EquipmentDeleteRequestCopyWith(EquipmentDeleteRequest value, $Res Function(EquipmentDeleteRequest) _then) = _$EquipmentDeleteRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'unique_id') String uniqueId
});




}
/// @nodoc
class _$EquipmentDeleteRequestCopyWithImpl<$Res>
    implements $EquipmentDeleteRequestCopyWith<$Res> {
  _$EquipmentDeleteRequestCopyWithImpl(this._self, this._then);

  final EquipmentDeleteRequest _self;
  final $Res Function(EquipmentDeleteRequest) _then;

/// Create a copy of EquipmentDeleteRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uniqueId = null,}) {
  return _then(_self.copyWith(
uniqueId: null == uniqueId ? _self.uniqueId : uniqueId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [EquipmentDeleteRequest].
extension EquipmentDeleteRequestPatterns on EquipmentDeleteRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EquipmentDeleteRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EquipmentDeleteRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EquipmentDeleteRequest value)  $default,){
final _that = this;
switch (_that) {
case _EquipmentDeleteRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EquipmentDeleteRequest value)?  $default,){
final _that = this;
switch (_that) {
case _EquipmentDeleteRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'unique_id')  String uniqueId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EquipmentDeleteRequest() when $default != null:
return $default(_that.uniqueId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'unique_id')  String uniqueId)  $default,) {final _that = this;
switch (_that) {
case _EquipmentDeleteRequest():
return $default(_that.uniqueId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'unique_id')  String uniqueId)?  $default,) {final _that = this;
switch (_that) {
case _EquipmentDeleteRequest() when $default != null:
return $default(_that.uniqueId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EquipmentDeleteRequest implements EquipmentDeleteRequest {
   _EquipmentDeleteRequest({@JsonKey(name: 'unique_id') required this.uniqueId});
  factory _EquipmentDeleteRequest.fromJson(Map<String, dynamic> json) => _$EquipmentDeleteRequestFromJson(json);

/// API expects `unique_id` not `equipment_id`
@override@JsonKey(name: 'unique_id') final  String uniqueId;

/// Create a copy of EquipmentDeleteRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EquipmentDeleteRequestCopyWith<_EquipmentDeleteRequest> get copyWith => __$EquipmentDeleteRequestCopyWithImpl<_EquipmentDeleteRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EquipmentDeleteRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EquipmentDeleteRequest&&(identical(other.uniqueId, uniqueId) || other.uniqueId == uniqueId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,uniqueId);

@override
String toString() {
  return 'EquipmentDeleteRequest(uniqueId: $uniqueId)';
}


}

/// @nodoc
abstract mixin class _$EquipmentDeleteRequestCopyWith<$Res> implements $EquipmentDeleteRequestCopyWith<$Res> {
  factory _$EquipmentDeleteRequestCopyWith(_EquipmentDeleteRequest value, $Res Function(_EquipmentDeleteRequest) _then) = __$EquipmentDeleteRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'unique_id') String uniqueId
});




}
/// @nodoc
class __$EquipmentDeleteRequestCopyWithImpl<$Res>
    implements _$EquipmentDeleteRequestCopyWith<$Res> {
  __$EquipmentDeleteRequestCopyWithImpl(this._self, this._then);

  final _EquipmentDeleteRequest _self;
  final $Res Function(_EquipmentDeleteRequest) _then;

/// Create a copy of EquipmentDeleteRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uniqueId = null,}) {
  return _then(_EquipmentDeleteRequest(
uniqueId: null == uniqueId ? _self.uniqueId : uniqueId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$EquipmentDeleteResponse {

@JsonKey(name: 'status_code') int get statusCode; bool get status; String get message; dynamic get data;
/// Create a copy of EquipmentDeleteResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EquipmentDeleteResponseCopyWith<EquipmentDeleteResponse> get copyWith => _$EquipmentDeleteResponseCopyWithImpl<EquipmentDeleteResponse>(this as EquipmentDeleteResponse, _$identity);

  /// Serializes this EquipmentDeleteResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EquipmentDeleteResponse&&(identical(other.statusCode, statusCode) || other.statusCode == statusCode)&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.data, data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,statusCode,status,message,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'EquipmentDeleteResponse(statusCode: $statusCode, status: $status, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class $EquipmentDeleteResponseCopyWith<$Res>  {
  factory $EquipmentDeleteResponseCopyWith(EquipmentDeleteResponse value, $Res Function(EquipmentDeleteResponse) _then) = _$EquipmentDeleteResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'status_code') int statusCode, bool status, String message, dynamic data
});




}
/// @nodoc
class _$EquipmentDeleteResponseCopyWithImpl<$Res>
    implements $EquipmentDeleteResponseCopyWith<$Res> {
  _$EquipmentDeleteResponseCopyWithImpl(this._self, this._then);

  final EquipmentDeleteResponse _self;
  final $Res Function(EquipmentDeleteResponse) _then;

/// Create a copy of EquipmentDeleteResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? statusCode = null,Object? status = null,Object? message = null,Object? data = freezed,}) {
  return _then(_self.copyWith(
statusCode: null == statusCode ? _self.statusCode : statusCode // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}

}


/// Adds pattern-matching-related methods to [EquipmentDeleteResponse].
extension EquipmentDeleteResponsePatterns on EquipmentDeleteResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EquipmentDeleteResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EquipmentDeleteResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EquipmentDeleteResponse value)  $default,){
final _that = this;
switch (_that) {
case _EquipmentDeleteResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EquipmentDeleteResponse value)?  $default,){
final _that = this;
switch (_that) {
case _EquipmentDeleteResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'status_code')  int statusCode,  bool status,  String message,  dynamic data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EquipmentDeleteResponse() when $default != null:
return $default(_that.statusCode,_that.status,_that.message,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'status_code')  int statusCode,  bool status,  String message,  dynamic data)  $default,) {final _that = this;
switch (_that) {
case _EquipmentDeleteResponse():
return $default(_that.statusCode,_that.status,_that.message,_that.data);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'status_code')  int statusCode,  bool status,  String message,  dynamic data)?  $default,) {final _that = this;
switch (_that) {
case _EquipmentDeleteResponse() when $default != null:
return $default(_that.statusCode,_that.status,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EquipmentDeleteResponse implements EquipmentDeleteResponse {
   _EquipmentDeleteResponse({@JsonKey(name: 'status_code') this.statusCode = 0, this.status = false, this.message = '', this.data = const []});
  factory _EquipmentDeleteResponse.fromJson(Map<String, dynamic> json) => _$EquipmentDeleteResponseFromJson(json);

@override@JsonKey(name: 'status_code') final  int statusCode;
@override@JsonKey() final  bool status;
@override@JsonKey() final  String message;
@override@JsonKey() final  dynamic data;

/// Create a copy of EquipmentDeleteResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EquipmentDeleteResponseCopyWith<_EquipmentDeleteResponse> get copyWith => __$EquipmentDeleteResponseCopyWithImpl<_EquipmentDeleteResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EquipmentDeleteResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EquipmentDeleteResponse&&(identical(other.statusCode, statusCode) || other.statusCode == statusCode)&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.data, data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,statusCode,status,message,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'EquipmentDeleteResponse(statusCode: $statusCode, status: $status, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$EquipmentDeleteResponseCopyWith<$Res> implements $EquipmentDeleteResponseCopyWith<$Res> {
  factory _$EquipmentDeleteResponseCopyWith(_EquipmentDeleteResponse value, $Res Function(_EquipmentDeleteResponse) _then) = __$EquipmentDeleteResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'status_code') int statusCode, bool status, String message, dynamic data
});




}
/// @nodoc
class __$EquipmentDeleteResponseCopyWithImpl<$Res>
    implements _$EquipmentDeleteResponseCopyWith<$Res> {
  __$EquipmentDeleteResponseCopyWithImpl(this._self, this._then);

  final _EquipmentDeleteResponse _self;
  final $Res Function(_EquipmentDeleteResponse) _then;

/// Create a copy of EquipmentDeleteResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? statusCode = null,Object? status = null,Object? message = null,Object? data = freezed,}) {
  return _then(_EquipmentDeleteResponse(
statusCode: null == statusCode ? _self.statusCode : statusCode // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}


}

// dart format on
