// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'equipment_updated_request_details.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EquipmentUpdatedRequestDetails {

@JsonKey(name: 'status_code') int get statusCode; bool get status; String get message; List<EquipmentRequestDetail>? get data;
/// Create a copy of EquipmentUpdatedRequestDetails
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EquipmentUpdatedRequestDetailsCopyWith<EquipmentUpdatedRequestDetails> get copyWith => _$EquipmentUpdatedRequestDetailsCopyWithImpl<EquipmentUpdatedRequestDetails>(this as EquipmentUpdatedRequestDetails, _$identity);

  /// Serializes this EquipmentUpdatedRequestDetails to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EquipmentUpdatedRequestDetails&&(identical(other.statusCode, statusCode) || other.statusCode == statusCode)&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.data, data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,statusCode,status,message,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'EquipmentUpdatedRequestDetails(statusCode: $statusCode, status: $status, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class $EquipmentUpdatedRequestDetailsCopyWith<$Res>  {
  factory $EquipmentUpdatedRequestDetailsCopyWith(EquipmentUpdatedRequestDetails value, $Res Function(EquipmentUpdatedRequestDetails) _then) = _$EquipmentUpdatedRequestDetailsCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'status_code') int statusCode, bool status, String message, List<EquipmentRequestDetail>? data
});




}
/// @nodoc
class _$EquipmentUpdatedRequestDetailsCopyWithImpl<$Res>
    implements $EquipmentUpdatedRequestDetailsCopyWith<$Res> {
  _$EquipmentUpdatedRequestDetailsCopyWithImpl(this._self, this._then);

  final EquipmentUpdatedRequestDetails _self;
  final $Res Function(EquipmentUpdatedRequestDetails) _then;

/// Create a copy of EquipmentUpdatedRequestDetails
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? statusCode = null,Object? status = null,Object? message = null,Object? data = freezed,}) {
  return _then(_self.copyWith(
statusCode: null == statusCode ? _self.statusCode : statusCode // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<EquipmentRequestDetail>?,
  ));
}

}


/// Adds pattern-matching-related methods to [EquipmentUpdatedRequestDetails].
extension EquipmentUpdatedRequestDetailsPatterns on EquipmentUpdatedRequestDetails {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EquipmentUpdatedRequestDetails value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EquipmentUpdatedRequestDetails() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EquipmentUpdatedRequestDetails value)  $default,){
final _that = this;
switch (_that) {
case _EquipmentUpdatedRequestDetails():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EquipmentUpdatedRequestDetails value)?  $default,){
final _that = this;
switch (_that) {
case _EquipmentUpdatedRequestDetails() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'status_code')  int statusCode,  bool status,  String message,  List<EquipmentRequestDetail>? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EquipmentUpdatedRequestDetails() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'status_code')  int statusCode,  bool status,  String message,  List<EquipmentRequestDetail>? data)  $default,) {final _that = this;
switch (_that) {
case _EquipmentUpdatedRequestDetails():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'status_code')  int statusCode,  bool status,  String message,  List<EquipmentRequestDetail>? data)?  $default,) {final _that = this;
switch (_that) {
case _EquipmentUpdatedRequestDetails() when $default != null:
return $default(_that.statusCode,_that.status,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EquipmentUpdatedRequestDetails implements EquipmentUpdatedRequestDetails {
   _EquipmentUpdatedRequestDetails({@JsonKey(name: 'status_code') required this.statusCode, required this.status, required this.message, final  List<EquipmentRequestDetail>? data}): _data = data;
  factory _EquipmentUpdatedRequestDetails.fromJson(Map<String, dynamic> json) => _$EquipmentUpdatedRequestDetailsFromJson(json);

@override@JsonKey(name: 'status_code') final  int statusCode;
@override final  bool status;
@override final  String message;
 final  List<EquipmentRequestDetail>? _data;
@override List<EquipmentRequestDetail>? get data {
  final value = _data;
  if (value == null) return null;
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of EquipmentUpdatedRequestDetails
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EquipmentUpdatedRequestDetailsCopyWith<_EquipmentUpdatedRequestDetails> get copyWith => __$EquipmentUpdatedRequestDetailsCopyWithImpl<_EquipmentUpdatedRequestDetails>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EquipmentUpdatedRequestDetailsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EquipmentUpdatedRequestDetails&&(identical(other.statusCode, statusCode) || other.statusCode == statusCode)&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other._data, _data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,statusCode,status,message,const DeepCollectionEquality().hash(_data));

@override
String toString() {
  return 'EquipmentUpdatedRequestDetails(statusCode: $statusCode, status: $status, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$EquipmentUpdatedRequestDetailsCopyWith<$Res> implements $EquipmentUpdatedRequestDetailsCopyWith<$Res> {
  factory _$EquipmentUpdatedRequestDetailsCopyWith(_EquipmentUpdatedRequestDetails value, $Res Function(_EquipmentUpdatedRequestDetails) _then) = __$EquipmentUpdatedRequestDetailsCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'status_code') int statusCode, bool status, String message, List<EquipmentRequestDetail>? data
});




}
/// @nodoc
class __$EquipmentUpdatedRequestDetailsCopyWithImpl<$Res>
    implements _$EquipmentUpdatedRequestDetailsCopyWith<$Res> {
  __$EquipmentUpdatedRequestDetailsCopyWithImpl(this._self, this._then);

  final _EquipmentUpdatedRequestDetails _self;
  final $Res Function(_EquipmentUpdatedRequestDetails) _then;

/// Create a copy of EquipmentUpdatedRequestDetails
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? statusCode = null,Object? status = null,Object? message = null,Object? data = freezed,}) {
  return _then(_EquipmentUpdatedRequestDetails(
statusCode: null == statusCode ? _self.statusCode : statusCode // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<EquipmentRequestDetail>?,
  ));
}


}


