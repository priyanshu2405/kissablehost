// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'equipment_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EquipmentRequestSend {

 List<EquipmentRequestItem> get items;
/// Create a copy of EquipmentRequestSend
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EquipmentRequestSendCopyWith<EquipmentRequestSend> get copyWith => _$EquipmentRequestSendCopyWithImpl<EquipmentRequestSend>(this as EquipmentRequestSend, _$identity);

  /// Serializes this EquipmentRequestSend to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EquipmentRequestSend&&const DeepCollectionEquality().equals(other.items, items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items));

@override
String toString() {
  return 'EquipmentRequestSend(items: $items)';
}


}

/// @nodoc
abstract mixin class $EquipmentRequestSendCopyWith<$Res>  {
  factory $EquipmentRequestSendCopyWith(EquipmentRequestSend value, $Res Function(EquipmentRequestSend) _then) = _$EquipmentRequestSendCopyWithImpl;
@useResult
$Res call({
 List<EquipmentRequestItem> items
});




}
/// @nodoc
class _$EquipmentRequestSendCopyWithImpl<$Res>
    implements $EquipmentRequestSendCopyWith<$Res> {
  _$EquipmentRequestSendCopyWithImpl(this._self, this._then);

  final EquipmentRequestSend _self;
  final $Res Function(EquipmentRequestSend) _then;

/// Create a copy of EquipmentRequestSend
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,}) {
  return _then(_self.copyWith(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<EquipmentRequestItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [EquipmentRequestSend].
extension EquipmentRequestSendPatterns on EquipmentRequestSend {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EquipmentRequestSend value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EquipmentRequestSend() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EquipmentRequestSend value)  $default,){
final _that = this;
switch (_that) {
case _EquipmentRequestSend():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EquipmentRequestSend value)?  $default,){
final _that = this;
switch (_that) {
case _EquipmentRequestSend() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<EquipmentRequestItem> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EquipmentRequestSend() when $default != null:
return $default(_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<EquipmentRequestItem> items)  $default,) {final _that = this;
switch (_that) {
case _EquipmentRequestSend():
return $default(_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<EquipmentRequestItem> items)?  $default,) {final _that = this;
switch (_that) {
case _EquipmentRequestSend() when $default != null:
return $default(_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EquipmentRequestSend implements EquipmentRequestSend {
   _EquipmentRequestSend({required final  List<EquipmentRequestItem> items}): _items = items;
  factory _EquipmentRequestSend.fromJson(Map<String, dynamic> json) => _$EquipmentRequestSendFromJson(json);

 final  List<EquipmentRequestItem> _items;
@override List<EquipmentRequestItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of EquipmentRequestSend
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EquipmentRequestSendCopyWith<_EquipmentRequestSend> get copyWith => __$EquipmentRequestSendCopyWithImpl<_EquipmentRequestSend>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EquipmentRequestSendToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EquipmentRequestSend&&const DeepCollectionEquality().equals(other._items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'EquipmentRequestSend(items: $items)';
}


}

/// @nodoc
abstract mixin class _$EquipmentRequestSendCopyWith<$Res> implements $EquipmentRequestSendCopyWith<$Res> {
  factory _$EquipmentRequestSendCopyWith(_EquipmentRequestSend value, $Res Function(_EquipmentRequestSend) _then) = __$EquipmentRequestSendCopyWithImpl;
@override @useResult
$Res call({
 List<EquipmentRequestItem> items
});




}
/// @nodoc
class __$EquipmentRequestSendCopyWithImpl<$Res>
    implements _$EquipmentRequestSendCopyWith<$Res> {
  __$EquipmentRequestSendCopyWithImpl(this._self, this._then);

  final _EquipmentRequestSend _self;
  final $Res Function(_EquipmentRequestSend) _then;

/// Create a copy of EquipmentRequestSend
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,}) {
  return _then(_EquipmentRequestSend(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<EquipmentRequestItem>,
  ));
}


}


/// @nodoc
mixin _$EquipmentRequestItem {

 int get equipment_id; int get quantity;
/// Create a copy of EquipmentRequestItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EquipmentRequestItemCopyWith<EquipmentRequestItem> get copyWith => _$EquipmentRequestItemCopyWithImpl<EquipmentRequestItem>(this as EquipmentRequestItem, _$identity);

  /// Serializes this EquipmentRequestItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EquipmentRequestItem&&(identical(other.equipment_id, equipment_id) || other.equipment_id == equipment_id)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,equipment_id,quantity);

@override
String toString() {
  return 'EquipmentRequestItem(equipment_id: $equipment_id, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class $EquipmentRequestItemCopyWith<$Res>  {
  factory $EquipmentRequestItemCopyWith(EquipmentRequestItem value, $Res Function(EquipmentRequestItem) _then) = _$EquipmentRequestItemCopyWithImpl;
@useResult
$Res call({
 int equipment_id, int quantity
});




}
/// @nodoc
class _$EquipmentRequestItemCopyWithImpl<$Res>
    implements $EquipmentRequestItemCopyWith<$Res> {
  _$EquipmentRequestItemCopyWithImpl(this._self, this._then);

  final EquipmentRequestItem _self;
  final $Res Function(EquipmentRequestItem) _then;

/// Create a copy of EquipmentRequestItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? equipment_id = null,Object? quantity = null,}) {
  return _then(_self.copyWith(
equipment_id: null == equipment_id ? _self.equipment_id : equipment_id // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [EquipmentRequestItem].
extension EquipmentRequestItemPatterns on EquipmentRequestItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EquipmentRequestItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EquipmentRequestItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EquipmentRequestItem value)  $default,){
final _that = this;
switch (_that) {
case _EquipmentRequestItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EquipmentRequestItem value)?  $default,){
final _that = this;
switch (_that) {
case _EquipmentRequestItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int equipment_id,  int quantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EquipmentRequestItem() when $default != null:
return $default(_that.equipment_id,_that.quantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int equipment_id,  int quantity)  $default,) {final _that = this;
switch (_that) {
case _EquipmentRequestItem():
return $default(_that.equipment_id,_that.quantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int equipment_id,  int quantity)?  $default,) {final _that = this;
switch (_that) {
case _EquipmentRequestItem() when $default != null:
return $default(_that.equipment_id,_that.quantity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EquipmentRequestItem implements EquipmentRequestItem {
   _EquipmentRequestItem({required this.equipment_id, required this.quantity});
  factory _EquipmentRequestItem.fromJson(Map<String, dynamic> json) => _$EquipmentRequestItemFromJson(json);

@override final  int equipment_id;
@override final  int quantity;

/// Create a copy of EquipmentRequestItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EquipmentRequestItemCopyWith<_EquipmentRequestItem> get copyWith => __$EquipmentRequestItemCopyWithImpl<_EquipmentRequestItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EquipmentRequestItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EquipmentRequestItem&&(identical(other.equipment_id, equipment_id) || other.equipment_id == equipment_id)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,equipment_id,quantity);

@override
String toString() {
  return 'EquipmentRequestItem(equipment_id: $equipment_id, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class _$EquipmentRequestItemCopyWith<$Res> implements $EquipmentRequestItemCopyWith<$Res> {
  factory _$EquipmentRequestItemCopyWith(_EquipmentRequestItem value, $Res Function(_EquipmentRequestItem) _then) = __$EquipmentRequestItemCopyWithImpl;
@override @useResult
$Res call({
 int equipment_id, int quantity
});




}
/// @nodoc
class __$EquipmentRequestItemCopyWithImpl<$Res>
    implements _$EquipmentRequestItemCopyWith<$Res> {
  __$EquipmentRequestItemCopyWithImpl(this._self, this._then);

  final _EquipmentRequestItem _self;
  final $Res Function(_EquipmentRequestItem) _then;

/// Create a copy of EquipmentRequestItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? equipment_id = null,Object? quantity = null,}) {
  return _then(_EquipmentRequestItem(
equipment_id: null == equipment_id ? _self.equipment_id : equipment_id // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$EquipmentRequestResponse {

 int get status_code; bool get status; String get message; dynamic get data;
/// Create a copy of EquipmentRequestResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EquipmentRequestResponseCopyWith<EquipmentRequestResponse> get copyWith => _$EquipmentRequestResponseCopyWithImpl<EquipmentRequestResponse>(this as EquipmentRequestResponse, _$identity);

  /// Serializes this EquipmentRequestResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EquipmentRequestResponse&&(identical(other.status_code, status_code) || other.status_code == status_code)&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.data, data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status_code,status,message,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'EquipmentRequestResponse(status_code: $status_code, status: $status, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class $EquipmentRequestResponseCopyWith<$Res>  {
  factory $EquipmentRequestResponseCopyWith(EquipmentRequestResponse value, $Res Function(EquipmentRequestResponse) _then) = _$EquipmentRequestResponseCopyWithImpl;
@useResult
$Res call({
 int status_code, bool status, String message, dynamic data
});




}
/// @nodoc
class _$EquipmentRequestResponseCopyWithImpl<$Res>
    implements $EquipmentRequestResponseCopyWith<$Res> {
  _$EquipmentRequestResponseCopyWithImpl(this._self, this._then);

  final EquipmentRequestResponse _self;
  final $Res Function(EquipmentRequestResponse) _then;

/// Create a copy of EquipmentRequestResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status_code = null,Object? status = null,Object? message = null,Object? data = freezed,}) {
  return _then(_self.copyWith(
status_code: null == status_code ? _self.status_code : status_code // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}

}


/// Adds pattern-matching-related methods to [EquipmentRequestResponse].
extension EquipmentRequestResponsePatterns on EquipmentRequestResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EquipmentRequestResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EquipmentRequestResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EquipmentRequestResponse value)  $default,){
final _that = this;
switch (_that) {
case _EquipmentRequestResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EquipmentRequestResponse value)?  $default,){
final _that = this;
switch (_that) {
case _EquipmentRequestResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int status_code,  bool status,  String message,  dynamic data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EquipmentRequestResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int status_code,  bool status,  String message,  dynamic data)  $default,) {final _that = this;
switch (_that) {
case _EquipmentRequestResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int status_code,  bool status,  String message,  dynamic data)?  $default,) {final _that = this;
switch (_that) {
case _EquipmentRequestResponse() when $default != null:
return $default(_that.status_code,_that.status,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EquipmentRequestResponse implements EquipmentRequestResponse {
   _EquipmentRequestResponse({this.status_code = 0, this.status = false, this.message = '', this.data});
  factory _EquipmentRequestResponse.fromJson(Map<String, dynamic> json) => _$EquipmentRequestResponseFromJson(json);

@override@JsonKey() final  int status_code;
@override@JsonKey() final  bool status;
@override@JsonKey() final  String message;
@override final  dynamic data;

/// Create a copy of EquipmentRequestResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EquipmentRequestResponseCopyWith<_EquipmentRequestResponse> get copyWith => __$EquipmentRequestResponseCopyWithImpl<_EquipmentRequestResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EquipmentRequestResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EquipmentRequestResponse&&(identical(other.status_code, status_code) || other.status_code == status_code)&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.data, data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status_code,status,message,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'EquipmentRequestResponse(status_code: $status_code, status: $status, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$EquipmentRequestResponseCopyWith<$Res> implements $EquipmentRequestResponseCopyWith<$Res> {
  factory _$EquipmentRequestResponseCopyWith(_EquipmentRequestResponse value, $Res Function(_EquipmentRequestResponse) _then) = __$EquipmentRequestResponseCopyWithImpl;
@override @useResult
$Res call({
 int status_code, bool status, String message, dynamic data
});




}
/// @nodoc
class __$EquipmentRequestResponseCopyWithImpl<$Res>
    implements _$EquipmentRequestResponseCopyWith<$Res> {
  __$EquipmentRequestResponseCopyWithImpl(this._self, this._then);

  final _EquipmentRequestResponse _self;
  final $Res Function(_EquipmentRequestResponse) _then;

/// Create a copy of EquipmentRequestResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status_code = null,Object? status = null,Object? message = null,Object? data = freezed,}) {
  return _then(_EquipmentRequestResponse(
status_code: null == status_code ? _self.status_code : status_code // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}


}

// dart format on
