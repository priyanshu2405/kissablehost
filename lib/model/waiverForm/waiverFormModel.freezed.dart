// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'waiverFormModel.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WaiverFormResponse {

 bool get status; String get message; WaiverFormData? get data;
/// Create a copy of WaiverFormResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaiverFormResponseCopyWith<WaiverFormResponse> get copyWith => _$WaiverFormResponseCopyWithImpl<WaiverFormResponse>(this as WaiverFormResponse, _$identity);

  /// Serializes this WaiverFormResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaiverFormResponse&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status,message,data);

@override
String toString() {
  return 'WaiverFormResponse(status: $status, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class $WaiverFormResponseCopyWith<$Res>  {
  factory $WaiverFormResponseCopyWith(WaiverFormResponse value, $Res Function(WaiverFormResponse) _then) = _$WaiverFormResponseCopyWithImpl;
@useResult
$Res call({
 bool status, String message, WaiverFormData? data
});


$WaiverFormDataCopyWith<$Res>? get data;

}
/// @nodoc
class _$WaiverFormResponseCopyWithImpl<$Res>
    implements $WaiverFormResponseCopyWith<$Res> {
  _$WaiverFormResponseCopyWithImpl(this._self, this._then);

  final WaiverFormResponse _self;
  final $Res Function(WaiverFormResponse) _then;

/// Create a copy of WaiverFormResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? message = null,Object? data = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as WaiverFormData?,
  ));
}
/// Create a copy of WaiverFormResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WaiverFormDataCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $WaiverFormDataCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [WaiverFormResponse].
extension WaiverFormResponsePatterns on WaiverFormResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WaiverFormResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WaiverFormResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WaiverFormResponse value)  $default,){
final _that = this;
switch (_that) {
case _WaiverFormResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WaiverFormResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WaiverFormResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool status,  String message,  WaiverFormData? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WaiverFormResponse() when $default != null:
return $default(_that.status,_that.message,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool status,  String message,  WaiverFormData? data)  $default,) {final _that = this;
switch (_that) {
case _WaiverFormResponse():
return $default(_that.status,_that.message,_that.data);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool status,  String message,  WaiverFormData? data)?  $default,) {final _that = this;
switch (_that) {
case _WaiverFormResponse() when $default != null:
return $default(_that.status,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WaiverFormResponse implements WaiverFormResponse {
   _WaiverFormResponse({this.status = false, this.message = '', this.data});
  factory _WaiverFormResponse.fromJson(Map<String, dynamic> json) => _$WaiverFormResponseFromJson(json);

@override@JsonKey() final  bool status;
@override@JsonKey() final  String message;
@override final  WaiverFormData? data;

/// Create a copy of WaiverFormResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WaiverFormResponseCopyWith<_WaiverFormResponse> get copyWith => __$WaiverFormResponseCopyWithImpl<_WaiverFormResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WaiverFormResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WaiverFormResponse&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status,message,data);

@override
String toString() {
  return 'WaiverFormResponse(status: $status, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$WaiverFormResponseCopyWith<$Res> implements $WaiverFormResponseCopyWith<$Res> {
  factory _$WaiverFormResponseCopyWith(_WaiverFormResponse value, $Res Function(_WaiverFormResponse) _then) = __$WaiverFormResponseCopyWithImpl;
@override @useResult
$Res call({
 bool status, String message, WaiverFormData? data
});


@override $WaiverFormDataCopyWith<$Res>? get data;

}
/// @nodoc
class __$WaiverFormResponseCopyWithImpl<$Res>
    implements _$WaiverFormResponseCopyWith<$Res> {
  __$WaiverFormResponseCopyWithImpl(this._self, this._then);

  final _WaiverFormResponse _self;
  final $Res Function(_WaiverFormResponse) _then;

/// Create a copy of WaiverFormResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? message = null,Object? data = freezed,}) {
  return _then(_WaiverFormResponse(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as WaiverFormData?,
  ));
}

/// Create a copy of WaiverFormResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WaiverFormDataCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $WaiverFormDataCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$WaiverFormData {

 int get id; String? get your_name; String? get city; String? get phone_no; String? get pet_name; int? get age; String? get breed; String? get health; String? get email; String? get date; String? get signature; String? get url;
/// Create a copy of WaiverFormData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaiverFormDataCopyWith<WaiverFormData> get copyWith => _$WaiverFormDataCopyWithImpl<WaiverFormData>(this as WaiverFormData, _$identity);

  /// Serializes this WaiverFormData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaiverFormData&&(identical(other.id, id) || other.id == id)&&(identical(other.your_name, your_name) || other.your_name == your_name)&&(identical(other.city, city) || other.city == city)&&(identical(other.phone_no, phone_no) || other.phone_no == phone_no)&&(identical(other.pet_name, pet_name) || other.pet_name == pet_name)&&(identical(other.age, age) || other.age == age)&&(identical(other.breed, breed) || other.breed == breed)&&(identical(other.health, health) || other.health == health)&&(identical(other.email, email) || other.email == email)&&(identical(other.date, date) || other.date == date)&&(identical(other.signature, signature) || other.signature == signature)&&(identical(other.url, url) || other.url == url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,your_name,city,phone_no,pet_name,age,breed,health,email,date,signature,url);

@override
String toString() {
  return 'WaiverFormData(id: $id, your_name: $your_name, city: $city, phone_no: $phone_no, pet_name: $pet_name, age: $age, breed: $breed, health: $health, email: $email, date: $date, signature: $signature, url: $url)';
}


}

/// @nodoc
abstract mixin class $WaiverFormDataCopyWith<$Res>  {
  factory $WaiverFormDataCopyWith(WaiverFormData value, $Res Function(WaiverFormData) _then) = _$WaiverFormDataCopyWithImpl;
@useResult
$Res call({
 int id, String? your_name, String? city, String? phone_no, String? pet_name, int? age, String? breed, String? health, String? email, String? date, String? signature, String? url
});




}
/// @nodoc
class _$WaiverFormDataCopyWithImpl<$Res>
    implements $WaiverFormDataCopyWith<$Res> {
  _$WaiverFormDataCopyWithImpl(this._self, this._then);

  final WaiverFormData _self;
  final $Res Function(WaiverFormData) _then;

/// Create a copy of WaiverFormData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? your_name = freezed,Object? city = freezed,Object? phone_no = freezed,Object? pet_name = freezed,Object? age = freezed,Object? breed = freezed,Object? health = freezed,Object? email = freezed,Object? date = freezed,Object? signature = freezed,Object? url = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,your_name: freezed == your_name ? _self.your_name : your_name // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,phone_no: freezed == phone_no ? _self.phone_no : phone_no // ignore: cast_nullable_to_non_nullable
as String?,pet_name: freezed == pet_name ? _self.pet_name : pet_name // ignore: cast_nullable_to_non_nullable
as String?,age: freezed == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as int?,breed: freezed == breed ? _self.breed : breed // ignore: cast_nullable_to_non_nullable
as String?,health: freezed == health ? _self.health : health // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,signature: freezed == signature ? _self.signature : signature // ignore: cast_nullable_to_non_nullable
as String?,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WaiverFormData].
extension WaiverFormDataPatterns on WaiverFormData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WaiverFormData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WaiverFormData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WaiverFormData value)  $default,){
final _that = this;
switch (_that) {
case _WaiverFormData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WaiverFormData value)?  $default,){
final _that = this;
switch (_that) {
case _WaiverFormData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String? your_name,  String? city,  String? phone_no,  String? pet_name,  int? age,  String? breed,  String? health,  String? email,  String? date,  String? signature,  String? url)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WaiverFormData() when $default != null:
return $default(_that.id,_that.your_name,_that.city,_that.phone_no,_that.pet_name,_that.age,_that.breed,_that.health,_that.email,_that.date,_that.signature,_that.url);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String? your_name,  String? city,  String? phone_no,  String? pet_name,  int? age,  String? breed,  String? health,  String? email,  String? date,  String? signature,  String? url)  $default,) {final _that = this;
switch (_that) {
case _WaiverFormData():
return $default(_that.id,_that.your_name,_that.city,_that.phone_no,_that.pet_name,_that.age,_that.breed,_that.health,_that.email,_that.date,_that.signature,_that.url);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String? your_name,  String? city,  String? phone_no,  String? pet_name,  int? age,  String? breed,  String? health,  String? email,  String? date,  String? signature,  String? url)?  $default,) {final _that = this;
switch (_that) {
case _WaiverFormData() when $default != null:
return $default(_that.id,_that.your_name,_that.city,_that.phone_no,_that.pet_name,_that.age,_that.breed,_that.health,_that.email,_that.date,_that.signature,_that.url);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WaiverFormData implements WaiverFormData {
   _WaiverFormData({this.id = 0, this.your_name = '', this.city = '', this.phone_no = '', this.pet_name = '', this.age = 0, this.breed = '', this.health = '', this.email = '', this.date = '', this.signature = '', this.url = ''});
  factory _WaiverFormData.fromJson(Map<String, dynamic> json) => _$WaiverFormDataFromJson(json);

@override@JsonKey() final  int id;
@override@JsonKey() final  String? your_name;
@override@JsonKey() final  String? city;
@override@JsonKey() final  String? phone_no;
@override@JsonKey() final  String? pet_name;
@override@JsonKey() final  int? age;
@override@JsonKey() final  String? breed;
@override@JsonKey() final  String? health;
@override@JsonKey() final  String? email;
@override@JsonKey() final  String? date;
@override@JsonKey() final  String? signature;
@override@JsonKey() final  String? url;

/// Create a copy of WaiverFormData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WaiverFormDataCopyWith<_WaiverFormData> get copyWith => __$WaiverFormDataCopyWithImpl<_WaiverFormData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WaiverFormDataToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WaiverFormData&&(identical(other.id, id) || other.id == id)&&(identical(other.your_name, your_name) || other.your_name == your_name)&&(identical(other.city, city) || other.city == city)&&(identical(other.phone_no, phone_no) || other.phone_no == phone_no)&&(identical(other.pet_name, pet_name) || other.pet_name == pet_name)&&(identical(other.age, age) || other.age == age)&&(identical(other.breed, breed) || other.breed == breed)&&(identical(other.health, health) || other.health == health)&&(identical(other.email, email) || other.email == email)&&(identical(other.date, date) || other.date == date)&&(identical(other.signature, signature) || other.signature == signature)&&(identical(other.url, url) || other.url == url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,your_name,city,phone_no,pet_name,age,breed,health,email,date,signature,url);

@override
String toString() {
  return 'WaiverFormData(id: $id, your_name: $your_name, city: $city, phone_no: $phone_no, pet_name: $pet_name, age: $age, breed: $breed, health: $health, email: $email, date: $date, signature: $signature, url: $url)';
}


}

/// @nodoc
abstract mixin class _$WaiverFormDataCopyWith<$Res> implements $WaiverFormDataCopyWith<$Res> {
  factory _$WaiverFormDataCopyWith(_WaiverFormData value, $Res Function(_WaiverFormData) _then) = __$WaiverFormDataCopyWithImpl;
@override @useResult
$Res call({
 int id, String? your_name, String? city, String? phone_no, String? pet_name, int? age, String? breed, String? health, String? email, String? date, String? signature, String? url
});




}
/// @nodoc
class __$WaiverFormDataCopyWithImpl<$Res>
    implements _$WaiverFormDataCopyWith<$Res> {
  __$WaiverFormDataCopyWithImpl(this._self, this._then);

  final _WaiverFormData _self;
  final $Res Function(_WaiverFormData) _then;

/// Create a copy of WaiverFormData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? your_name = freezed,Object? city = freezed,Object? phone_no = freezed,Object? pet_name = freezed,Object? age = freezed,Object? breed = freezed,Object? health = freezed,Object? email = freezed,Object? date = freezed,Object? signature = freezed,Object? url = freezed,}) {
  return _then(_WaiverFormData(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,your_name: freezed == your_name ? _self.your_name : your_name // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,phone_no: freezed == phone_no ? _self.phone_no : phone_no // ignore: cast_nullable_to_non_nullable
as String?,pet_name: freezed == pet_name ? _self.pet_name : pet_name // ignore: cast_nullable_to_non_nullable
as String?,age: freezed == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as int?,breed: freezed == breed ? _self.breed : breed // ignore: cast_nullable_to_non_nullable
as String?,health: freezed == health ? _self.health : health // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,signature: freezed == signature ? _self.signature : signature // ignore: cast_nullable_to_non_nullable
as String?,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
