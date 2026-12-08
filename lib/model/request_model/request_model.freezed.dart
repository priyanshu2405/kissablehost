// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NewRequestBody {

 String get type;
/// Create a copy of NewRequestBody
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NewRequestBodyCopyWith<NewRequestBody> get copyWith => _$NewRequestBodyCopyWithImpl<NewRequestBody>(this as NewRequestBody, _$identity);

  /// Serializes this NewRequestBody to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewRequestBody&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type);

@override
String toString() {
  return 'NewRequestBody(type: $type)';
}


}

/// @nodoc
abstract mixin class $NewRequestBodyCopyWith<$Res>  {
  factory $NewRequestBodyCopyWith(NewRequestBody value, $Res Function(NewRequestBody) _then) = _$NewRequestBodyCopyWithImpl;
@useResult
$Res call({
 String type
});




}
/// @nodoc
class _$NewRequestBodyCopyWithImpl<$Res>
    implements $NewRequestBodyCopyWith<$Res> {
  _$NewRequestBodyCopyWithImpl(this._self, this._then);

  final NewRequestBody _self;
  final $Res Function(NewRequestBody) _then;

/// Create a copy of NewRequestBody
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,}) {
  return _then(_self.copyWith(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [NewRequestBody].
extension NewRequestBodyPatterns on NewRequestBody {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NewRequestBody value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NewRequestBody() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NewRequestBody value)  $default,){
final _that = this;
switch (_that) {
case _NewRequestBody():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NewRequestBody value)?  $default,){
final _that = this;
switch (_that) {
case _NewRequestBody() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String type)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NewRequestBody() when $default != null:
return $default(_that.type);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String type)  $default,) {final _that = this;
switch (_that) {
case _NewRequestBody():
return $default(_that.type);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String type)?  $default,) {final _that = this;
switch (_that) {
case _NewRequestBody() when $default != null:
return $default(_that.type);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NewRequestBody implements NewRequestBody {
   _NewRequestBody({this.type = "0"});
  factory _NewRequestBody.fromJson(Map<String, dynamic> json) => _$NewRequestBodyFromJson(json);

@override@JsonKey() final  String type;

/// Create a copy of NewRequestBody
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NewRequestBodyCopyWith<_NewRequestBody> get copyWith => __$NewRequestBodyCopyWithImpl<_NewRequestBody>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NewRequestBodyToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NewRequestBody&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type);

@override
String toString() {
  return 'NewRequestBody(type: $type)';
}


}

/// @nodoc
abstract mixin class _$NewRequestBodyCopyWith<$Res> implements $NewRequestBodyCopyWith<$Res> {
  factory _$NewRequestBodyCopyWith(_NewRequestBody value, $Res Function(_NewRequestBody) _then) = __$NewRequestBodyCopyWithImpl;
@override @useResult
$Res call({
 String type
});




}
/// @nodoc
class __$NewRequestBodyCopyWithImpl<$Res>
    implements _$NewRequestBodyCopyWith<$Res> {
  __$NewRequestBodyCopyWithImpl(this._self, this._then);

  final _NewRequestBody _self;
  final $Res Function(_NewRequestBody) _then;

/// Create a copy of NewRequestBody
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,}) {
  return _then(_NewRequestBody(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$NewRequestResponse {

 int get statusCode; bool get status; String get message; List<RequestData> get data;
/// Create a copy of NewRequestResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NewRequestResponseCopyWith<NewRequestResponse> get copyWith => _$NewRequestResponseCopyWithImpl<NewRequestResponse>(this as NewRequestResponse, _$identity);

  /// Serializes this NewRequestResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewRequestResponse&&(identical(other.statusCode, statusCode) || other.statusCode == statusCode)&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.data, data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,statusCode,status,message,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'NewRequestResponse(statusCode: $statusCode, status: $status, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class $NewRequestResponseCopyWith<$Res>  {
  factory $NewRequestResponseCopyWith(NewRequestResponse value, $Res Function(NewRequestResponse) _then) = _$NewRequestResponseCopyWithImpl;
@useResult
$Res call({
 int statusCode, bool status, String message, List<RequestData> data
});




}
/// @nodoc
class _$NewRequestResponseCopyWithImpl<$Res>
    implements $NewRequestResponseCopyWith<$Res> {
  _$NewRequestResponseCopyWithImpl(this._self, this._then);

  final NewRequestResponse _self;
  final $Res Function(NewRequestResponse) _then;

/// Create a copy of NewRequestResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? statusCode = null,Object? status = null,Object? message = null,Object? data = null,}) {
  return _then(_self.copyWith(
statusCode: null == statusCode ? _self.statusCode : statusCode // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<RequestData>,
  ));
}

}


/// Adds pattern-matching-related methods to [NewRequestResponse].
extension NewRequestResponsePatterns on NewRequestResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NewRequestResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NewRequestResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NewRequestResponse value)  $default,){
final _that = this;
switch (_that) {
case _NewRequestResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NewRequestResponse value)?  $default,){
final _that = this;
switch (_that) {
case _NewRequestResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int statusCode,  bool status,  String message,  List<RequestData> data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NewRequestResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int statusCode,  bool status,  String message,  List<RequestData> data)  $default,) {final _that = this;
switch (_that) {
case _NewRequestResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int statusCode,  bool status,  String message,  List<RequestData> data)?  $default,) {final _that = this;
switch (_that) {
case _NewRequestResponse() when $default != null:
return $default(_that.statusCode,_that.status,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NewRequestResponse implements NewRequestResponse {
   _NewRequestResponse({this.statusCode = 0, this.status = false, this.message = "", final  List<RequestData> data = const []}): _data = data;
  factory _NewRequestResponse.fromJson(Map<String, dynamic> json) => _$NewRequestResponseFromJson(json);

@override@JsonKey() final  int statusCode;
@override@JsonKey() final  bool status;
@override@JsonKey() final  String message;
 final  List<RequestData> _data;
@override@JsonKey() List<RequestData> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}


/// Create a copy of NewRequestResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NewRequestResponseCopyWith<_NewRequestResponse> get copyWith => __$NewRequestResponseCopyWithImpl<_NewRequestResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NewRequestResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NewRequestResponse&&(identical(other.statusCode, statusCode) || other.statusCode == statusCode)&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other._data, _data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,statusCode,status,message,const DeepCollectionEquality().hash(_data));

@override
String toString() {
  return 'NewRequestResponse(statusCode: $statusCode, status: $status, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$NewRequestResponseCopyWith<$Res> implements $NewRequestResponseCopyWith<$Res> {
  factory _$NewRequestResponseCopyWith(_NewRequestResponse value, $Res Function(_NewRequestResponse) _then) = __$NewRequestResponseCopyWithImpl;
@override @useResult
$Res call({
 int statusCode, bool status, String message, List<RequestData> data
});




}
/// @nodoc
class __$NewRequestResponseCopyWithImpl<$Res>
    implements _$NewRequestResponseCopyWith<$Res> {
  __$NewRequestResponseCopyWithImpl(this._self, this._then);

  final _NewRequestResponse _self;
  final $Res Function(_NewRequestResponse) _then;

/// Create a copy of NewRequestResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? statusCode = null,Object? status = null,Object? message = null,Object? data = null,}) {
  return _then(_NewRequestResponse(
statusCode: null == statusCode ? _self.statusCode : statusCode // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<RequestData>,
  ));
}


}


/// @nodoc
mixin _$RequestData {

 int get id; String get order_no; String get name; String get email; String get phone_no; String get location; String get date_time;/// Multi-pet order fields
 String? get booking_group_id; String get appointment_date; int get pet_count; String get pet_names; bool get is_multi_pet; int get pets_completed; int get pets_remaining; String get order_status; bool get order_completed; int get is_accepted; bool get needs_response;/// Primary/next pet (kept for backward compatibility)
 String get pet_name; String get breed; dynamic get age; String get health;/// All pets belonging to this order
 List<PetData> get pets;
/// Create a copy of RequestData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RequestDataCopyWith<RequestData> get copyWith => _$RequestDataCopyWithImpl<RequestData>(this as RequestData, _$identity);

  /// Serializes this RequestData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RequestData&&(identical(other.id, id) || other.id == id)&&(identical(other.order_no, order_no) || other.order_no == order_no)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone_no, phone_no) || other.phone_no == phone_no)&&(identical(other.location, location) || other.location == location)&&(identical(other.date_time, date_time) || other.date_time == date_time)&&(identical(other.booking_group_id, booking_group_id) || other.booking_group_id == booking_group_id)&&(identical(other.appointment_date, appointment_date) || other.appointment_date == appointment_date)&&(identical(other.pet_count, pet_count) || other.pet_count == pet_count)&&(identical(other.pet_names, pet_names) || other.pet_names == pet_names)&&(identical(other.is_multi_pet, is_multi_pet) || other.is_multi_pet == is_multi_pet)&&(identical(other.pets_completed, pets_completed) || other.pets_completed == pets_completed)&&(identical(other.pets_remaining, pets_remaining) || other.pets_remaining == pets_remaining)&&(identical(other.order_status, order_status) || other.order_status == order_status)&&(identical(other.order_completed, order_completed) || other.order_completed == order_completed)&&(identical(other.is_accepted, is_accepted) || other.is_accepted == is_accepted)&&(identical(other.needs_response, needs_response) || other.needs_response == needs_response)&&(identical(other.pet_name, pet_name) || other.pet_name == pet_name)&&(identical(other.breed, breed) || other.breed == breed)&&const DeepCollectionEquality().equals(other.age, age)&&(identical(other.health, health) || other.health == health)&&const DeepCollectionEquality().equals(other.pets, pets));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,order_no,name,email,phone_no,location,date_time,booking_group_id,appointment_date,pet_count,pet_names,is_multi_pet,pets_completed,pets_remaining,order_status,order_completed,is_accepted,needs_response,pet_name,breed,const DeepCollectionEquality().hash(age),health,const DeepCollectionEquality().hash(pets)]);

@override
String toString() {
  return 'RequestData(id: $id, order_no: $order_no, name: $name, email: $email, phone_no: $phone_no, location: $location, date_time: $date_time, booking_group_id: $booking_group_id, appointment_date: $appointment_date, pet_count: $pet_count, pet_names: $pet_names, is_multi_pet: $is_multi_pet, pets_completed: $pets_completed, pets_remaining: $pets_remaining, order_status: $order_status, order_completed: $order_completed, is_accepted: $is_accepted, needs_response: $needs_response, pet_name: $pet_name, breed: $breed, age: $age, health: $health, pets: $pets)';
}


}

/// @nodoc
abstract mixin class $RequestDataCopyWith<$Res>  {
  factory $RequestDataCopyWith(RequestData value, $Res Function(RequestData) _then) = _$RequestDataCopyWithImpl;
@useResult
$Res call({
 int id, String order_no, String name, String email, String phone_no, String location, String date_time, String? booking_group_id, String appointment_date, int pet_count, String pet_names, bool is_multi_pet, int pets_completed, int pets_remaining, String order_status, bool order_completed, int is_accepted, bool needs_response, String pet_name, String breed, dynamic age, String health, List<PetData> pets
});




}
/// @nodoc
class _$RequestDataCopyWithImpl<$Res>
    implements $RequestDataCopyWith<$Res> {
  _$RequestDataCopyWithImpl(this._self, this._then);

  final RequestData _self;
  final $Res Function(RequestData) _then;

/// Create a copy of RequestData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? order_no = null,Object? name = null,Object? email = null,Object? phone_no = null,Object? location = null,Object? date_time = null,Object? booking_group_id = freezed,Object? appointment_date = null,Object? pet_count = null,Object? pet_names = null,Object? is_multi_pet = null,Object? pets_completed = null,Object? pets_remaining = null,Object? order_status = null,Object? order_completed = null,Object? is_accepted = null,Object? needs_response = null,Object? pet_name = null,Object? breed = null,Object? age = freezed,Object? health = null,Object? pets = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,order_no: null == order_no ? _self.order_no : order_no // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phone_no: null == phone_no ? _self.phone_no : phone_no // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,date_time: null == date_time ? _self.date_time : date_time // ignore: cast_nullable_to_non_nullable
as String,booking_group_id: freezed == booking_group_id ? _self.booking_group_id : booking_group_id // ignore: cast_nullable_to_non_nullable
as String?,appointment_date: null == appointment_date ? _self.appointment_date : appointment_date // ignore: cast_nullable_to_non_nullable
as String,pet_count: null == pet_count ? _self.pet_count : pet_count // ignore: cast_nullable_to_non_nullable
as int,pet_names: null == pet_names ? _self.pet_names : pet_names // ignore: cast_nullable_to_non_nullable
as String,is_multi_pet: null == is_multi_pet ? _self.is_multi_pet : is_multi_pet // ignore: cast_nullable_to_non_nullable
as bool,pets_completed: null == pets_completed ? _self.pets_completed : pets_completed // ignore: cast_nullable_to_non_nullable
as int,pets_remaining: null == pets_remaining ? _self.pets_remaining : pets_remaining // ignore: cast_nullable_to_non_nullable
as int,order_status: null == order_status ? _self.order_status : order_status // ignore: cast_nullable_to_non_nullable
as String,order_completed: null == order_completed ? _self.order_completed : order_completed // ignore: cast_nullable_to_non_nullable
as bool,is_accepted: null == is_accepted ? _self.is_accepted : is_accepted // ignore: cast_nullable_to_non_nullable
as int,needs_response: null == needs_response ? _self.needs_response : needs_response // ignore: cast_nullable_to_non_nullable
as bool,pet_name: null == pet_name ? _self.pet_name : pet_name // ignore: cast_nullable_to_non_nullable
as String,breed: null == breed ? _self.breed : breed // ignore: cast_nullable_to_non_nullable
as String,age: freezed == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as dynamic,health: null == health ? _self.health : health // ignore: cast_nullable_to_non_nullable
as String,pets: null == pets ? _self.pets : pets // ignore: cast_nullable_to_non_nullable
as List<PetData>,
  ));
}

}