/// @nodoc
mixin _$EquipmentRequestDetail {

 int get id;@JsonKey(name: 'equipment_id') int get equipmentId; int get quantity;
/// Create a copy of EquipmentRequestDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EquipmentRequestDetailCopyWith<EquipmentRequestDetail> get copyWith => _$EquipmentRequestDetailCopyWithImpl<EquipmentRequestDetail>(this as EquipmentRequestDetail, _$identity);

  /// Serializes this EquipmentRequestDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EquipmentRequestDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.equipmentId, equipmentId) || other.equipmentId == equipmentId)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,equipmentId,quantity);

@override
String toString() {
  return 'EquipmentRequestDetail(id: $id, equipmentId: $equipmentId, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class $EquipmentRequestDetailCopyWith<$Res>  {
  factory $EquipmentRequestDetailCopyWith(EquipmentRequestDetail value, $Res Function(EquipmentRequestDetail) _then) = _$EquipmentRequestDetailCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'equipment_id') int equipmentId, int quantity
});




}
/// @nodoc
class _$EquipmentRequestDetailCopyWithImpl<$Res>
    implements $EquipmentRequestDetailCopyWith<$Res> {
  _$EquipmentRequestDetailCopyWithImpl(this._self, this._then);

  final EquipmentRequestDetail _self;
  final $Res Function(EquipmentRequestDetail) _then;

/// Create a copy of EquipmentRequestDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? equipmentId = null,Object? quantity = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,equipmentId: null == equipmentId ? _self.equipmentId : equipmentId // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [EquipmentRequestDetail].
extension EquipmentRequestDetailPatterns on EquipmentRequestDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EquipmentRequestDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EquipmentRequestDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EquipmentRequestDetail value)  $default,){
final _that = this;
switch (_that) {
case _EquipmentRequestDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EquipmentRequestDetail value)?  $default,){
final _that = this;
switch (_that) {
case _EquipmentRequestDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'equipment_id')  int equipmentId,  int quantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EquipmentRequestDetail() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'equipment_id')  int equipmentId,  int quantity)  $default,) {final _that = this;
switch (_that) {
case _EquipmentRequestDetail():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'equipment_id')  int equipmentId,  int quantity)?  $default,) {final _that = this;
switch (_that) {
case _EquipmentRequestDetail() when $default != null:
return $default(_that.id,_that.equipmentId,_that.quantity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EquipmentRequestDetail implements EquipmentRequestDetail {
   _EquipmentRequestDetail({required this.id, @JsonKey(name: 'equipment_id') required this.equipmentId, required this.quantity});
  factory _EquipmentRequestDetail.fromJson(Map<String, dynamic> json) => _$EquipmentRequestDetailFromJson(json);

@override final  int id;
@override@JsonKey(name: 'equipment_id') final  int equipmentId;
@override final  int quantity;

/// Create a copy of EquipmentRequestDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EquipmentRequestDetailCopyWith<_EquipmentRequestDetail> get copyWith => __$EquipmentRequestDetailCopyWithImpl<_EquipmentRequestDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EquipmentRequestDetailToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EquipmentRequestDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.equipmentId, equipmentId) || other.equipmentId == equipmentId)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,equipmentId,quantity);

@override
String toString() {
  return 'EquipmentRequestDetail(id: $id, equipmentId: $equipmentId, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class _$EquipmentRequestDetailCopyWith<$Res> implements $EquipmentRequestDetailCopyWith<$Res> {
  factory _$EquipmentRequestDetailCopyWith(_EquipmentRequestDetail value, $Res Function(_EquipmentRequestDetail) _then) = __$EquipmentRequestDetailCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'equipment_id') int equipmentId, int quantity
});




}
/// @nodoc
class __$EquipmentRequestDetailCopyWithImpl<$Res>
    implements _$EquipmentRequestDetailCopyWith<$Res> {
  __$EquipmentRequestDetailCopyWithImpl(this._self, this._then);

  final _EquipmentRequestDetail _self;
  final $Res Function(_EquipmentRequestDetail) _then;

/// Create a copy of EquipmentRequestDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? equipmentId = null,Object? quantity = null,}) {
  return _then(_EquipmentRequestDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,equipmentId: null == equipmentId ? _self.equipmentId : equipmentId // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
