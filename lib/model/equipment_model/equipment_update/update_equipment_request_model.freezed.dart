// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_equipment_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdateEquipmentRequestResponse {

@JsonKey(name: 'status_code') int get statusCode; bool get status; String get message; List<dynamic>? get data;
/// Create a copy of UpdateEquipmentRequestResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateEquipmentRequestResponseCopyWith<UpdateEquipmentRequestResponse> get copyWith => _$UpdateEquipmentRequestResponseCopyWithImpl<UpdateEquipmentRequestResponse>(this as UpdateEquipmentRequestResponse, _$identity);

  /// Serializes this UpdateEquipmentRequestResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateEquipmentRequestResponse&&(identical(other.statusCode, statusCode) || other.statusCode == statusCode)&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.data, data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,statusCode,status,message,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'UpdateEquipmentRequestResponse(statusCode: $statusCode, status: $status, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class $UpdateEquipmentRequestResponseCopyWith<$Res>  {
  factory $UpdateEquipmentRequestResponseCopyWith(UpdateEquipmentRequestResponse value, $Res Function(UpdateEquipmentRequestResponse) _then) = _$UpdateEquipmentRequestResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'status_code') int statusCode, bool status, String message, List<dynamic>? data
});




}
/// @nodoc
class _$UpdateEquipmentRequestResponseCopyWithImpl<$Res>
    implements $UpdateEquipmentRequestResponseCopyWith<$Res> {
  _$UpdateEquipmentRequestResponseCopyWithImpl(this._self, this._then);

  final UpdateEquipmentRequestResponse _self;
  final $Res Function(UpdateEquipmentRequestResponse) _then;

/// Create a copy of UpdateEquipmentRequestResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? statusCode = null,Object? status = null,Object? message = null,Object? data = freezed,}) {
  return _then(_self.copyWith(
statusCode: null == statusCode ? _self.statusCode : statusCode // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<dynamic>?,
  ));
}

}


/// Adds pattern-matching-related methods to [UpdateEquipmentRequestResponse].
extension UpdateEquipmentRequestResponsePatterns on UpdateEquipmentRequestResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdateEquipmentRequestResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdateEquipmentRequestResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdateEquipmentRequestResponse value)  $default,){
final _that = this;
switch (_that) {
case _UpdateEquipmentRequestResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdateEquipmentRequestResponse value)?  $default,){
final _that = this;
switch (_that) {
case _UpdateEquipmentRequestResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'status_code')  int statusCode,  bool status,  String message,  List<dynamic>? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdateEquipmentRequestResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'status_code')  int statusCode,  bool status,  String message,  List<dynamic>? data)  $default,) {final _that = this;
switch (_that) {
case _UpdateEquipmentRequestResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'status_code')  int statusCode,  bool status,  String message,  List<dynamic>? data)?  $default,) {final _that = this;
switch (_that) {
case _UpdateEquipmentRequestResponse() when $default != null:
return $default(_that.statusCode,_that.status,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UpdateEquipmentRequestResponse implements UpdateEquipmentRequestResponse {
   _UpdateEquipmentRequestResponse({@JsonKey(name: 'status_code') required this.statusCode, required this.status, required this.message, final  List<dynamic>? data}): _data = data;
  factory _UpdateEquipmentRequestResponse.fromJson(Map<String, dynamic> json) => _$UpdateEquipmentRequestResponseFromJson(json);

@override@JsonKey(name: 'status_code') final  int statusCode;
@override final  bool status;
@override final  String message;
 final  List<dynamic>? _data;
@override List<dynamic>? get data {
  final value = _data;
  if (value == null) return null;
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of UpdateEquipmentRequestResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateEquipmentRequestResponseCopyWith<_UpdateEquipmentRequestResponse> get copyWith => __$UpdateEquipmentRequestResponseCopyWithImpl<_UpdateEquipmentRequestResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpdateEquipmentRequestResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateEquipmentRequestResponse&&(identical(other.statusCode, statusCode) || other.statusCode == statusCode)&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other._data, _data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,statusCode,status,message,const DeepCollectionEquality().hash(_data));

@override
String toString() {
  return 'UpdateEquipmentRequestResponse(statusCode: $statusCode, status: $status, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$UpdateEquipmentRequestResponseCopyWith<$Res> implements $UpdateEquipmentRequestResponseCopyWith<$Res> {
  factory _$UpdateEquipmentRequestResponseCopyWith(_UpdateEquipmentRequestResponse value, $Res Function(_UpdateEquipmentRequestResponse) _then) = __$UpdateEquipmentRequestResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'status_code') int statusCode, bool status, String message, List<dynamic>? data
});




}
/// @nodoc
class __$UpdateEquipmentRequestResponseCopyWithImpl<$Res>
    implements _$UpdateEquipmentRequestResponseCopyWith<$Res> {
  __$UpdateEquipmentRequestResponseCopyWithImpl(this._self, this._then);

  final _UpdateEquipmentRequestResponse _self;
  final $Res Function(_UpdateEquipmentRequestResponse) _then;

/// Create a copy of UpdateEquipmentRequestResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? statusCode = null,Object? status = null,Object? message = null,Object? data = freezed,}) {
  return _then(_UpdateEquipmentRequestResponse(
statusCode: null == statusCode ? _self.statusCode : statusCode // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<dynamic>?,
  ));
}


}


