// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upload_image_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UploadImageRequestBody _$UploadImageRequestBodyFromJson(
  Map<String, dynamic> json,
) => _UploadImageRequestBody(
  type: json['type'] as String,
  booking_id: json['booking_id'] as String,
);

Map<String, dynamic> _$UploadImageRequestBodyToJson(
  _UploadImageRequestBody instance,
) => <String, dynamic>{
  'type': instance.type,
  'booking_id': instance.booking_id,
};

_UploadImageResponse _$UploadImageResponseFromJson(Map<String, dynamic> json) =>
    _UploadImageResponse(
      status_code: (json['status_code'] as num?)?.toInt() ?? 0,
      status: json['status'] as bool? ?? false,
      message: json['message'] as String? ?? "",
      data: json['data'] as List<dynamic>? ?? const [],
    );

Map<String, dynamic> _$UploadImageResponseToJson(
  _UploadImageResponse instance,
) => <String, dynamic>{
  'status_code': instance.status_code,
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};