/// Adds pattern-matching-related methods to [RequestData].
extension RequestDataPatterns on RequestData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RequestData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RequestData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RequestData value)  $default,){
final _that = this;
switch (_that) {
case _RequestData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RequestData value)?  $default,){
final _that = this;
switch (_that) {
case _RequestData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String order_no,  String name,  String email,  String phone_no,  String location,  String date_time,  String? booking_group_id,  String appointment_date,  int pet_count,  String pet_names,  bool is_multi_pet,  int pets_completed,  int pets_remaining,  String order_status,  bool order_completed,  int is_accepted,  bool needs_response,  String pet_name,  String breed,  dynamic age,  String health,  List<PetData> pets)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RequestData() when $default != null:
return $default(_that.id,_that.order_no,_that.name,_that.email,_that.phone_no,_that.location,_that.date_time,_that.booking_group_id,_that.appointment_date,_that.pet_count,_that.pet_names,_that.is_multi_pet,_that.pets_completed,_that.pets_remaining,_that.order_status,_that.order_completed,_that.is_accepted,_that.needs_response,_that.pet_name,_that.breed,_that.age,_that.health,_that.pets);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String order_no,  String name,  String email,  String phone_no,  String location,  String date_time,  String? booking_group_id,  String appointment_date,  int pet_count,  String pet_names,  bool is_multi_pet,  int pets_completed,  int pets_remaining,  String order_status,  bool order_completed,  int is_accepted,  bool needs_response,  String pet_name,  String breed,  dynamic age,  String health,  List<PetData> pets)  $default,) {final _that = this;
switch (_that) {
case _RequestData():
return $default(_that.id,_that.order_no,_that.name,_that.email,_that.phone_no,_that.location,_that.date_time,_that.booking_group_id,_that.appointment_date,_that.pet_count,_that.pet_names,_that.is_multi_pet,_that.pets_completed,_that.pets_remaining,_that.order_status,_that.order_completed,_that.is_accepted,_that.needs_response,_that.pet_name,_that.breed,_that.age,_that.health,_that.pets);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String order_no,  String name,  String email,  String phone_no,  String location,  String date_time,  String? booking_group_id,  String appointment_date,  int pet_count,  String pet_names,  bool is_multi_pet,  int pets_completed,  int pets_remaining,  String order_status,  bool order_completed,  int is_accepted,  bool needs_response,  String pet_name,  String breed,  dynamic age,  String health,  List<PetData> pets)?  $default,) {final _that = this;
switch (_that) {
case _RequestData() when $default != null:
return $default(_that.id,_that.order_no,_that.name,_that.email,_that.phone_no,_that.location,_that.date_time,_that.booking_group_id,_that.appointment_date,_that.pet_count,_that.pet_names,_that.is_multi_pet,_that.pets_completed,_that.pets_remaining,_that.order_status,_that.order_completed,_that.is_accepted,_that.needs_response,_that.pet_name,_that.breed,_that.age,_that.health,_that.pets);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RequestData implements RequestData {
   _RequestData({this.id = 0, this.order_no = "", this.name = "", this.email = "", this.phone_no = "", this.location = "", this.date_time = "", this.booking_group_id, this.appointment_date = "", this.pet_count = 0, this.pet_names = "", this.is_multi_pet = false, this.pets_completed = 0, this.pets_remaining = 0, this.order_status = "", this.order_completed = false, this.is_accepted = 0, this.needs_response = false, this.pet_name = "", this.breed = "", this.age = dynamic, this.health = "", final  List<PetData> pets = const <PetData>[]}): _pets = pets;
  factory _RequestData.fromJson(Map<String, dynamic> json) => _$RequestDataFromJson(json);

@override@JsonKey() final  int id;
@override@JsonKey() final  String order_no;
@override@JsonKey() final  String name;
@override@JsonKey() final  String email;
@override@JsonKey() final  String phone_no;
@override@JsonKey() final  String location;
@override@JsonKey() final  String date_time;
/// Multi-pet order fields
@override final  String? booking_group_id;
@override@JsonKey() final  String appointment_date;
@override@JsonKey() final  int pet_count;
@override@JsonKey() final  String pet_names;
@override@JsonKey() final  bool is_multi_pet;
@override@JsonKey() final  int pets_completed;
@override@JsonKey() final  int pets_remaining;
@override@JsonKey() final  String order_status;
@override@JsonKey() final  bool order_completed;
@override@JsonKey() final  int is_accepted;
@override@JsonKey() final  bool needs_response;
/// Primary/next pet (kept for backward compatibility)
@override@JsonKey() final  String pet_name;
@override@JsonKey() final  String breed;
@override@JsonKey() final  dynamic age;
@override@JsonKey() final  String health;
/// All pets belonging to this order
 final  List<PetData> _pets;
/// All pets belonging to this order
@override@JsonKey() List<PetData> get pets {
  if (_pets is EqualUnmodifiableListView) return _pets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pets);
}


/// Create a copy of RequestData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RequestDataCopyWith<_RequestData> get copyWith => __$RequestDataCopyWithImpl<_RequestData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RequestDataToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RequestData&&(identical(other.id, id) || other.id == id)&&(identical(other.order_no, order_no) || other.order_no == order_no)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone_no, phone_no) || other.phone_no == phone_no)&&(identical(other.location, location) || other.location == location)&&(identical(other.date_time, date_time) || other.date_time == date_time)&&(identical(other.booking_group_id, booking_group_id) || other.booking_group_id == booking_group_id)&&(identical(other.appointment_date, appointment_date) || other.appointment_date == appointment_date)&&(identical(other.pet_count, pet_count) || other.pet_count == pet_count)&&(identical(other.pet_names, pet_names) || other.pet_names == pet_names)&&(identical(other.is_multi_pet, is_multi_pet) || other.is_multi_pet == is_multi_pet)&&(identical(other.pets_completed, pets_completed) || other.pets_completed == pets_completed)&&(identical(other.pets_remaining, pets_remaining) || other.pets_remaining == pets_remaining)&&(identical(other.order_status, order_status) || other.order_status == order_status)&&(identical(other.order_completed, order_completed) || other.order_completed == order_completed)&&(identical(other.is_accepted, is_accepted) || other.is_accepted == is_accepted)&&(identical(other.needs_response, needs_response) || other.needs_response == needs_response)&&(identical(other.pet_name, pet_name) || other.pet_name == pet_name)&&(identical(other.breed, breed) || other.breed == breed)&&const DeepCollectionEquality().equals(other.age, age)&&(identical(other.health, health) || other.health == health)&&const DeepCollectionEquality().equals(other._pets, _pets));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,order_no,name,email,phone_no,location,date_time,booking_group_id,appointment_date,pet_count,pet_names,is_multi_pet,pets_completed,pets_remaining,order_status,order_completed,is_accepted,needs_response,pet_name,breed,const DeepCollectionEquality().hash(age),health,const DeepCollectionEquality().hash(_pets)]);

@override
String toString() {
  return 'RequestData(id: $id, order_no: $order_no, name: $name, email: $email, phone_no: $phone_no, location: $location, date_time: $date_time, booking_group_id: $booking_group_id, appointment_date: $appointment_date, pet_count: $pet_count, pet_names: $pet_names, is_multi_pet: $is_multi_pet, pets_completed: $pets_completed, pets_remaining: $pets_remaining, order_status: $order_status, order_completed: $order_completed, is_accepted: $is_accepted, needs_response: $needs_response, pet_name: $pet_name, breed: $breed, age: $age, health: $health, pets: $pets)';
}


}

/// @nodoc
abstract mixin class _$RequestDataCopyWith<$Res> implements $RequestDataCopyWith<$Res> {
  factory _$RequestDataCopyWith(_RequestData value, $Res Function(_RequestData) _then) = __$RequestDataCopyWithImpl;
@override @useResult
$Res call({
 int id, String order_no, String name, String email, String phone_no, String location, String date_time, String? booking_group_id, String appointment_date, int pet_count, String pet_names, bool is_multi_pet, int pets_completed, int pets_remaining, String order_status, bool order_completed, int is_accepted, bool needs_response, String pet_name, String breed, dynamic age, String health, List<PetData> pets
});




}
/// @nodoc
class __$RequestDataCopyWithImpl<$Res>
    implements _$RequestDataCopyWith<$Res> {
  __$RequestDataCopyWithImpl(this._self, this._then);

  final _RequestData _self;
  final $Res Function(_RequestData) _then;

/// Create a copy of RequestData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? order_no = null,Object? name = null,Object? email = null,Object? phone_no = null,Object? location = null,Object? date_time = null,Object? booking_group_id = freezed,Object? appointment_date = null,Object? pet_count = null,Object? pet_names = null,Object? is_multi_pet = null,Object? pets_completed = null,Object? pets_remaining = null,Object? order_status = null,Object? order_completed = null,Object? is_accepted = null,Object? needs_response = null,Object? pet_name = null,Object? breed = null,Object? age = freezed,Object? health = null,Object? pets = null,}) {
  return _then(_RequestData(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,order_no: null == order_no ? _self.order_no : order_no // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phone_no: null == phone_no ? _self.phone_no : phone_no // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,date_time: null == date_time ? _self.date_time : date_time // ignore: cast_nullable_to_non_nullable
as String,booking_group_id: freezed == booking_group_id ? _self.booking_group_id : booking_group_id // ignore: cast_nullable_to_non_nullable
as String?,appointment_date: null == appointment_date ? _self.appointment_date : appointment_date // ignore: cast_nullable_to_non_nullable
as String,pet_count: null == pet_count ? _self.pet_count : pet_count // ignore: cast_nullable_to_non_nullable
as int,pet_names: null == pet_names ? _self.pet_names : pet_names // ignore: cast_nullable_to_non_nullable
as String,is_multi_pet: null == is_multi_pet ? _self.is_multi_pet : is_multi_pet // ignore: cast_nullable_to_non_nullable
as bool,pets_completed: null == pets_completed ? _self.pets_completed : pets_completed // ignore: cast_nullable_to_non_nullable
as int,pets_remaining: null == pets_remaining ? _self.pets_remaining : pets_remaining // ignore: cast_nullable_to_non_nullable
as int,order_status: null == order_status ? _self.order_status : order_status // ignore: cast_nullable_to_non_nullable
as String,order_completed: null == order_completed ? _self.order_completed : order_completed // ignore: cast_nullable_to_non_nullable
as bool,is_accepted: null == is_accepted ? _self.is_accepted : is_accepted // ignore: cast_nullable_to_non_nullable
as int,needs_response: null == needs_response ? _self.needs_response : needs_response // ignore: cast_nullable_to_non_nullable
as bool,pet_name: null == pet_name ? _self.pet_name : pet_name // ignore: cast_nullable_to_non_nullable
as String,breed: null == breed ? _self.breed : breed // ignore: cast_nullable_to_non_nullable
as String,age: freezed == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as dynamic,health: null == health ? _self.health : health // ignore: cast_nullable_to_non_nullable
as String,pets: null == pets ? _self._pets : pets // ignore: cast_nullable_to_non_nullable
as List<PetData>,
  ));
}


}