/// @nodoc
mixin _$UpdateEquipmentRequestItem {

 int? get id;// Can be null for new items
@JsonKey(name: 'equipment_id') int get equipmentId; int get quantity;
/// Create a copy of UpdateEquipmentRequestItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateEquipmentRequestItemCopyWith<UpdateEquipmentRequestItem> get copyWith => _$UpdateEquipmentRequestItemCopyWithImpl<UpdateEquipmentRequestItem>(this as UpdateEquipmentRequestItem, _$identity);

  /// Serializes this UpdateEquipmentRequestItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateEquipmentRequestItem&&(identical(other.id, id) || other.id == id)&&(identical(other.equipmentId, equipmentId) || other.equipmentId == equipmentId)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,equipmentId,quantity);

@override
String toString() {
  return 'UpdateEquipmentRequestItem(id: $id, equipmentId: $equipmentId, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class $UpdateEquipmentRequestItemCopyWith<$Res>  {
  factory $UpdateEquipmentRequestItemCopyWith(UpdateEquipmentRequestItem value, $Res Function(UpdateEquipmentRequestItem) _then) = _$UpdateEquipmentRequestItemCopyWithImpl;
@useResult
$Res call({
 int? id,@JsonKey(name: 'equipment_id') int equipmentId, int quantity
});




}
/// @nodoc
class _$UpdateEquipmentRequestItemCopyWithImpl<$Res>
    implements $UpdateEquipmentRequestItemCopyWith<$Res> {
  _$UpdateEquipmentRequestItemCopyWithImpl(this._self, this._then);

  final UpdateEquipmentRequestItem _self;
  final $Res Function(UpdateEquipmentRequestItem) _then;

/// Create a copy of UpdateEquipmentRequestItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? equipmentId = null,Object? quantity = null,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,equipmentId: null == equipmentId ? _self.equipmentId : equipmentId // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [UpdateEquipmentRequestItem].
extension UpdateEquipmentRequestItemPatterns on UpdateEquipmentRequestItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdateEquipmentRequestItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdateEquipmentRequestItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdateEquipmentRequestItem value)  $default,){
final _that = this;
switch (_that) {
case _UpdateEquipmentRequestItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdateEquipmentRequestItem value)?  $default,){
final _that = this;
switch (_that) {
case _UpdateEquipmentRequestItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id, @JsonKey(name: 'equipment_id')  int equipmentId,  int quantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdateEquipmentRequestItem() when $default != null:
return $default(_that.id,_that.equipmentId,_that.quantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id, @JsonKey(name: 'equipment_id')  int equipmentId,  int quantity)  $default,) {final _that = this;
switch (_that) {
case _UpdateEquipmentRequestItem():
return $default(_that.id,_that.equipmentId,_that.quantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id, @JsonKey(name: 'equipment_id')  int equipmentId,  int quantity)?  $default,) {final _that = this;
switch (_that) {
case _UpdateEquipmentRequestItem() when $default != null:
return $default(_that.id,_that.equipmentId,_that.quantity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UpdateEquipmentRequestItem implements UpdateEquipmentRequestItem {
   _UpdateEquipmentRequestItem({this.id, @JsonKey(name: 'equipment_id') required this.equipmentId, required this.quantity});
  factory _UpdateEquipmentRequestItem.fromJson(Map<String, dynamic> json) => _$UpdateEquipmentRequestItemFromJson(json);

@override final  int? id;
// Can be null for new items
@override@JsonKey(name: 'equipment_id') final  int equipmentId;
@override final  int quantity;

/// Create a copy of UpdateEquipmentRequestItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateEquipmentRequestItemCopyWith<_UpdateEquipmentRequestItem> get copyWith => __$UpdateEquipmentRequestItemCopyWithImpl<_UpdateEquipmentRequestItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpdateEquipmentRequestItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateEquipmentRequestItem&&(identical(other.id, id) || other.id == id)&&(identical(other.equipmentId, equipmentId) || other.equipmentId == equipmentId)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,equipmentId,quantity);

@override
String toString() {
  return 'UpdateEquipmentRequestItem(id: $id, equipmentId: $equipmentId, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class _$UpdateEquipmentRequestItemCopyWith<$Res> implements $UpdateEquipmentRequestItemCopyWith<$Res> {
  factory _$UpdateEquipmentRequestItemCopyWith(_UpdateEquipmentRequestItem value, $Res Function(_UpdateEquipmentRequestItem) _then) = __$UpdateEquipmentRequestItemCopyWithImpl;
@override @useResult
$Res call({
 int? id,@JsonKey(name: 'equipment_id') int equipmentId, int quantity
});




}
/// @nodoc
class __$UpdateEquipmentRequestItemCopyWithImpl<$Res>
    implements _$UpdateEquipmentRequestItemCopyWith<$Res> {
  __$UpdateEquipmentRequestItemCopyWithImpl(this._self, this._then);

  final _UpdateEquipmentRequestItem _self;
  final $Res Function(_UpdateEquipmentRequestItem) _then;

/// Create a copy of UpdateEquipmentRequestItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? equipmentId = null,Object? quantity = null,}) {
  return _then(_UpdateEquipmentRequestItem(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,equipmentId: null == equipmentId ? _self.equipmentId : equipmentId // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
