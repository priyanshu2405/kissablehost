// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'remove_image_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RemoveImageBody _$RemoveImageBodyFromJson(Map<String, dynamic> json) =>
    _RemoveImageBody(image_id: (json['image_id'] as num).toInt());

Map<String, dynamic> _$RemoveImageBodyToJson(_RemoveImageBody instance) =>
    <String, dynamic>{'image_id': instance.image_id};

_RemoveImageResponse _$RemoveImageResponseFromJson(Map<String, dynamic> json) =>
    _RemoveImageResponse(
      statusCode: (json['statusCode'] as num?)?.toInt() ?? 0,
      status: json['status'] as bool? ?? false,
      message: json['message'] as String? ?? "",
      error: json['error'] as String?,
    );

Map<String, dynamic> _$RemoveImageResponseToJson(
  _RemoveImageResponse instance,
) => <String, dynamic>{
  'statusCode': instance.statusCode,
  'status': instance.status,
  'message': instance.message,
  'error': instance.error,
};
