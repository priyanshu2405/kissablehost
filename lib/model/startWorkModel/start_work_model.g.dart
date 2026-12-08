// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'start_work_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StartWorkBody _$StartWorkBodyFromJson(Map<String, dynamic> json) =>
    _StartWorkBody(
      user_id: json['user_id'] as String,
      booking_id: json['booking_id'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
    );

Map<String, dynamic> _$StartWorkBodyToJson(_StartWorkBody instance) =>
    <String, dynamic>{
      'user_id': instance.user_id,
      'booking_id': instance.booking_id,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
    };

_StartWorkResponse _$StartWorkResponseFromJson(Map<String, dynamic> json) =>
    _StartWorkResponse(
      status_code: (json['status_code'] as num?)?.toInt() ?? 0,
      status: json['status'] as bool? ?? false,
      message: json['message'] as String? ?? "",
      error: json['error'] as String?,
      data: json['data'] == null
          ? null
          : WorkProgress.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$StartWorkResponseToJson(_StartWorkResponse instance) =>
    <String, dynamic>{
      'status_code': instance.status_code,
      'status': instance.status,
      'message': instance.message,
      'error': instance.error,
      'data': instance.data,
    };

_WorkProgress _$WorkProgressFromJson(Map<String, dynamic> json) =>
    _WorkProgress(
      booking_id: (json['booking_id'] as num?)?.toInt() ?? 0,
      pet_index: (json['pet_index'] as num?)?.toInt() ?? 0,
      pet_count: (json['pet_count'] as num?)?.toInt() ?? 0,
      pets_remaining: (json['pets_remaining'] as num?)?.toInt() ?? 0,
      is_last_pet: json['is_last_pet'] as bool? ?? false,
    );

Map<String, dynamic> _$WorkProgressToJson(_WorkProgress instance) =>
    <String, dynamic>{
      'booking_id': instance.booking_id,
      'pet_index': instance.pet_index,
      'pet_count': instance.pet_count,
      'pets_remaining': instance.pets_remaining,
      'is_last_pet': instance.is_last_pet,
    };