/// @nodoc
mixin _$PetData {

 int get booking_id; int get pet_index; String get pet_name; String get breed; dynamic get age; String get health; int get slot_id; String get slot_time; String get status; bool get is_completed; int get is_accepted;/// Images uploaded for this pet (request-detail only)
 List<PetImage> get before_image; List<PetImage> get after_image;
/// Create a copy of PetData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PetDataCopyWith<PetData> get copyWith => _$PetDataCopyWithImpl<PetData>(this as PetData, _$identity);

  /// Serializes this PetData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PetData&&(identical(other.booking_id, booking_id) || other.booking_id == booking_id)&&(identical(other.pet_index, pet_index) || other.pet_index == pet_index)&&(identical(other.pet_name, pet_name) || other.pet_name == pet_name)&&(identical(other.breed, breed) || other.breed == breed)&&const DeepCollectionEquality().equals(other.age, age)&&(identical(other.health, health) || other.health == health)&&(identical(other.slot_id, slot_id) || other.slot_id == slot_id)&&(identical(other.slot_time, slot_time) || other.slot_time == slot_time)&&(identical(other.status, status) || other.status == status)&&(identical(other.is_completed, is_completed) || other.is_completed == is_completed)&&(identical(other.is_accepted, is_accepted) || other.is_accepted == is_accepted)&&const DeepCollectionEquality().equals(other.before_image, before_image)&&const DeepCollectionEquality().equals(other.after_image, after_image));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,booking_id,pet_index,pet_name,breed,const DeepCollectionEquality().hash(age),health,slot_id,slot_time,status,is_completed,is_accepted,const DeepCollectionEquality().hash(before_image),const DeepCollectionEquality().hash(after_image));

@override
String toString() {
  return 'PetData(booking_id: $booking_id, pet_index: $pet_index, pet_name: $pet_name, breed: $breed, age: $age, health: $health, slot_id: $slot_id, slot_time: $slot_time, status: $status, is_completed: $is_completed, is_accepted: $is_accepted, before_image: $before_image, after_image: $after_image)';
}


}

