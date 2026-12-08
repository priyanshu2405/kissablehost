// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'EquipmentRequestList.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EquipmentRequestListResponse _$EquipmentRequestListResponseFromJson(
  Map<String, dynamic> json,
) => _EquipmentRequestListResponse(
  status_code: (json['status_code'] as num?)?.toInt() ?? 0,
  status: json['status'] as bool? ?? false,
  message: json['message'] as String? ?? '',
  data: (json['data'] as List<dynamic>?)
      ?.map((e) => EquipmentRequestData.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$EquipmentRequestListResponseToJson(
  _EquipmentRequestListResponse instance,
) => <String, dynamic>{
  'status_code': instance.status_code,
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

_EquipmentRequestData _$EquipmentRequestDataFromJson(
  Map<String, dynamic> json,
) => _EquipmentRequestData(
  unique_id: json['unique_id'] as String,
  item_count: (json['item_count'] as num).toInt(),
  date: json['date'] as String,
  status: json['status'] as String,
);

Map<String, dynamic> _$EquipmentRequestDataToJson(
  _EquipmentRequestData instance,
) => <String, dynamic>{
  'unique_id': instance.unique_id,
  'item_count': instance.item_count,
  'date': instance.date,
  'status': instance.status,
};
