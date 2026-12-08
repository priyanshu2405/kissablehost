// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NewRequestBody _$NewRequestBodyFromJson(Map<String, dynamic> json) =>
    _NewRequestBody(type: json['type'] as String? ?? "0");

Map<String, dynamic> _$NewRequestBodyToJson(_NewRequestBody instance) =>
    <String, dynamic>{'type': instance.type};

_NewRequestResponse _$NewRequestResponseFromJson(Map<String, dynamic> json) =>
    _NewRequestResponse(
      statusCode: (json['statusCode'] as num?)?.toInt() ?? 0,
      status: json['status'] as bool? ?? false,
      message: json['message'] as String? ?? "",
      data:
          (json['data'] as List<dynamic>?)
              ?.map((e) => RequestData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$NewRequestResponseToJson(_NewRequestResponse instance) =>
    <String, dynamic>{
      'statusCode': instance.statusCode,
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

_RequestData _$RequestDataFromJson(Map<String, dynamic> json) => _RequestData(
  id: (json['id'] as num?)?.toInt() ?? 0,
  order_no: json['order_no'] as String? ?? "",
  name: json['name'] as String? ?? "",
  email: json['email'] as String? ?? "",
  phone_no: json['phone_no'] as String? ?? "",
  location: json['location'] as String? ?? "",
  date_time: json['date_time'] as String? ?? "",
  booking_group_id: json['booking_group_id'] as String?,
  appointment_date: json['appointment_date'] as String? ?? "",
  pet_count: (json['pet_count'] as num?)?.toInt() ?? 0,
  pet_names: json['pet_names'] as String? ?? "",
  is_multi_pet: json['is_multi_pet'] as bool? ?? false,
  pets_completed: (json['pets_completed'] as num?)?.toInt() ?? 0,
  pets_remaining: (json['pets_remaining'] as num?)?.toInt() ?? 0,
  order_status: json['order_status'] as String? ?? "",
  order_completed: json['order_completed'] as bool? ?? false,
  is_accepted: (json['is_accepted'] as num?)?.toInt() ?? 0,
  needs_response: json['needs_response'] as bool? ?? false,
  pet_name: json['pet_name'] as String? ?? "",
  breed: json['breed'] as String? ?? "",
  age: json['age'] ?? dynamic,
  health: json['health'] as String? ?? "",
  pets:
      (json['pets'] as List<dynamic>?)
          ?.map((e) => PetData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <PetData>[],
);

Map<String, dynamic> _$RequestDataToJson(_RequestData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'order_no': instance.order_no,
      'name': instance.name,
      'email': instance.email,
      'phone_no': instance.phone_no,
      'location': instance.location,
      'date_time': instance.date_time,
      'booking_group_id': instance.booking_group_id,
      'appointment_date': instance.appointment_date,
      'pet_count': instance.pet_count,
      'pet_names': instance.pet_names,
      'is_multi_pet': instance.is_multi_pet,
      'pets_completed': instance.pets_completed,
      'pets_remaining': instance.pets_remaining,
      'order_status': instance.order_status,
      'order_completed': instance.order_completed,
      'is_accepted': instance.is_accepted,
      'needs_response': instance.needs_response,
      'pet_name': instance.pet_name,
      'breed': instance.breed,
      'age': instance.age,
      'health': instance.health,
      'pets': instance.pets,
    };

_PetData _$PetDataFromJson(Map<String, dynamic> json) => _PetData(
  booking_id: (json['booking_id'] as num?)?.toInt() ?? 0,
  pet_index: (json['pet_index'] as num?)?.toInt() ?? 0,
  pet_name: json['pet_name'] as String? ?? "",
  breed: json['breed'] as String? ?? "",
  age: json['age'],
  health: json['health'] as String? ?? "",
  slot_id: (json['slot_id'] as num?)?.toInt() ?? 0,
  slot_time: json['slot_time'] as String? ?? "",
  status: json['status'] as String? ?? "",
  is_completed: json['is_completed'] as bool? ?? false,
  is_accepted: (json['is_accepted'] as num?)?.toInt() ?? 0,
  before_image:
      (json['before_image'] as List<dynamic>?)
          ?.map((e) => PetImage.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <PetImage>[],
  after_image:
      (json['after_image'] as List<dynamic>?)
          ?.map((e) => PetImage.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <PetImage>[],
);

Map<String, dynamic> _$PetDataToJson(_PetData instance) => <String, dynamic>{
  'booking_id': instance.booking_id,
  'pet_index': instance.pet_index,
  'pet_name': instance.pet_name,
  'breed': instance.breed,
  'age': instance.age,
  'health': instance.health,
  'slot_id': instance.slot_id,
  'slot_time': instance.slot_time,
  'status': instance.status,
  'is_completed': instance.is_completed,
  'is_accepted': instance.is_accepted,
  'before_image': instance.before_image,
  'after_image': instance.after_image,
};

_PetImage _$PetImageFromJson(Map<String, dynamic> json) => _PetImage(
  id: (json['id'] as num?)?.toInt() ?? 0,
  image: json['image'] as String? ?? "",
);

Map<String, dynamic> _$PetImageToJson(_PetImage instance) => <String, dynamic>{
  'id': instance.id,
  'image': instance.image,
};
