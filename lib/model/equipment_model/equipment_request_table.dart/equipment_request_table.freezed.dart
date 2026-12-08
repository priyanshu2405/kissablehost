// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'equipment_request_table.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EquipmentRequestDetailsResponse {

 int get status_code; bool get status; String get message; EquipmentRequestDetailsData? get data;
/// Create a copy of EquipmentRequestDetailsResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EquipmentRequestDetailsResponseCopyWith<EquipmentRequestDetailsResponse> get copyWith => _$EquipmentRequestDetailsResponseCopyWithImpl<EquipmentRequestDetailsResponse>(this as EquipmentRequestDetailsResponse, _$identity);

  /// Serializes this EquipmentRequestDetailsResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EquipmentRequestDetailsResponse&&(identical(other.status_code, status_code) || other.status_code == status_code)&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status_code,status,message,data);

@override
String toString() {
  return 'EquipmentRequestDetailsResponse(status_code: $status_code, status: $status, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class $EquipmentRequestDetailsResponseCopyWith<$Res>  {
  factory $EquipmentRequestDetailsResponseCopyWith(EquipmentRequestDetailsResponse value, $Res Function(EquipmentRequestDetailsResponse) _then) = _$EquipmentRequestDetailsResponseCopyWithImpl;
@useResult
$Res call({
 int status_code, bool status, String message, EquipmentRequestDetailsData? data
});


$EquipmentRequestDetailsDataCopyWith<$Res>? get data;

}
/// @nodoc
class _$EquipmentRequestDetailsResponseCopyWithImpl<$Res>
    implements $EquipmentRequestDetailsResponseCopyWith<$Res> {
  _$EquipmentRequestDetailsResponseCopyWithImpl(this._self, this._then);

  final EquipmentRequestDetailsResponse _self;
  final $Res Function(EquipmentRequestDetailsResponse) _then;

/// Create a copy of EquipmentRequestDetailsResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status_code = null,Object? status = null,Object? message = null,Object? data = freezed,}) {
  return _then(_self.copyWith(
status_code: null == status_code ? _self.status_code : status_code // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as EquipmentRequestDetailsData?,
  ));
}
/// Create a copy of EquipmentRequestDetailsResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EquipmentRequestDetailsDataCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $EquipmentRequestDetailsDataCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [EquipmentRequestDetailsResponse].
extension EquipmentRequestDetailsResponsePatterns on EquipmentRequestDetailsResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EquipmentRequestDetailsResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EquipmentRequestDetailsResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EquipmentRequestDetailsResponse value)  $default,){
final _that = this;
switch (_that) {
case _EquipmentRequestDetailsResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EquipmentRequestDetailsResponse value)?  $default,){
final _that = this;
switch (_that) {
case _EquipmentRequestDetailsResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int status_code,  bool status,  String message,  EquipmentRequestDetailsData? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EquipmentRequestDetailsResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int status_code,  bool status,  String message,  EquipmentRequestDetailsData? data)  $default,) {final _that = this;
switch (_that) {
case _EquipmentRequestDetailsResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int status_code,  bool status,  String message,  EquipmentRequestDetailsData? data)?  $default,) {final _that = this;
switch (_that) {
case _EquipmentRequestDetailsResponse() when $default != null:
return $default(_that.status_code,_that.status,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EquipmentRequestDetailsResponse implements EquipmentRequestDetailsResponse {
   _EquipmentRequestDetailsResponse({this.status_code = 0, this.status = false, this.message = '', this.data});
  factory _EquipmentRequestDetailsResponse.fromJson(Map<String, dynamic> json) => _$EquipmentRequestDetailsResponseFromJson(json);

@override@JsonKey() final  int status_code;
@override@JsonKey() final  bool status;
@override@JsonKey() final  String message;
@override final  EquipmentRequestDetailsData? data;

/// Create a copy of EquipmentRequestDetailsResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EquipmentRequestDetailsResponseCopyWith<_EquipmentRequestDetailsResponse> get copyWith => __$EquipmentRequestDetailsResponseCopyWithImpl<_EquipmentRequestDetailsResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EquipmentRequestDetailsResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EquipmentRequestDetailsResponse&&(identical(other.status_code, status_code) || other.status_code == status_code)&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status_code,status,message,data);

@override
String toString() {
  return 'EquipmentRequestDetailsResponse(status_code: $status_code, status: $status, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$EquipmentRequestDetailsResponseCopyWith<$Res> implements $EquipmentRequestDetailsResponseCopyWith<$Res> {
  factory _$EquipmentRequestDetailsResponseCopyWith(_EquipmentRequestDetailsResponse value, $Res Function(_EquipmentRequestDetailsResponse) _then) = __$EquipmentRequestDetailsResponseCopyWithImpl;
@override @useResult
$Res call({
 int status_code, bool status, String message, EquipmentRequestDetailsData? data
});


@override $EquipmentRequestDetailsDataCopyWith<$Res>? get data;

}
/// @nodoc
class __$EquipmentRequestDetailsResponseCopyWithImpl<$Res>
    implements _$EquipmentRequestDetailsResponseCopyWith<$Res> {
  __$EquipmentRequestDetailsResponseCopyWithImpl(this._self, this._then);

  final _EquipmentRequestDetailsResponse _self;
  final $Res Function(_EquipmentRequestDetailsResponse) _then;

/// Create a copy of EquipmentRequestDetailsResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status_code = null,Object? status = null,Object? message = null,Object? data = freezed,}) {
  return _then(_EquipmentRequestDetailsResponse(
status_code: null == status_code ? _self.status_code : status_code // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as EquipmentRequestDetailsData?,
  ));
}

/// Create a copy of EquipmentRequestDetailsResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EquipmentRequestDetailsDataCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $EquipmentRequestDetailsDataCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$EquipmentRequestDetailsData {

 String get unique_id; List<EquipmentItem> get items;
/// Create a copy of EquipmentRequestDetailsData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EquipmentRequestDetailsDataCopyWith<EquipmentRequestDetailsData> get copyWith => _$EquipmentRequestDetailsDataCopyWithImpl<EquipmentRequestDetailsData>(this as EquipmentRequestDetailsData, _$identity);

  /// Serializes this EquipmentRequestDetailsData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EquipmentRequestDetailsData&&(identical(other.unique_id, unique_id) || other.unique_id == unique_id)&&const DeepCollectionEquality().equals(other.items, items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,unique_id,const DeepCollectionEquality().hash(items));

@override
String toString() {
  return 'EquipmentRequestDetailsData(unique_id: $unique_id, items: $items)';
}


}

/// @nodoc
abstract mixin class $EquipmentRequestDetailsDataCopyWith<$Res>  {
  factory $EquipmentRequestDetailsDataCopyWith(EquipmentRequestDetailsData value, $Res Function(EquipmentRequestDetailsData) _then) = _$EquipmentRequestDetailsDataCopyWithImpl;
@useResult
$Res call({
 String unique_id, List<EquipmentItem> items
});




}
/// @nodoc
class _$EquipmentRequestDetailsDataCopyWithImpl<$Res>
    implements $EquipmentRequestDetailsDataCopyWith<$Res> {
  _$EquipmentRequestDetailsDataCopyWithImpl(this._self, this._then);

  final EquipmentRequestDetailsData _self;
  final $Res Function(EquipmentRequestDetailsData) _then;

/// Create a copy of EquipmentRequestDetailsData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? unique_id = null,Object? items = null,}) {
  return _then(_self.copyWith(
unique_id: null == unique_id ? _self.unique_id : unique_id // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<EquipmentItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [EquipmentRequestDetailsData].
extension EquipmentRequestDetailsDataPatterns on EquipmentRequestDetailsData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EquipmentRequestDetailsData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EquipmentRequestDetailsData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EquipmentRequestDetailsData value)  $default,){
final _that = this;
switch (_that) {
case _EquipmentRequestDetailsData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EquipmentRequestDetailsData value)?  $default,){
final _that = this;
switch (_that) {
case _EquipmentRequestDetailsData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String unique_id,  List<EquipmentItem> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EquipmentRequestDetailsData() when $default != null:
return $default(_that.unique_id,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String unique_id,  List<EquipmentItem> items)  $default,) {final _that = this;
switch (_that) {
case _EquipmentRequestDetailsData():
return $default(_that.unique_id,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String unique_id,  List<EquipmentItem> items)?  $default,) {final _that = this;
switch (_that) {
case _EquipmentRequestDetailsData() when $default != null:
return $default(_that.unique_id,_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EquipmentRequestDetailsData implements EquipmentRequestDetailsData {
   _EquipmentRequestDetailsData({required this.unique_id, required final  List<EquipmentItem> items}): _items = items;
  factory _EquipmentRequestDetailsData.fromJson(Map<String, dynamic> json) => _$EquipmentRequestDetailsDataFromJson(json);

@override final  String unique_id;
 final  List<EquipmentItem> _items;
@override List<EquipmentItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of EquipmentRequestDetailsData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EquipmentRequestDetailsDataCopyWith<_EquipmentRequestDetailsData> get copyWith => __$EquipmentRequestDetailsDataCopyWithImpl<_EquipmentRequestDetailsData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EquipmentRequestDetailsDataToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EquipmentRequestDetailsData&&(identical(other.unique_id, unique_id) || other.unique_id == unique_id)&&const DeepCollectionEquality().equals(other._items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,unique_id,const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'EquipmentRequestDetailsData(unique_id: $unique_id, items: $items)';
}


}

/// @nodoc
abstract mixin class _$EquipmentRequestDetailsDataCopyWith<$Res> implements $EquipmentRequestDetailsDataCopyWith<$Res> {
  factory _$EquipmentRequestDetailsDataCopyWith(_EquipmentRequestDetailsData value, $Res Function(_EquipmentRequestDetailsData) _then) = __$EquipmentRequestDetailsDataCopyWithImpl;
@override @useResult
$Res call({
 String unique_id, List<EquipmentItem> items
});




}
/// @nodoc
class __$EquipmentRequestDetailsDataCopyWithImpl<$Res>
    implements _$EquipmentRequestDetailsDataCopyWith<$Res> {
  __$EquipmentRequestDetailsDataCopyWithImpl(this._self, this._then);

  final _EquipmentRequestDetailsData _self;
  final $Res Function(_EquipmentRequestDetailsData) _then;

/// Create a copy of EquipmentRequestDetailsData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? unique_id = null,Object? items = null,}) {
  return _then(_EquipmentRequestDetailsData(
unique_id: null == unique_id ? _self.unique_id : unique_id // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<EquipmentItem>,
  ));
}


}


/// @nodoc
mixin _$EquipmentItem {

 int get id; String get name; int get quantity; int get quantity_approved;
/// Create a copy of EquipmentItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EquipmentItemCopyWith<EquipmentItem> get copyWith => _$EquipmentItemCopyWithImpl<EquipmentItem>(this as EquipmentItem, _$identity);

  /// Serializes this EquipmentItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EquipmentItem&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.quantity_approved, quantity_approved) || other.quantity_approved == quantity_approved));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,quantity,quantity_approved);

@override
String toString() {
  return 'EquipmentItem(id: $id, name: $name, quantity: $quantity, quantity_approved: $quantity_approved)';
}


}

/// @nodoc
abstract mixin class $EquipmentItemCopyWith<$Res>  {
  factory $EquipmentItemCopyWith(EquipmentItem value, $Res Function(EquipmentItem) _then) = _$EquipmentItemCopyWithImpl;
@useResult
$Res call({
 int id, String name, int quantity, int quantity_approved
});




}
/// @nodoc
class _$EquipmentItemCopyWithImpl<$Res>
    implements $EquipmentItemCopyWith<$Res> {
  _$EquipmentItemCopyWithImpl(this._self, this._then);

  final EquipmentItem _self;
  final $Res Function(EquipmentItem) _then;

/// Create a copy of EquipmentItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? quantity = null,Object? quantity_approved = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,quantity_approved: null == quantity_approved ? _self.quantity_approved : quantity_approved // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [EquipmentItem].
extension EquipmentItemPatterns on EquipmentItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EquipmentItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EquipmentItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EquipmentItem value)  $default,){
final _that = this;
switch (_that) {
case _EquipmentItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EquipmentItem value)?  $default,){
final _that = this;
switch (_that) {
case _EquipmentItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  int quantity,  int quantity_approved)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EquipmentItem() when $default != null:
return $default(_that.id,_that.name,_that.quantity,_that.quantity_approved);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  int quantity,  int quantity_approved)  $default,) {final _that = this;
switch (_that) {
case _EquipmentItem():
return $default(_that.id,_that.name,_that.quantity,_that.quantity_approved);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  int quantity,  int quantity_approved)?  $default,) {final _that = this;
switch (_that) {
case _EquipmentItem() when $default != null:
return $default(_that.id,_that.name,_that.quantity,_that.quantity_approved);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EquipmentItem implements EquipmentItem {
   _EquipmentItem({required this.id, required this.name, required this.quantity, required this.quantity_approved});
  factory _EquipmentItem.fromJson(Map<String, dynamic> json) => _$EquipmentItemFromJson(json);

@override final  int id;
@override final  String name;
@override final  int quantity;
@override final  int quantity_approved;

/// Create a copy of EquipmentItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EquipmentItemCopyWith<_EquipmentItem> get copyWith => __$EquipmentItemCopyWithImpl<_EquipmentItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EquipmentItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EquipmentItem&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.quantity_approved, quantity_approved) || other.quantity_approved == quantity_approved));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,quantity,quantity_approved);

@override
String toString() {
  return 'EquipmentItem(id: $id, name: $name, quantity: $quantity, quantity_approved: $quantity_approved)';
}


}

/// @nodoc
abstract mixin class _$EquipmentItemCopyWith<$Res> implements $EquipmentItemCopyWith<$Res> {
  factory _$EquipmentItemCopyWith(_EquipmentItem value, $Res Function(_EquipmentItem) _then) = __$EquipmentItemCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, int quantity, int quantity_approved
});




}
/// @nodoc
class __$EquipmentItemCopyWithImpl<$Res>
    implements _$EquipmentItemCopyWith<$Res> {
  __$EquipmentItemCopyWithImpl(this._self, this._then);

  final _EquipmentItem _self;
  final $Res Function(_EquipmentItem) _then;

/// Create a copy of EquipmentItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? quantity = null,Object? quantity_approved = null,}) {
  return _then(_EquipmentItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,quantity_approved: null == quantity_approved ? _self.quantity_approved : quantity_approved // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
