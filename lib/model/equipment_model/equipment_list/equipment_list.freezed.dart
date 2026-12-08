// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'equipment_list.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EquipmentListResponse {

 int get status_code; bool get status; String get message; List<EquipmentData>? get data;
/// Create a copy of EquipmentListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EquipmentListResponseCopyWith<EquipmentListResponse> get copyWith => _$EquipmentListResponseCopyWithImpl<EquipmentListResponse>(this as EquipmentListResponse, _$identity);

  /// Serializes this EquipmentListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EquipmentListResponse&&(identical(other.status_code, status_code) || other.status_code == status_code)&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.data, data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status_code,status,message,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'EquipmentListResponse(status_code: $status_code, status: $status, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class $EquipmentListResponseCopyWith<$Res>  {
  factory $EquipmentListResponseCopyWith(EquipmentListResponse value, $Res Function(EquipmentListResponse) _then) = _$EquipmentListResponseCopyWithImpl;
@useResult
$Res call({
 int status_code, bool status, String message, List<EquipmentData>? data
});




}
/// @nodoc
class _$EquipmentListResponseCopyWithImpl<$Res>
    implements $EquipmentListResponseCopyWith<$Res> {
  _$EquipmentListResponseCopyWithImpl(this._self, this._then);

  final EquipmentListResponse _self;
  final $Res Function(EquipmentListResponse) _then;

/// Create a copy of EquipmentListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status_code = null,Object? status = null,Object? message = null,Object? data = freezed,}) {
  return _then(_self.copyWith(
status_code: null == status_code ? _self.status_code : status_code // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<EquipmentData>?,
  ));
}

}


/// Adds pattern-matching-related methods to [EquipmentListResponse].
extension EquipmentListResponsePatterns on EquipmentListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EquipmentListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EquipmentListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EquipmentListResponse value)  $default,){
final _that = this;
switch (_that) {
case _EquipmentListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EquipmentListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _EquipmentListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int status_code,  bool status,  String message,  List<EquipmentData>? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EquipmentListResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int status_code,  bool status,  String message,  List<EquipmentData>? data)  $default,) {final _that = this;
switch (_that) {
case _EquipmentListResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int status_code,  bool status,  String message,  List<EquipmentData>? data)?  $default,) {final _that = this;
switch (_that) {
case _EquipmentListResponse() when $default != null:
return $default(_that.status_code,_that.status,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EquipmentListResponse implements EquipmentListResponse {
   _EquipmentListResponse({this.status_code = 0, this.status = false, this.message = '', final  List<EquipmentData>? data}): _data = data;
  factory _EquipmentListResponse.fromJson(Map<String, dynamic> json) => _$EquipmentListResponseFromJson(json);

@override@JsonKey() final  int status_code;
@override@JsonKey() final  bool status;
@override@JsonKey() final  String message;
 final  List<EquipmentData>? _data;
@override List<EquipmentData>? get data {
  final value = _data;
  if (value == null) return null;
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of EquipmentListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EquipmentListResponseCopyWith<_EquipmentListResponse> get copyWith => __$EquipmentListResponseCopyWithImpl<_EquipmentListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EquipmentListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EquipmentListResponse&&(identical(other.status_code, status_code) || other.status_code == status_code)&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other._data, _data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status_code,status,message,const DeepCollectionEquality().hash(_data));

@override
String toString() {
  return 'EquipmentListResponse(status_code: $status_code, status: $status, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$EquipmentListResponseCopyWith<$Res> implements $EquipmentListResponseCopyWith<$Res> {
  factory _$EquipmentListResponseCopyWith(_EquipmentListResponse value, $Res Function(_EquipmentListResponse) _then) = __$EquipmentListResponseCopyWithImpl;
@override @useResult
$Res call({
 int status_code, bool status, String message, List<EquipmentData>? data
});




}
/// @nodoc
class __$EquipmentListResponseCopyWithImpl<$Res>
    implements _$EquipmentListResponseCopyWith<$Res> {
  __$EquipmentListResponseCopyWithImpl(this._self, this._then);

  final _EquipmentListResponse _self;
  final $Res Function(_EquipmentListResponse) _then;

/// Create a copy of EquipmentListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status_code = null,Object? status = null,Object? message = null,Object? data = freezed,}) {
  return _then(_EquipmentListResponse(
status_code: null == status_code ? _self.status_code : status_code // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<EquipmentData>?,
  ));
}


}


/// @nodoc
mixin _$EquipmentData {

 int get id; String get name;
/// Create a copy of EquipmentData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EquipmentDataCopyWith<EquipmentData> get copyWith => _$EquipmentDataCopyWithImpl<EquipmentData>(this as EquipmentData, _$identity);

  /// Serializes this EquipmentData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EquipmentData&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'EquipmentData(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class $EquipmentDataCopyWith<$Res>  {
  factory $EquipmentDataCopyWith(EquipmentData value, $Res Function(EquipmentData) _then) = _$EquipmentDataCopyWithImpl;
@useResult
$Res call({
 int id, String name
});




}
/// @nodoc
class _$EquipmentDataCopyWithImpl<$Res>
    implements $EquipmentDataCopyWith<$Res> {
  _$EquipmentDataCopyWithImpl(this._self, this._then);

  final EquipmentData _self;
  final $Res Function(EquipmentData) _then;

/// Create a copy of EquipmentData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [EquipmentData].
extension EquipmentDataPatterns on EquipmentData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EquipmentData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EquipmentData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EquipmentData value)  $default,){
final _that = this;
switch (_that) {
case _EquipmentData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EquipmentData value)?  $default,){
final _that = this;
switch (_that) {
case _EquipmentData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EquipmentData() when $default != null:
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name)  $default,) {final _that = this;
switch (_that) {
case _EquipmentData():
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name)?  $default,) {final _that = this;
switch (_that) {
case _EquipmentData() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EquipmentData implements EquipmentData {
   _EquipmentData({this.id = 0, this.name = ''});
  factory _EquipmentData.fromJson(Map<String, dynamic> json) => _$EquipmentDataFromJson(json);

@override@JsonKey() final  int id;
@override@JsonKey() final  String name;

/// Create a copy of EquipmentData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EquipmentDataCopyWith<_EquipmentData> get copyWith => __$EquipmentDataCopyWithImpl<_EquipmentData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EquipmentDataToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EquipmentData&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'EquipmentData(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$EquipmentDataCopyWith<$Res> implements $EquipmentDataCopyWith<$Res> {
  factory _$EquipmentDataCopyWith(_EquipmentData value, $Res Function(_EquipmentData) _then) = __$EquipmentDataCopyWithImpl;
@override @useResult
$Res call({
 int id, String name
});




}
/// @nodoc
class __$EquipmentDataCopyWithImpl<$Res>
    implements _$EquipmentDataCopyWith<$Res> {
  __$EquipmentDataCopyWithImpl(this._self, this._then);

  final _EquipmentData _self;
  final $Res Function(_EquipmentData) _then;

/// Create a copy of EquipmentData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(_EquipmentData(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
