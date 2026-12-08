// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'request_detail_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RequestDetailResponse _$RequestDetailResponseFromJson(
  Map<String, dynamic> json,
) => _RequestDetailResponse(
  statusCode: (json['statusCode'] as num?)?.toInt() ?? 0,
  status: json['status'] as bool? ?? false,
  message: json['message'] as String? ?? "",
  data: json['data'] == null
      ? null
      : RequestDetailData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$RequestDetailResponseToJson(
  _RequestDetailResponse instance,
) => <String, dynamic>{
  'statusCode': instance.statusCode,
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

_RequestDetailData _$RequestDetailDataFromJson(Map<String, dynamic> json) =>
    _RequestDetailData(
      id: (json['id'] as num?)?.toInt() ?? 0,
      host_id: (json['host_id'] as num?)?.toInt() ?? 0,
      order_no: json['order_no'] as String? ?? "",
      city: json['city'] as String? ?? "",
      date_time: json['date_time'] as String? ?? "",
      status: json['status'] as String? ?? "",
      before_image: (json['before_image'] as List<dynamic>?)
          ?.map((e) => BookingImage.fromJson(e as Map<String, dynamic>))
          .toList(),
      after_image: (json['after_image'] as List<dynamic>?)
          ?.map((e) => BookingImage.fromJson(e as Map<String, dynamic>))
          .toList(),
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
      pet_index: (json['pet_index'] as num?)?.toInt() ?? 0,
      pet_name: json['pet_name'] as String? ?? "",
      pets:
          (json['pets'] as List<dynamic>?)
              ?.map((e) => PetData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <PetData>[],
      order_pets:
          (json['order_pets'] as List<dynamic>?)
              ?.map((e) => PetData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <PetData>[],
    );

Map<String, dynamic> _$RequestDetailDataToJson(_RequestDetailData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'host_id': instance.host_id,
      'order_no': instance.order_no,
      'city': instance.city,
      'date_time': instance.date_time,
      'status': instance.status,
      'before_image': instance.before_image,
      'after_image': instance.after_image,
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
      'pet_index': instance.pet_index,
      'pet_name': instance.pet_name,
      'pets': instance.pets,
      'order_pets': instance.order_pets,
    };

_BookingImage _$BookingImageFromJson(Map<String, dynamic> json) =>
    _BookingImage(
      id: (json['id'] as num?)?.toInt() ?? 0,
      user_id: (json['user_id'] as num?)?.toInt() ?? 0,
      booking_id: (json['booking_id'] as num?)?.toInt() ?? 0,
      image: json['image'] as String? ?? "",
    );

Map<String, dynamic> _$BookingImageToJson(_BookingImage instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.user_id,
      'booking_id': instance.booking_id,
      'image': instance.image,
    };
