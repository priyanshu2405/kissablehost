// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contact_us_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ContactUsRequestBody _$ContactUsRequestBodyFromJson(
  Map<String, dynamic> json,
) => _ContactUsRequestBody(
  name: json['name'] as String,
  email: json['email'] as String,
  phone: json['phone'] as String,
  message: json['message'] as String,
);

Map<String, dynamic> _$ContactUsRequestBodyToJson(
  _ContactUsRequestBody instance,
) => <String, dynamic>{
  'name': instance.name,
  'email': instance.email,
  'phone': instance.phone,
  'message': instance.message,
};

_ContactUsResponse _$ContactUsResponseFromJson(Map<String, dynamic> json) =>
    _ContactUsResponse(
      statusCode: (json['statusCode'] as num?)?.toInt() ?? 0,
      status: json['status'] as bool? ?? false,
      message: json['message'] as String? ?? "",
      data: json['data'] as List<dynamic>? ?? const [],
    );

Map<String, dynamic> _$ContactUsResponseToJson(_ContactUsResponse instance) =>
    <String, dynamic>{
      'statusCode': instance.statusCode,
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };
