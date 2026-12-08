// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'EquipmentRequestList.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EquipmentRequestListResponse {

 int get status_code; bool get status; String get message; List<EquipmentRequestData>? get data;
/// Create a copy of EquipmentRequestListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EquipmentRequestListResponseCopyWith<EquipmentRequestListResponse> get copyWith => _$EquipmentRequestListResponseCopyWithImpl<EquipmentRequestListResponse>(this as EquipmentRequestListResponse, _$identity);

  /// Serializes this EquipmentRequestListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EquipmentRequestListResponse&&(identical(other.status_code, status_code) || other.status_code == status_code)&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.data, data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status_code,status,message,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'EquipmentRequestListResponse(status_code: $status_code, status: $status, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class $EquipmentRequestListResponseCopyWith<$Res>  {
  factory $EquipmentRequestListResponseCopyWith(EquipmentRequestListResponse value, $Res Function(EquipmentRequestListResponse) _then) = _$EquipmentRequestListResponseCopyWithImpl;
@useResult
$Res call({
 int status_code, bool status, String message, List<EquipmentRequestData>? data
});




}
/// @nodoc
class _$EquipmentRequestListResponseCopyWithImpl<$Res>
    implements $EquipmentRequestListResponseCopyWith<$Res> {
  _$EquipmentRequestListResponseCopyWithImpl(this._self, this._then);

  final EquipmentRequestListResponse _self;
  final $Res Function(EquipmentRequestListResponse) _then;

/// Create a copy of EquipmentRequestListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status_code = null,Object? status = null,Object? message = null,Object? data = freezed,}) {
  return _then(_self.copyWith(
status_code: null == status_code ? _self.status_code : status_code // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<EquipmentRequestData>?,
  ));
}

}


/// Adds pattern-matching-related methods to [EquipmentRequestListResponse].
extension EquipmentRequestListResponsePatterns on EquipmentRequestListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EquipmentRequestListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EquipmentRequestListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EquipmentRequestListResponse value)  $default,){
final _that = this;
switch (_that) {
case _EquipmentRequestListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EquipmentRequestListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _EquipmentRequestListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int status_code,  bool status,  String message,  List<EquipmentRequestData>? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EquipmentRequestListResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int status_code,  bool status,  String message,  List<EquipmentRequestData>? data)  $default,) {final _that = this;
switch (_that) {
case _EquipmentRequestListResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int status_code,  bool status,  String message,  List<EquipmentRequestData>? data)?  $default,) {final _that = this;
switch (_that) {
case _EquipmentRequestListResponse() when $default != null:
return $default(_that.status_code,_that.status,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EquipmentRequestListResponse implements EquipmentRequestListResponse {
   _EquipmentRequestListResponse({this.status_code = 0, this.status = false, this.message = '', final  List<EquipmentRequestData>? data}): _data = data;
  factory _EquipmentRequestListResponse.fromJson(Map<String, dynamic> json) => _$EquipmentRequestListResponseFromJson(json);

@override@JsonKey() final  int status_code;
@override@JsonKey() final  bool status;
@override@JsonKey() final  String message;
 final  List<EquipmentRequestData>? _data;
@override List<EquipmentRequestData>? get data {
  final value = _data;
  if (value == null) return null;
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of EquipmentRequestListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EquipmentRequestListResponseCopyWith<_EquipmentRequestListResponse> get copyWith => __$EquipmentRequestListResponseCopyWithImpl<_EquipmentRequestListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EquipmentRequestListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EquipmentRequestListResponse&&(identical(other.status_code, status_code) || other.status_code == status_code)&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other._data, _data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status_code,status,message,const DeepCollectionEquality().hash(_data));

@override
String toString() {
  return 'EquipmentRequestListResponse(status_code: $status_code, status: $status, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$EquipmentRequestListResponseCopyWith<$Res> implements $EquipmentRequestListResponseCopyWith<$Res> {
  factory _$EquipmentRequestListResponseCopyWith(_EquipmentRequestListResponse value, $Res Function(_EquipmentRequestListResponse) _then) = __$EquipmentRequestListResponseCopyWithImpl;
@override @useResult
$Res call({
 int status_code, bool status, String message, List<EquipmentRequestData>? data
});




}
/// @nodoc
class __$EquipmentRequestListResponseCopyWithImpl<$Res>
    implements _$EquipmentRequestListResponseCopyWith<$Res> {
  __$EquipmentRequestListResponseCopyWithImpl(this._self, this._then);

  final _EquipmentRequestListResponse _self;
  final $Res Function(_EquipmentRequestListResponse) _then;

/// Create a copy of EquipmentRequestListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status_code = null,Object? status = null,Object? message = null,Object? data = freezed,}) {
  return _then(_EquipmentRequestListResponse(
status_code: null == status_code ? _self.status_code : status_code // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<EquipmentRequestData>?,
  ));
}


}


/// @nodoc
mixin _$EquipmentRequestData {

 String get unique_id;// Changed from int id to String unique_id
 int get item_count;// Changed from int quantity to int item_count
 String get date; String get status;
/// Create a copy of EquipmentRequestData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EquipmentRequestDataCopyWith<EquipmentRequestData> get copyWith => _$EquipmentRequestDataCopyWithImpl<EquipmentRequestData>(this as EquipmentRequestData, _$identity);

  /// Serializes this EquipmentRequestData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EquipmentRequestData&&(identical(other.unique_id, unique_id) || other.unique_id == unique_id)&&(identical(other.item_count, item_count) || other.item_count == item_count)&&(identical(other.date, date) || other.date == date)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,unique_id,item_count,date,status);

@override
String toString() {
  return 'EquipmentRequestData(unique_id: $unique_id, item_count: $item_count, date: $date, status: $status)';
}


}

/// @nodoc
abstract mixin class $EquipmentRequestDataCopyWith<$Res>  {
  factory $EquipmentRequestDataCopyWith(EquipmentRequestData value, $Res Function(EquipmentRequestData) _then) = _$EquipmentRequestDataCopyWithImpl;
@useResult
$Res call({
 String unique_id, int item_count, String date, String status
});




}
/// @nodoc
class _$EquipmentRequestDataCopyWithImpl<$Res>
    implements $EquipmentRequestDataCopyWith<$Res> {
  _$EquipmentRequestDataCopyWithImpl(this._self, this._then);

  final EquipmentRequestData _self;
  final $Res Function(EquipmentRequestData) _then;

/// Create a copy of EquipmentRequestData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? unique_id = null,Object? item_count = null,Object? date = null,Object? status = null,}) {
  return _then(_self.copyWith(
unique_id: null == unique_id ? _self.unique_id : unique_id // ignore: cast_nullable_to_non_nullable
as String,item_count: null == item_count ? _self.item_count : item_count // ignore: cast_nullable_to_non_nullable
as int,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [EquipmentRequestData].
extension EquipmentRequestDataPatterns on EquipmentRequestData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EquipmentRequestData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EquipmentRequestData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EquipmentRequestData value)  $default,){
final _that = this;
switch (_that) {
case _EquipmentRequestData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EquipmentRequestData value)?  $default,){
final _that = this;
switch (_that) {
case _EquipmentRequestData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String unique_id,  int item_count,  String date,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EquipmentRequestData() when $default != null:
return $default(_that.unique_id,_that.item_count,_that.date,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String unique_id,  int item_count,  String date,  String status)  $default,) {final _that = this;
switch (_that) {
case _EquipmentRequestData():
return $default(_that.unique_id,_that.item_count,_that.date,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String unique_id,  int item_count,  String date,  String status)?  $default,) {final _that = this;
switch (_that) {
case _EquipmentRequestData() when $default != null:
return $default(_that.unique_id,_that.item_count,_that.date,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EquipmentRequestData implements EquipmentRequestData {
   _EquipmentRequestData({required this.unique_id, required this.item_count, required this.date, required this.status});
  factory _EquipmentRequestData.fromJson(Map<String, dynamic> json) => _$EquipmentRequestDataFromJson(json);

@override final  String unique_id;
// Changed from int id to String unique_id
@override final  int item_count;
// Changed from int quantity to int item_count
@override final  String date;
@override final  String status;

/// Create a copy of EquipmentRequestData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EquipmentRequestDataCopyWith<_EquipmentRequestData> get copyWith => __$EquipmentRequestDataCopyWithImpl<_EquipmentRequestData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EquipmentRequestDataToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EquipmentRequestData&&(identical(other.unique_id, unique_id) || other.unique_id == unique_id)&&(identical(other.item_count, item_count) || other.item_count == item_count)&&(identical(other.date, date) || other.date == date)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,unique_id,item_count,date,status);

@override
String toString() {
  return 'EquipmentRequestData(unique_id: $unique_id, item_count: $item_count, date: $date, status: $status)';
}


}

/// @nodoc
abstract mixin class _$EquipmentRequestDataCopyWith<$Res> implements $EquipmentRequestDataCopyWith<$Res> {
  factory _$EquipmentRequestDataCopyWith(_EquipmentRequestData value, $Res Function(_EquipmentRequestData) _then) = __$EquipmentRequestDataCopyWithImpl;
@override @useResult
$Res call({
 String unique_id, int item_count, String date, String status
});




}
/// @nodoc
class __$EquipmentRequestDataCopyWithImpl<$Res>
    implements _$EquipmentRequestDataCopyWith<$Res> {
  __$EquipmentRequestDataCopyWithImpl(this._self, this._then);

  final _EquipmentRequestData _self;
  final $Res Function(_EquipmentRequestData) _then;

/// Create a copy of EquipmentRequestData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? unique_id = null,Object? item_count = null,Object? date = null,Object? status = null,}) {
  return _then(_EquipmentRequestData(
unique_id: null == unique_id ? _self.unique_id : unique_id // ignore: cast_nullable_to_non_nullable
as String,item_count: null == item_count ? _self.item_count : item_count // ignore: cast_nullable_to_non_nullable
as int,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
