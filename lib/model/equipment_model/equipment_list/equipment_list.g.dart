// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'equipment_list.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EquipmentListResponse _$EquipmentListResponseFromJson(
  Map<String, dynamic> json,
) => _EquipmentListResponse(
  status_code: (json['status_code'] as num?)?.toInt() ?? 0,
  status: json['status'] as bool? ?? false,
  message: json['message'] as String? ?? '',
  data: (json['data'] as List<dynamic>?)
      ?.map((e) => EquipmentData.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$EquipmentListResponseToJson(
  _EquipmentListResponse instance,
) => <String, dynamic>{
  'status_code': instance.status_code,
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

_EquipmentData _$EquipmentDataFromJson(Map<String, dynamic> json) =>
    _EquipmentData(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name'] as String? ?? '',
    );

Map<String, dynamic> _$EquipmentDataToJson(_EquipmentData instance) =>
    <String, dynamic>{'id': instance.id, 'name': instance.name};
