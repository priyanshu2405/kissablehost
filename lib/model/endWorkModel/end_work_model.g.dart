// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'end_work_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EndWorkBody _$EndWorkBodyFromJson(Map<String, dynamic> json) => _EndWorkBody(
  user_id: json['user_id'] as String,
  booking_id: json['booking_id'] as String,
  latitude: (json['latitude'] as num).toDouble(),
  longitude: (json['longitude'] as num).toDouble(),
);

Map<String, dynamic> _$EndWorkBodyToJson(_EndWorkBody instance) =>
    <String, dynamic>{
      'user_id': instance.user_id,
      'booking_id': instance.booking_id,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
    };

_EndWorkResponse _$EndWorkResponseFromJson(Map<String, dynamic> json) =>
    _EndWorkResponse(
      status_code: (json['status_code'] as num?)?.toInt() ?? 0,
      status: json['status'] as bool? ?? false,
      message: json['message'] as String? ?? "",
      error: json['error'] as String?,
      data: json['data'] == null
          ? null
          : WorkProgress.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$EndWorkResponseToJson(_EndWorkResponse instance) =>
    <String, dynamic>{
      'status_code': instance.status_code,
      'status': instance.status,
      'message': instance.message,
      'error': instance.error,
      'data': instance.data,
    };