/// @nodoc
abstract mixin class $PetDataCopyWith<$Res>  {
  factory $PetDataCopyWith(PetData value, $Res Function(PetData) _then) = _$PetDataCopyWithImpl;
@useResult
$Res call({
 int booking_id, int pet_index, String pet_name, String breed, dynamic age, String health, int slot_id, String slot_time, String status, bool is_completed, int is_accepted, List<PetImage> before_image, List<PetImage> after_image
});




}
/// @nodoc
class _$PetDataCopyWithImpl<$Res>
    implements $PetDataCopyWith<$Res> {
  _$PetDataCopyWithImpl(this._self, this._then);

  final PetData _self;
  final $Res Function(PetData) _then;

/// Create a copy of PetData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? booking_id = null,Object? pet_index = null,Object? pet_name = null,Object? breed = null,Object? age = freezed,Object? health = null,Object? slot_id = null,Object? slot_time = null,Object? status = null,Object? is_completed = null,Object? is_accepted = null,Object? before_image = null,Object? after_image = null,}) {
  return _then(_self.copyWith(
booking_id: null == booking_id ? _self.booking_id : booking_id // ignore: cast_nullable_to_non_nullable
as int,pet_index: null == pet_index ? _self.pet_index : pet_index // ignore: cast_nullable_to_non_nullable
as int,pet_name: null == pet_name ? _self.pet_name : pet_name // ignore: cast_nullable_to_non_nullable
as String,breed: null == breed ? _self.breed : breed // ignore: cast_nullable_to_non_nullable
as String,age: freezed == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as dynamic,health: null == health ? _self.health : health // ignore: cast_nullable_to_non_nullable
as String,slot_id: null == slot_id ? _self.slot_id : slot_id // ignore: cast_nullable_to_non_nullable
as int,slot_time: null == slot_time ? _self.slot_time : slot_time // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,is_completed: null == is_completed ? _self.is_completed : is_completed // ignore: cast_nullable_to_non_nullable
as bool,is_accepted: null == is_accepted ? _self.is_accepted : is_accepted // ignore: cast_nullable_to_non_nullable
as int,before_image: null == before_image ? _self.before_image : before_image // ignore: cast_nullable_to_non_nullable
as List<PetImage>,after_image: null == after_image ? _self.after_image : after_image // ignore: cast_nullable_to_non_nullable
as List<PetImage>,
  ));
}

}


