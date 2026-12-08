// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'request_detail_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RequestDetailResponse {

 int get statusCode; bool get status; String get message; RequestDetailData? get data;
/// Create a copy of RequestDetailResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RequestDetailResponseCopyWith<RequestDetailResponse> get copyWith => _$RequestDetailResponseCopyWithImpl<RequestDetailResponse>(this as RequestDetailResponse, _$identity);

  /// Serializes this RequestDetailResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RequestDetailResponse&&(identical(other.statusCode, statusCode) || other.statusCode == statusCode)&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,statusCode,status,message,data);

@override
String toString() {
  return 'RequestDetailResponse(statusCode: $statusCode, status: $status, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class $RequestDetailResponseCopyWith<$Res>  {
  factory $RequestDetailResponseCopyWith(RequestDetailResponse value, $Res Function(RequestDetailResponse) _then) = _$RequestDetailResponseCopyWithImpl;
@useResult
$Res call({
 int statusCode, bool status, String message, RequestDetailData? data
});


$RequestDetailDataCopyWith<$Res>? get data;

}
/// @nodoc
class _$RequestDetailResponseCopyWithImpl<$Res>
    implements $RequestDetailResponseCopyWith<$Res> {
  _$RequestDetailResponseCopyWithImpl(this._self, this._then);

  final RequestDetailResponse _self;
  final $Res Function(RequestDetailResponse) _then;

/// Create a copy of RequestDetailResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? statusCode = null,Object? status = null,Object? message = null,Object? data = freezed,}) {
  return _then(_self.copyWith(
statusCode: null == statusCode ? _self.statusCode : statusCode // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as RequestDetailData?,
  ));
}
/// Create a copy of RequestDetailResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RequestDetailDataCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $RequestDetailDataCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [RequestDetailResponse].
extension RequestDetailResponsePatterns on RequestDetailResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RequestDetailResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RequestDetailResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RequestDetailResponse value)  $default,){
final _that = this;
switch (_that) {
case _RequestDetailResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RequestDetailResponse value)?  $default,){
final _that = this;
switch (_that) {
case _RequestDetailResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int statusCode,  bool status,  String message,  RequestDetailData? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RequestDetailResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int statusCode,  bool status,  String message,  RequestDetailData? data)  $default,) {final _that = this;
switch (_that) {
case _RequestDetailResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int statusCode,  bool status,  String message,  RequestDetailData? data)?  $default,) {final _that = this;
switch (_that) {
case _RequestDetailResponse() when $default != null:
return $default(_that.statusCode,_that.status,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RequestDetailResponse implements RequestDetailResponse {
  const _RequestDetailResponse({this.statusCode = 0, this.status = false, this.message = "", this.data});
  factory _RequestDetailResponse.fromJson(Map<String, dynamic> json) => _$RequestDetailResponseFromJson(json);

@override@JsonKey() final  int statusCode;
@override@JsonKey() final  bool status;
@override@JsonKey() final  String message;
@override final  RequestDetailData? data;

/// Create a copy of RequestDetailResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RequestDetailResponseCopyWith<_RequestDetailResponse> get copyWith => __$RequestDetailResponseCopyWithImpl<_RequestDetailResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RequestDetailResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RequestDetailResponse&&(identical(other.statusCode, statusCode) || other.statusCode == statusCode)&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,statusCode,status,message,data);

@override
String toString() {
  return 'RequestDetailResponse(statusCode: $statusCode, status: $status, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$RequestDetailResponseCopyWith<$Res> implements $RequestDetailResponseCopyWith<$Res> {
  factory _$RequestDetailResponseCopyWith(_RequestDetailResponse value, $Res Function(_RequestDetailResponse) _then) = __$RequestDetailResponseCopyWithImpl;
@override @useResult
$Res call({
 int statusCode, bool status, String message, RequestDetailData? data
});


@override $RequestDetailDataCopyWith<$Res>? get data;

}
/// @nodoc
class __$RequestDetailResponseCopyWithImpl<$Res>
    implements _$RequestDetailResponseCopyWith<$Res> {
  __$RequestDetailResponseCopyWithImpl(this._self, this._then);

  final _RequestDetailResponse _self;
  final $Res Function(_RequestDetailResponse) _then;

/// Create a copy of RequestDetailResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? statusCode = null,Object? status = null,Object? message = null,Object? data = freezed,}) {
  return _then(_RequestDetailResponse(
statusCode: null == statusCode ? _self.statusCode : statusCode // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as RequestDetailData?,
  ));
}

/// Create a copy of RequestDetailResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RequestDetailDataCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $RequestDetailDataCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$RequestDetailData {

/// Booking id that was requested — a PET booking for multi-pet orders
 int get id; int get host_id; String get order_no; String get city; String get date_time; String get status; List<BookingImage>? get before_image; List<BookingImage>? get after_image;/// Order level context
 String? get booking_group_id; String get appointment_date; int get pet_count; String get pet_names; bool get is_multi_pet; int get pets_completed; int get pets_remaining; String get order_status; bool get order_completed; int get is_accepted; bool get needs_response;/// The requested pet
 int get pet_index; String get pet_name;/// Every pet of the order, with its own images
 List<PetData> get pets; List<PetData> get order_pets;
/// Create a copy of RequestDetailData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RequestDetailDataCopyWith<RequestDetailData> get copyWith => _$RequestDetailDataCopyWithImpl<RequestDetailData>(this as RequestDetailData, _$identity);

  /// Serializes this RequestDetailData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RequestDetailData&&(identical(other.id, id) || other.id == id)&&(identical(other.host_id, host_id) || other.host_id == host_id)&&(identical(other.order_no, order_no) || other.order_no == order_no)&&(identical(other.city, city) || other.city == city)&&(identical(other.date_time, date_time) || other.date_time == date_time)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.before_image, before_image)&&const DeepCollectionEquality().equals(other.after_image, after_image)&&(identical(other.booking_group_id, booking_group_id) || other.booking_group_id == booking_group_id)&&(identical(other.appointment_date, appointment_date) || other.appointment_date == appointment_date)&&(identical(other.pet_count, pet_count) || other.pet_count == pet_count)&&(identical(other.pet_names, pet_names) || other.pet_names == pet_names)&&(identical(other.is_multi_pet, is_multi_pet) || other.is_multi_pet == is_multi_pet)&&(identical(other.pets_completed, pets_completed) || other.pets_completed == pets_completed)&&(identical(other.pets_remaining, pets_remaining) || other.pets_remaining == pets_remaining)&&(identical(other.order_status, order_status) || other.order_status == order_status)&&(identical(other.order_completed, order_completed) || other.order_completed == order_completed)&&(identical(other.is_accepted, is_accepted) || other.is_accepted == is_accepted)&&(identical(other.needs_response, needs_response) || other.needs_response == needs_response)&&(identical(other.pet_index, pet_index) || other.pet_index == pet_index)&&(identical(other.pet_name, pet_name) || other.pet_name == pet_name)&&const DeepCollectionEquality().equals(other.pets, pets)&&const DeepCollectionEquality().equals(other.order_pets, order_pets));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,host_id,order_no,city,date_time,status,const DeepCollectionEquality().hash(before_image),const DeepCollectionEquality().hash(after_image),booking_group_id,appointment_date,pet_count,pet_names,is_multi_pet,pets_completed,pets_remaining,order_status,order_completed,is_accepted,needs_response,pet_index,pet_name,const DeepCollectionEquality().hash(pets),const DeepCollectionEquality().hash(order_pets)]);

@override
String toString() {
  return 'RequestDetailData(id: $id, host_id: $host_id, order_no: $order_no, city: $city, date_time: $date_time, status: $status, before_image: $before_image, after_image: $after_image, booking_group_id: $booking_group_id, appointment_date: $appointment_date, pet_count: $pet_count, pet_names: $pet_names, is_multi_pet: $is_multi_pet, pets_completed: $pets_completed, pets_remaining: $pets_remaining, order_status: $order_status, order_completed: $order_completed, is_accepted: $is_accepted, needs_response: $needs_response, pet_index: $pet_index, pet_name: $pet_name, pets: $pets, order_pets: $order_pets)';
}


}

/// @nodoc
abstract mixin class $RequestDetailDataCopyWith<$Res>  {
  factory $RequestDetailDataCopyWith(RequestDetailData value, $Res Function(RequestDetailData) _then) = _$RequestDetailDataCopyWithImpl;
@useResult
$Res call({
 int id, int host_id, String order_no, String city, String date_time, String status, List<BookingImage>? before_image, List<BookingImage>? after_image, String? booking_group_id, String appointment_date, int pet_count, String pet_names, bool is_multi_pet, int pets_completed, int pets_remaining, String order_status, bool order_completed, int is_accepted, bool needs_response, int pet_index, String pet_name, List<PetData> pets, List<PetData> order_pets
});




}
/// @nodoc
class _$RequestDetailDataCopyWithImpl<$Res>
    implements $RequestDetailDataCopyWith<$Res> {
  _$RequestDetailDataCopyWithImpl(this._self, this._then);

  final RequestDetailData _self;
  final $Res Function(RequestDetailData) _then;

/// Create a copy of RequestDetailData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? host_id = null,Object? order_no = null,Object? city = null,Object? date_time = null,Object? status = null,Object? before_image = freezed,Object? after_image = freezed,Object? booking_group_id = freezed,Object? appointment_date = null,Object? pet_count = null,Object? pet_names = null,Object? is_multi_pet = null,Object? pets_completed = null,Object? pets_remaining = null,Object? order_status = null,Object? order_completed = null,Object? is_accepted = null,Object? needs_response = null,Object? pet_index = null,Object? pet_name = null,Object? pets = null,Object? order_pets = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,host_id: null == host_id ? _self.host_id : host_id // ignore: cast_nullable_to_non_nullable
as int,order_no: null == order_no ? _self.order_no : order_no // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,date_time: null == date_time ? _self.date_time : date_time // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,before_image: freezed == before_image ? _self.before_image : before_image // ignore: cast_nullable_to_non_nullable
as List<BookingImage>?,after_image: freezed == after_image ? _self.after_image : after_image // ignore: cast_nullable_to_non_nullable
as List<BookingImage>?,booking_group_id: freezed == booking_group_id ? _self.booking_group_id : booking_group_id // ignore: cast_nullable_to_non_nullable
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
as bool,pet_index: null == pet_index ? _self.pet_index : pet_index // ignore: cast_nullable_to_non_nullable
as int,pet_name: null == pet_name ? _self.pet_name : pet_name // ignore: cast_nullable_to_non_nullable
as String,pets: null == pets ? _self.pets : pets // ignore: cast_nullable_to_non_nullable
as List<PetData>,order_pets: null == order_pets ? _self.order_pets : order_pets // ignore: cast_nullable_to_non_nullable
as List<PetData>,
  ));
}

}


