// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'equipment_delete.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EquipmentDeleteRequest _$EquipmentDeleteRequestFromJson(
  Map<String, dynamic> json,
) => _EquipmentDeleteRequest(uniqueId: json['unique_id'] as String);

Map<String, dynamic> _$EquipmentDeleteRequestToJson(
  _EquipmentDeleteRequest instance,
) => <String, dynamic>{'unique_id': instance.uniqueId};

_EquipmentDeleteResponse _$EquipmentDeleteResponseFromJson(
  Map<String, dynamic> json,
) => _EquipmentDeleteResponse(
  statusCode: (json['status_code'] as num?)?.toInt() ?? 0,
  status: json['status'] as bool? ?? false,
  message: json['message'] as String? ?? '',
  data: json['data'] ?? const [],
);

Map<String, dynamic> _$EquipmentDeleteResponseToJson(
  _EquipmentDeleteResponse instance,
) => <String, dynamic>{
  'status_code': instance.statusCode,
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};