/// Adds pattern-matching-related methods to [PetData].
extension PetDataPatterns on PetData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PetData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PetData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PetData value)  $default,){
final _that = this;
switch (_that) {
case _PetData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PetData value)?  $default,){
final _that = this;
switch (_that) {
case _PetData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int booking_id,  int pet_index,  String pet_name,  String breed,  dynamic age,  String health,  int slot_id,  String slot_time,  String status,  bool is_completed,  int is_accepted,  List<PetImage> before_image,  List<PetImage> after_image)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PetData() when $default != null:
return $default(_that.booking_id,_that.pet_index,_that.pet_name,_that.breed,_that.age,_that.health,_that.slot_id,_that.slot_time,_that.status,_that.is_completed,_that.is_accepted,_that.before_image,_that.after_image);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int booking_id,  int pet_index,  String pet_name,  String breed,  dynamic age,  String health,  int slot_id,  String slot_time,  String status,  bool is_completed,  int is_accepted,  List<PetImage> before_image,  List<PetImage> after_image)  $default,) {final _that = this;
switch (_that) {
case _PetData():
return $default(_that.booking_id,_that.pet_index,_that.pet_name,_that.breed,_that.age,_that.health,_that.slot_id,_that.slot_time,_that.status,_that.is_completed,_that.is_accepted,_that.before_image,_that.after_image);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int booking_id,  int pet_index,  String pet_name,  String breed,  dynamic age,  String health,  int slot_id,  String slot_time,  String status,  bool is_completed,  int is_accepted,  List<PetImage> before_image,  List<PetImage> after_image)?  $default,) {final _that = this;
switch (_that) {
case _PetData() when $default != null:
return $default(_that.booking_id,_that.pet_index,_that.pet_name,_that.breed,_that.age,_that.health,_that.slot_id,_that.slot_time,_that.status,_that.is_completed,_that.is_accepted,_that.before_image,_that.after_image);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PetData implements PetData {
   _PetData({this.booking_id = 0, this.pet_index = 0, this.pet_name = "", this.breed = "", this.age, this.health = "", this.slot_id = 0, this.slot_time = "", this.status = "", this.is_completed = false, this.is_accepted = 0, final  List<PetImage> before_image = const <PetImage>[], final  List<PetImage> after_image = const <PetImage>[]}): _before_image = before_image,_after_image = after_image;
  factory _PetData.fromJson(Map<String, dynamic> json) => _$PetDataFromJson(json);

@override@JsonKey() final  int booking_id;
@override@JsonKey() final  int pet_index;
@override@JsonKey() final  String pet_name;
@override@JsonKey() final  String breed;
@override final  dynamic age;
@override@JsonKey() final  String health;
@override@JsonKey() final  int slot_id;
@override@JsonKey() final  String slot_time;
@override@JsonKey() final  String status;
@override@JsonKey() final  bool is_completed;
@override@JsonKey() final  int is_accepted;
/// Images uploaded for this pet (request-detail only)
 final  List<PetImage> _before_image;
/// Images uploaded for this pet (request-detail only)
@override@JsonKey() List<PetImage> get before_image {
  if (_before_image is EqualUnmodifiableListView) return _before_image;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_before_image);
}

 final  List<PetImage> _after_image;
@override@JsonKey() List<PetImage> get after_image {
  if (_after_image is EqualUnmodifiableListView) return _after_image;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_after_image);
}


/// Create a copy of PetData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PetDataCopyWith<_PetData> get copyWith => __$PetDataCopyWithImpl<_PetData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PetDataToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PetData&&(identical(other.booking_id, booking_id) || other.booking_id == booking_id)&&(identical(other.pet_index, pet_index) || other.pet_index == pet_index)&&(identical(other.pet_name, pet_name) || other.pet_name == pet_name)&&(identical(other.breed, breed) || other.breed == breed)&&const DeepCollectionEquality().equals(other.age, age)&&(identical(other.health, health) || other.health == health)&&(identical(other.slot_id, slot_id) || other.slot_id == slot_id)&&(identical(other.slot_time, slot_time) || other.slot_time == slot_time)&&(identical(other.status, status) || other.status == status)&&(identical(other.is_completed, is_completed) || other.is_completed == is_completed)&&(identical(other.is_accepted, is_accepted) || other.is_accepted == is_accepted)&&const DeepCollectionEquality().equals(other._before_image, _before_image)&&const DeepCollectionEquality().equals(other._after_image, _after_image));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,booking_id,pet_index,pet_name,breed,const DeepCollectionEquality().hash(age),health,slot_id,slot_time,status,is_completed,is_accepted,const DeepCollectionEquality().hash(_before_image),const DeepCollectionEquality().hash(_after_image));

@override
String toString() {
  return 'PetData(booking_id: $booking_id, pet_index: $pet_index, pet_name: $pet_name, breed: $breed, age: $age, health: $health, slot_id: $slot_id, slot_time: $slot_time, status: $status, is_completed: $is_completed, is_accepted: $is_accepted, before_image: $before_image, after_image: $after_image)';
}


}