/// Adds pattern-matching-related methods to [RequestDetailData].
extension RequestDetailDataPatterns on RequestDetailData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RequestDetailData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RequestDetailData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RequestDetailData value)  $default,){
final _that = this;
switch (_that) {
case _RequestDetailData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RequestDetailData value)?  $default,){
final _that = this;
switch (_that) {
case _RequestDetailData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int host_id,  String order_no,  String city,  String date_time,  String status,  List<BookingImage>? before_image,  List<BookingImage>? after_image,  String? booking_group_id,  String appointment_date,  int pet_count,  String pet_names,  bool is_multi_pet,  int pets_completed,  int pets_remaining,  String order_status,  bool order_completed,  int is_accepted,  bool needs_response,  int pet_index,  String pet_name,  List<PetData> pets,  List<PetData> order_pets)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RequestDetailData() when $default != null:
return $default(_that.id,_that.host_id,_that.order_no,_that.city,_that.date_time,_that.status,_that.before_image,_that.after_image,_that.booking_group_id,_that.appointment_date,_that.pet_count,_that.pet_names,_that.is_multi_pet,_that.pets_completed,_that.pets_remaining,_that.order_status,_that.order_completed,_that.is_accepted,_that.needs_response,_that.pet_index,_that.pet_name,_that.pets,_that.order_pets);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int host_id,  String order_no,  String city,  String date_time,  String status,  List<BookingImage>? before_image,  List<BookingImage>? after_image,  String? booking_group_id,  String appointment_date,  int pet_count,  String pet_names,  bool is_multi_pet,  int pets_completed,  int pets_remaining,  String order_status,  bool order_completed,  int is_accepted,  bool needs_response,  int pet_index,  String pet_name,  List<PetData> pets,  List<PetData> order_pets)  $default,) {final _that = this;
switch (_that) {
case _RequestDetailData():
return $default(_that.id,_that.host_id,_that.order_no,_that.city,_that.date_time,_that.status,_that.before_image,_that.after_image,_that.booking_group_id,_that.appointment_date,_that.pet_count,_that.pet_names,_that.is_multi_pet,_that.pets_completed,_that.pets_remaining,_that.order_status,_that.order_completed,_that.is_accepted,_that.needs_response,_that.pet_index,_that.pet_name,_that.pets,_that.order_pets);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int host_id,  String order_no,  String city,  String date_time,  String status,  List<BookingImage>? before_image,  List<BookingImage>? after_image,  String? booking_group_id,  String appointment_date,  int pet_count,  String pet_names,  bool is_multi_pet,  int pets_completed,  int pets_remaining,  String order_status,  bool order_completed,  int is_accepted,  bool needs_response,  int pet_index,  String pet_name,  List<PetData> pets,  List<PetData> order_pets)?  $default,) {final _that = this;
switch (_that) {
case _RequestDetailData() when $default != null:
return $default(_that.id,_that.host_id,_that.order_no,_that.city,_that.date_time,_that.status,_that.before_image,_that.after_image,_that.booking_group_id,_that.appointment_date,_that.pet_count,_that.pet_names,_that.is_multi_pet,_that.pets_completed,_that.pets_remaining,_that.order_status,_that.order_completed,_that.is_accepted,_that.needs_response,_that.pet_index,_that.pet_name,_that.pets,_that.order_pets);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RequestDetailData implements RequestDetailData {
  const _RequestDetailData({this.id = 0, this.host_id = 0, this.order_no = "", this.city = "", this.date_time = "", this.status = "", final  List<BookingImage>? before_image, final  List<BookingImage>? after_image, this.booking_group_id, this.appointment_date = "", this.pet_count = 0, this.pet_names = "", this.is_multi_pet = false, this.pets_completed = 0, this.pets_remaining = 0, this.order_status = "", this.order_completed = false, this.is_accepted = 0, this.needs_response = false, this.pet_index = 0, this.pet_name = "", final  List<PetData> pets = const <PetData>[], final  List<PetData> order_pets = const <PetData>[]}): _before_image = before_image,_after_image = after_image,_pets = pets,_order_pets = order_pets;
  factory _RequestDetailData.fromJson(Map<String, dynamic> json) => _$RequestDetailDataFromJson(json);

/// Booking id that was requested — a PET booking for multi-pet orders
@override@JsonKey() final  int id;
@override@JsonKey() final  int host_id;
@override@JsonKey() final  String order_no;
@override@JsonKey() final  String city;
@override@JsonKey() final  String date_time;
@override@JsonKey() final  String status;
 final  List<BookingImage>? _before_image;
@override List<BookingImage>? get before_image {
  final value = _before_image;
  if (value == null) return null;
  if (_before_image is EqualUnmodifiableListView) return _before_image;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<BookingImage>? _after_image;
@override List<BookingImage>? get after_image {
  final value = _after_image;
  if (value == null) return null;
  if (_after_image is EqualUnmodifiableListView) return _after_image;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

/// Order level context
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
/// The requested pet
@override@JsonKey() final  int pet_index;
@override@JsonKey() final  String pet_name;
/// Every pet of the order, with its own images
 final  List<PetData> _pets;
/// Every pet of the order, with its own images
@override@JsonKey() List<PetData> get pets {
  if (_pets is EqualUnmodifiableListView) return _pets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pets);
}

 final  List<PetData> _order_pets;
@override@JsonKey() List<PetData> get order_pets {
  if (_order_pets is EqualUnmodifiableListView) return _order_pets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_order_pets);
}


/// Create a copy of RequestDetailData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RequestDetailDataCopyWith<_RequestDetailData> get copyWith => __$RequestDetailDataCopyWithImpl<_RequestDetailData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RequestDetailDataToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RequestDetailData&&(identical(other.id, id) || other.id == id)&&(identical(other.host_id, host_id) || other.host_id == host_id)&&(identical(other.order_no, order_no) || other.order_no == order_no)&&(identical(other.city, city) || other.city == city)&&(identical(other.date_time, date_time) || other.date_time == date_time)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._before_image, _before_image)&&const DeepCollectionEquality().equals(other._after_image, _after_image)&&(identical(other.booking_group_id, booking_group_id) || other.booking_group_id == booking_group_id)&&(identical(other.appointment_date, appointment_date) || other.appointment_date == appointment_date)&&(identical(other.pet_count, pet_count) || other.pet_count == pet_count)&&(identical(other.pet_names, pet_names) || other.pet_names == pet_names)&&(identical(other.is_multi_pet, is_multi_pet) || other.is_multi_pet == is_multi_pet)&&(identical(other.pets_completed, pets_completed) || other.pets_completed == pets_completed)&&(identical(other.pets_remaining, pets_remaining) || other.pets_remaining == pets_remaining)&&(identical(other.order_status, order_status) || other.order_status == order_status)&&(identical(other.order_completed, order_completed) || other.order_completed == order_completed)&&(identical(other.is_accepted, is_accepted) || other.is_accepted == is_accepted)&&(identical(other.needs_response, needs_response) || other.needs_response == needs_response)&&(identical(other.pet_index, pet_index) || other.pet_index == pet_index)&&(identical(other.pet_name, pet_name) || other.pet_name == pet_name)&&const DeepCollectionEquality().equals(other._pets, _pets)&&const DeepCollectionEquality().equals(other._order_pets, _order_pets));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,host_id,order_no,city,date_time,status,const DeepCollectionEquality().hash(_before_image),const DeepCollectionEquality().hash(_after_image),booking_group_id,appointment_date,pet_count,pet_names,is_multi_pet,pets_completed,pets_remaining,order_status,order_completed,is_accepted,needs_response,pet_index,pet_name,const DeepCollectionEquality().hash(_pets),const DeepCollectionEquality().hash(_order_pets)]);

@override
String toString() {
  return 'RequestDetailData(id: $id, host_id: $host_id, order_no: $order_no, city: $city, date_time: $date_time, status: $status, before_image: $before_image, after_image: $after_image, booking_group_id: $booking_group_id, appointment_date: $appointment_date, pet_count: $pet_count, pet_names: $pet_names, is_multi_pet: $is_multi_pet, pets_completed: $pets_completed, pets_remaining: $pets_remaining, order_status: $order_status, order_completed: $order_completed, is_accepted: $is_accepted, needs_response: $needs_response, pet_index: $pet_index, pet_name: $pet_name, pets: $pets, order_pets: $order_pets)';
}


}

/// @nodoc
abstract mixin class _$RequestDetailDataCopyWith<$Res> implements $RequestDetailDataCopyWith<$Res> {
  factory _$RequestDetailDataCopyWith(_RequestDetailData value, $Res Function(_RequestDetailData) _then) = __$RequestDetailDataCopyWithImpl;
@override @useResult
$Res call({
 int id, int host_id, String order_no, String city, String date_time, String status, List<BookingImage>? before_image, List<BookingImage>? after_image, String? booking_group_id, String appointment_date, int pet_count, String pet_names, bool is_multi_pet, int pets_completed, int pets_remaining, String order_status, bool order_completed, int is_accepted, bool needs_response, int pet_index, String pet_name, List<PetData> pets, List<PetData> order_pets
});




}
/// @nodoc
class __$RequestDetailDataCopyWithImpl<$Res>
    implements _$RequestDetailDataCopyWith<$Res> {
  __$RequestDetailDataCopyWithImpl(this._self, this._then);

  final _RequestDetailData _self;
  final $Res Function(_RequestDetailData) _then;

/// Create a copy of RequestDetailData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? host_id = null,Object? order_no = null,Object? city = null,Object? date_time = null,Object? status = null,Object? before_image = freezed,Object? after_image = freezed,Object? booking_group_id = freezed,Object? appointment_date = null,Object? pet_count = null,Object? pet_names = null,Object? is_multi_pet = null,Object? pets_completed = null,Object? pets_remaining = null,Object? order_status = null,Object? order_completed = null,Object? is_accepted = null,Object? needs_response = null,Object? pet_index = null,Object? pet_name = null,Object? pets = null,Object? order_pets = null,}) {
  return _then(_RequestDetailData(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,host_id: null == host_id ? _self.host_id : host_id // ignore: cast_nullable_to_non_nullable
as int,order_no: null == order_no ? _self.order_no : order_no // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,date_time: null == date_time ? _self.date_time : date_time // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,before_image: freezed == before_image ? _self._before_image : before_image // ignore: cast_nullable_to_non_nullable
as List<BookingImage>?,after_image: freezed == after_image ? _self._after_image : after_image // ignore: cast_nullable_to_non_nullable
as List<BookingImage>?,booking_group_id: freezed == booking_group_id ? _self.booking_group_id : booking_group_id // ignore: cast_nullable_to_non_nullable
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
as bool,pet_index: null == pet_index ? _self.pet_index : pet_index // ignore: cast_nullable_to_non_nullable
as int,pet_name: null == pet_name ? _self.pet_name : pet_name // ignore: cast_nullable_to_non_nullable
as String,pets: null == pets ? _self._pets : pets // ignore: cast_nullable_to_non_nullable
as List<PetData>,order_pets: null == order_pets ? _self._order_pets : order_pets // ignore: cast_nullable_to_non_nullable
as List<PetData>,
  ));
}


}


/// @nodoc
mixin _$BookingImage {

 int get id; int get user_id; int get booking_id; String get image;
/// Create a copy of BookingImage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingImageCopyWith<BookingImage> get copyWith => _$BookingImageCopyWithImpl<BookingImage>(this as BookingImage, _$identity);

  /// Serializes this BookingImage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingImage&&(identical(other.id, id) || other.id == id)&&(identical(other.user_id, user_id) || other.user_id == user_id)&&(identical(other.booking_id, booking_id) || other.booking_id == booking_id)&&(identical(other.image, image) || other.image == image));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,user_id,booking_id,image);

@override
String toString() {
  return 'BookingImage(id: $id, user_id: $user_id, booking_id: $booking_id, image: $image)';
}


}

/// @nodoc
abstract mixin class $BookingImageCopyWith<$Res>  {
  factory $BookingImageCopyWith(BookingImage value, $Res Function(BookingImage) _then) = _$BookingImageCopyWithImpl;
@useResult
$Res call({
 int id, int user_id, int booking_id, String image
});




}
/// @nodoc
class _$BookingImageCopyWithImpl<$Res>
    implements $BookingImageCopyWith<$Res> {
  _$BookingImageCopyWithImpl(this._self, this._then);

  final BookingImage _self;
  final $Res Function(BookingImage) _then;

/// Create a copy of BookingImage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? user_id = null,Object? booking_id = null,Object? image = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,user_id: null == user_id ? _self.user_id : user_id // ignore: cast_nullable_to_non_nullable
as int,booking_id: null == booking_id ? _self.booking_id : booking_id // ignore: cast_nullable_to_non_nullable
as int,image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BookingImage].
extension BookingImagePatterns on BookingImage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingImage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingImage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingImage value)  $default,){
final _that = this;
switch (_that) {
case _BookingImage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingImage value)?  $default,){
final _that = this;
switch (_that) {
case _BookingImage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int user_id,  int booking_id,  String image)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingImage() when $default != null:
return $default(_that.id,_that.user_id,_that.booking_id,_that.image);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int user_id,  int booking_id,  String image)  $default,) {final _that = this;
switch (_that) {
case _BookingImage():
return $default(_that.id,_that.user_id,_that.booking_id,_that.image);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int user_id,  int booking_id,  String image)?  $default,) {final _that = this;
switch (_that) {
case _BookingImage() when $default != null:
return $default(_that.id,_that.user_id,_that.booking_id,_that.image);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BookingImage implements BookingImage {
  const _BookingImage({this.id = 0, this.user_id = 0, this.booking_id = 0, this.image = ""});
  factory _BookingImage.fromJson(Map<String, dynamic> json) => _$BookingImageFromJson(json);

@override@JsonKey() final  int id;
@override@JsonKey() final  int user_id;
@override@JsonKey() final  int booking_id;
@override@JsonKey() final  String image;

/// Create a copy of BookingImage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingImageCopyWith<_BookingImage> get copyWith => __$BookingImageCopyWithImpl<_BookingImage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookingImageToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingImage&&(identical(other.id, id) || other.id == id)&&(identical(other.user_id, user_id) || other.user_id == user_id)&&(identical(other.booking_id, booking_id) || other.booking_id == booking_id)&&(identical(other.image, image) || other.image == image));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,user_id,booking_id,image);

@override
String toString() {
  return 'BookingImage(id: $id, user_id: $user_id, booking_id: $booking_id, image: $image)';
}


}

/// @nodoc
abstract mixin class _$BookingImageCopyWith<$Res> implements $BookingImageCopyWith<$Res> {
  factory _$BookingImageCopyWith(_BookingImage value, $Res Function(_BookingImage) _then) = __$BookingImageCopyWithImpl;
@override @useResult
$Res call({
 int id, int user_id, int booking_id, String image
});




}
/// @nodoc
class __$BookingImageCopyWithImpl<$Res>
    implements _$BookingImageCopyWith<$Res> {
  __$BookingImageCopyWithImpl(this._self, this._then);

  final _BookingImage _self;
  final $Res Function(_BookingImage) _then;

/// Create a copy of BookingImage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? user_id = null,Object? booking_id = null,Object? image = null,}) {
  return _then(_BookingImage(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,user_id: null == user_id ? _self.user_id : user_id // ignore: cast_nullable_to_non_nullable
as int,booking_id: null == booking_id ? _self.booking_id : booking_id // ignore: cast_nullable_to_non_nullable
as int,image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
