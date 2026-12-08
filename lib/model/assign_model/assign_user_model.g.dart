// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assign_user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AssignUserResponse _$AssignUserResponseFromJson(Map<String, dynamic> json) =>
    _AssignUserResponse(
      success: json['success'] as bool? ?? false,
      type: json['type'] as String? ?? "",
      message: json['message'] as String? ?? "",
      data: json['data'] == null
          ? null
          : AssignUserData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AssignUserResponseToJson(_AssignUserResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'type': instance.type,
      'message': instance.message,
      'data': instance.data,
    };

_AssignUserData _$AssignUserDataFromJson(Map<String, dynamic> json) =>
    _AssignUserData(
      booking_id: (json['booking_id'] as num?)?.toInt() ?? 0,
      assigned_count: (json['assigned_count'] as num?)?.toInt() ?? 0,
      pet_count: (json['pet_count'] as num?)?.toInt() ?? 0,
      pet_names: json['pet_names'] as String? ?? "",
      pets:
          (json['pets'] as List<dynamic>?)
              ?.map((e) => AssignedPet.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AssignedPet>[],
    );

Map<String, dynamic> _$AssignUserDataToJson(_AssignUserData instance) =>
    <String, dynamic>{
      'booking_id': instance.booking_id,
      'assigned_count': instance.assigned_count,
      'pet_count': instance.pet_count,
      'pet_names': instance.pet_names,
      'pets': instance.pets,
    };

_AssignedPet _$AssignedPetFromJson(Map<String, dynamic> json) => _AssignedPet(
  booking_id: (json['booking_id'] as num?)?.toInt() ?? 0,
  pet_name: json['pet_name'] as String? ?? "",
  slot_time: json['slot_time'] as String? ?? "",
  status: json['status'] as String? ?? "",
);

Map<String, dynamic> _$AssignedPetToJson(_AssignedPet instance) =>
    <String, dynamic>{
      'booking_id': instance.booking_id,
      'pet_name': instance.pet_name,
      'slot_time': instance.slot_time,
      'status': instance.status,
    };