/// @nodoc
abstract mixin class _$PetDataCopyWith<$Res> implements $PetDataCopyWith<$Res> {
  factory _$PetDataCopyWith(_PetData value, $Res Function(_PetData) _then) = __$PetDataCopyWithImpl;
@override @useResult
$Res call({
 int booking_id, int pet_index, String pet_name, String breed, dynamic age, String health, int slot_id, String slot_time, String status, bool is_completed, int is_accepted, List<PetImage> before_image, List<PetImage> after_image
});




}
/// @nodoc
class __$PetDataCopyWithImpl<$Res>
    implements _$PetDataCopyWith<$Res> {
  __$PetDataCopyWithImpl(this._self, this._then);

  final _PetData _self;
  final $Res Function(_PetData) _then;

/// Create a copy of PetData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? booking_id = null,Object? pet_index = null,Object? pet_name = null,Object? breed = null,Object? age = freezed,Object? health = null,Object? slot_id = null,Object? slot_time = null,Object? status = null,Object? is_completed = null,Object? is_accepted = null,Object? before_image = null,Object? after_image = null,}) {
  return _then(_PetData(
booking_id: null == booking_id ? _self.booking_id : booking_id // ignore: cast_nullable_to_non_nullable
as int,pet_index: null == pet_index ? _self.pet_index : pet_index // ignore: cast_nullable_to_non_nullable
as int,pet_name: null == pet_name ? _self.pet_name : pet_name // ignore: cast_nullable_to_non_nullable
as String,breed: null == breed ? _self.breed : breed // ignore: cast_nullable_to_non_nullable
as String,age: freezed == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as dynamic,health: null == health ? _self.health : health // ignore: cast_nullable_to_non_nullable
as String,slot_id: null == slot_id ? _self.slot_id : slot_id // ignore: cast_nullable_to_non_nullable
as int,slot_time: null == slot_time ? _self.slot_time : slot_time // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,is_completed: null == is_completed ? _self.is_completed : is_completed // ignore: cast_nullable_to_non_nullable
as bool,is_accepted: null == is_accepted ? _self.is_accepted : is_accepted // ignore: cast_nullable_to_non_nullable
as int,before_image: null == before_image ? _self._before_image : before_image // ignore: cast_nullable_to_non_nullable
as List<PetImage>,after_image: null == after_image ? _self._after_image : after_image // ignore: cast_nullable_to_non_nullable
as List<PetImage>,
  ));
}


}


