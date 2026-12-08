// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'waiverFormModel.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WaiverFormResponse _$WaiverFormResponseFromJson(Map<String, dynamic> json) =>
    _WaiverFormResponse(
      status: json['status'] as bool? ?? false,
      message: json['message'] as String? ?? '',
      data: json['data'] == null
          ? null
          : WaiverFormData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$WaiverFormResponseToJson(_WaiverFormResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

_WaiverFormData _$WaiverFormDataFromJson(Map<String, dynamic> json) =>
    _WaiverFormData(
      id: (json['id'] as num?)?.toInt() ?? 0,
      your_name: json['your_name'] as String? ?? '',
      city: json['city'] as String? ?? '',
      phone_no: json['phone_no'] as String? ?? '',
      pet_name: json['pet_name'] as String? ?? '',
      age: (json['age'] as num?)?.toInt() ?? 0,
      breed: json['breed'] as String? ?? '',
      health: json['health'] as String? ?? '',
      email: json['email'] as String? ?? '',
      date: json['date'] as String? ?? '',
      signature: json['signature'] as String? ?? '',
      url: json['url'] as String? ?? '',
    );

Map<String, dynamic> _$WaiverFormDataToJson(_WaiverFormData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'your_name': instance.your_name,
      'city': instance.city,
      'phone_no': instance.phone_no,
      'pet_name': instance.pet_name,
      'age': instance.age,
      'breed': instance.breed,
      'health': instance.health,
      'email': instance.email,
      'date': instance.date,
      'signature': instance.signature,
      'url': instance.url,
    };
