// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'contact_us_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ContactUsRequestBody {

 String get name; String get email; String get phone; String get message;
/// Create a copy of ContactUsRequestBody
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContactUsRequestBodyCopyWith<ContactUsRequestBody> get copyWith => _$ContactUsRequestBodyCopyWithImpl<ContactUsRequestBody>(this as ContactUsRequestBody, _$identity);

  /// Serializes this ContactUsRequestBody to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContactUsRequestBody&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,email,phone,message);

@override
String toString() {
  return 'ContactUsRequestBody(name: $name, email: $email, phone: $phone, message: $message)';
}


}

/// @nodoc
abstract mixin class $ContactUsRequestBodyCopyWith<$Res>  {
  factory $ContactUsRequestBodyCopyWith(ContactUsRequestBody value, $Res Function(ContactUsRequestBody) _then) = _$ContactUsRequestBodyCopyWithImpl;
@useResult
$Res call({
 String name, String email, String phone, String message
});




}
/// @nodoc
class _$ContactUsRequestBodyCopyWithImpl<$Res>
    implements $ContactUsRequestBodyCopyWith<$Res> {
  _$ContactUsRequestBodyCopyWithImpl(this._self, this._then);

  final ContactUsRequestBody _self;
  final $Res Function(ContactUsRequestBody) _then;

/// Create a copy of ContactUsRequestBody
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? email = null,Object? phone = null,Object? message = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ContactUsRequestBody].
extension ContactUsRequestBodyPatterns on ContactUsRequestBody {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContactUsRequestBody value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContactUsRequestBody() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContactUsRequestBody value)  $default,){
final _that = this;
switch (_that) {
case _ContactUsRequestBody():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContactUsRequestBody value)?  $default,){
final _that = this;
switch (_that) {
case _ContactUsRequestBody() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String email,  String phone,  String message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContactUsRequestBody() when $default != null:
return $default(_that.name,_that.email,_that.phone,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String email,  String phone,  String message)  $default,) {final _that = this;
switch (_that) {
case _ContactUsRequestBody():
return $default(_that.name,_that.email,_that.phone,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String email,  String phone,  String message)?  $default,) {final _that = this;
switch (_that) {
case _ContactUsRequestBody() when $default != null:
return $default(_that.name,_that.email,_that.phone,_that.message);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ContactUsRequestBody implements ContactUsRequestBody {
   _ContactUsRequestBody({required this.name, required this.email, required this.phone, required this.message});
  factory _ContactUsRequestBody.fromJson(Map<String, dynamic> json) => _$ContactUsRequestBodyFromJson(json);

@override final  String name;
@override final  String email;
@override final  String phone;
@override final  String message;

/// Create a copy of ContactUsRequestBody
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContactUsRequestBodyCopyWith<_ContactUsRequestBody> get copyWith => __$ContactUsRequestBodyCopyWithImpl<_ContactUsRequestBody>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ContactUsRequestBodyToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContactUsRequestBody&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,email,phone,message);

@override
String toString() {
  return 'ContactUsRequestBody(name: $name, email: $email, phone: $phone, message: $message)';
}


}

/// @nodoc
abstract mixin class _$ContactUsRequestBodyCopyWith<$Res> implements $ContactUsRequestBodyCopyWith<$Res> {
  factory _$ContactUsRequestBodyCopyWith(_ContactUsRequestBody value, $Res Function(_ContactUsRequestBody) _then) = __$ContactUsRequestBodyCopyWithImpl;
@override @useResult
$Res call({
 String name, String email, String phone, String message
});




}
/// @nodoc
class __$ContactUsRequestBodyCopyWithImpl<$Res>
    implements _$ContactUsRequestBodyCopyWith<$Res> {
  __$ContactUsRequestBodyCopyWithImpl(this._self, this._then);

  final _ContactUsRequestBody _self;
  final $Res Function(_ContactUsRequestBody) _then;

/// Create a copy of ContactUsRequestBody
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? email = null,Object? phone = null,Object? message = null,}) {
  return _then(_ContactUsRequestBody(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ContactUsResponse {

 int get statusCode; bool get status; String get message; List<dynamic> get data;
/// Create a copy of ContactUsResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContactUsResponseCopyWith<ContactUsResponse> get copyWith => _$ContactUsResponseCopyWithImpl<ContactUsResponse>(this as ContactUsResponse, _$identity);

  /// Serializes this ContactUsResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContactUsResponse&&(identical(other.statusCode, statusCode) || other.statusCode == statusCode)&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.data, data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,statusCode,status,message,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'ContactUsResponse(statusCode: $statusCode, status: $status, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class $ContactUsResponseCopyWith<$Res>  {
  factory $ContactUsResponseCopyWith(ContactUsResponse value, $Res Function(ContactUsResponse) _then) = _$ContactUsResponseCopyWithImpl;
@useResult
$Res call({
 int statusCode, bool status, String message, List<dynamic> data
});




}
/// @nodoc
class _$ContactUsResponseCopyWithImpl<$Res>
    implements $ContactUsResponseCopyWith<$Res> {
  _$ContactUsResponseCopyWithImpl(this._self, this._then);

  final ContactUsResponse _self;
  final $Res Function(ContactUsResponse) _then;

/// Create a copy of ContactUsResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? statusCode = null,Object? status = null,Object? message = null,Object? data = null,}) {
  return _then(_self.copyWith(
statusCode: null == statusCode ? _self.statusCode : statusCode // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [ContactUsResponse].
extension ContactUsResponsePatterns on ContactUsResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContactUsResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContactUsResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContactUsResponse value)  $default,){
final _that = this;
switch (_that) {
case _ContactUsResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContactUsResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ContactUsResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int statusCode,  bool status,  String message,  List<dynamic> data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContactUsResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int statusCode,  bool status,  String message,  List<dynamic> data)  $default,) {final _that = this;
switch (_that) {
case _ContactUsResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int statusCode,  bool status,  String message,  List<dynamic> data)?  $default,) {final _that = this;
switch (_that) {
case _ContactUsResponse() when $default != null:
return $default(_that.statusCode,_that.status,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ContactUsResponse implements ContactUsResponse {
   _ContactUsResponse({this.statusCode = 0, this.status = false, this.message = "", final  List<dynamic> data = const []}): _data = data;
  factory _ContactUsResponse.fromJson(Map<String, dynamic> json) => _$ContactUsResponseFromJson(json);

@override@JsonKey() final  int statusCode;
@override@JsonKey() final  bool status;
@override@JsonKey() final  String message;
 final  List<dynamic> _data;
@override@JsonKey() List<dynamic> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}


/// Create a copy of ContactUsResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContactUsResponseCopyWith<_ContactUsResponse> get copyWith => __$ContactUsResponseCopyWithImpl<_ContactUsResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ContactUsResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContactUsResponse&&(identical(other.statusCode, statusCode) || other.statusCode == statusCode)&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other._data, _data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,statusCode,status,message,const DeepCollectionEquality().hash(_data));

@override
String toString() {
  return 'ContactUsResponse(statusCode: $statusCode, status: $status, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$ContactUsResponseCopyWith<$Res> implements $ContactUsResponseCopyWith<$Res> {
  factory _$ContactUsResponseCopyWith(_ContactUsResponse value, $Res Function(_ContactUsResponse) _then) = __$ContactUsResponseCopyWithImpl;
@override @useResult
$Res call({
 int statusCode, bool status, String message, List<dynamic> data
});




}
/// @nodoc
class __$ContactUsResponseCopyWithImpl<$Res>
    implements _$ContactUsResponseCopyWith<$Res> {
  __$ContactUsResponseCopyWithImpl(this._self, this._then);

  final _ContactUsResponse _self;
  final $Res Function(_ContactUsResponse) _then;

/// Create a copy of ContactUsResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? statusCode = null,Object? status = null,Object? message = null,Object? data = null,}) {
  return _then(_ContactUsResponse(
statusCode: null == statusCode ? _self.statusCode : statusCode // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<dynamic>,
  ));
}


}

// dart format on