/// @nodoc
mixin _$PetImage {

 int get id; String get image;
/// Create a copy of PetImage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PetImageCopyWith<PetImage> get copyWith => _$PetImageCopyWithImpl<PetImage>(this as PetImage, _$identity);

  /// Serializes this PetImage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PetImage&&(identical(other.id, id) || other.id == id)&&(identical(other.image, image) || other.image == image));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,image);

@override
String toString() {
  return 'PetImage(id: $id, image: $image)';
}


}

/// @nodoc
abstract mixin class $PetImageCopyWith<$Res>  {
  factory $PetImageCopyWith(PetImage value, $Res Function(PetImage) _then) = _$PetImageCopyWithImpl;
@useResult
$Res call({
 int id, String image
});




}
/// @nodoc
class _$PetImageCopyWithImpl<$Res>
    implements $PetImageCopyWith<$Res> {
  _$PetImageCopyWithImpl(this._self, this._then);

  final PetImage _self;
  final $Res Function(PetImage) _then;

/// Create a copy of PetImage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? image = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PetImage].
extension PetImagePatterns on PetImage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PetImage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PetImage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PetImage value)  $default,){
final _that = this;
switch (_that) {
case _PetImage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PetImage value)?  $default,){
final _that = this;
switch (_that) {
case _PetImage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String image)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PetImage() when $default != null:
return $default(_that.id,_that.image);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String image)  $default,) {final _that = this;
switch (_that) {
case _PetImage():
return $default(_that.id,_that.image);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String image)?  $default,) {final _that = this;
switch (_that) {
case _PetImage() when $default != null:
return $default(_that.id,_that.image);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PetImage implements PetImage {
   _PetImage({this.id = 0, this.image = ""});
  factory _PetImage.fromJson(Map<String, dynamic> json) => _$PetImageFromJson(json);

@override@JsonKey() final  int id;
@override@JsonKey() final  String image;

/// Create a copy of PetImage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PetImageCopyWith<_PetImage> get copyWith => __$PetImageCopyWithImpl<_PetImage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PetImageToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PetImage&&(identical(other.id, id) || other.id == id)&&(identical(other.image, image) || other.image == image));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,image);

@override
String toString() {
  return 'PetImage(id: $id, image: $image)';
}


}

/// @nodoc
abstract mixin class _$PetImageCopyWith<$Res> implements $PetImageCopyWith<$Res> {
  factory _$PetImageCopyWith(_PetImage value, $Res Function(_PetImage) _then) = __$PetImageCopyWithImpl;
@override @useResult
$Res call({
 int id, String image
});




}
/// @nodoc
class __$PetImageCopyWithImpl<$Res>
    implements _$PetImageCopyWith<$Res> {
  __$PetImageCopyWithImpl(this._self, this._then);

  final _PetImage _self;
  final $Res Function(_PetImage) _then;

/// Create a copy of PetImage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? image = null,}) {
  return _then(_PetImage(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
