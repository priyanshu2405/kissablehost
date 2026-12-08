// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'equipment_updated_request_details.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EquipmentUpdatedRequestDetails _$EquipmentUpdatedRequestDetailsFromJson(
  Map<String, dynamic> json,
) => _EquipmentUpdatedRequestDetails(
  statusCode: (json['status_code'] as num).toInt(),
  status: json['status'] as bool,
  message: json['message'] as String,
  data: (json['data'] as List<dynamic>?)
      ?.map((e) => EquipmentRequestDetail.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$EquipmentUpdatedRequestDetailsToJson(
  _EquipmentUpdatedRequestDetails instance,
) => <String, dynamic>{
  'status_code': instance.statusCode,
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

_EquipmentRequestDetail _$EquipmentRequestDetailFromJson(
  Map<String, dynamic> json,
) => _EquipmentRequestDetail(
  id: (json['id'] as num).toInt(),
  equipmentId: (json['equipment_id'] as num).toInt(),
  quantity: (json['quantity'] as num).toInt(),
);

Map<String, dynamic> _$EquipmentRequestDetailToJson(
  _EquipmentRequestDetail instance,
) => <String, dynamic>{
  'id': instance.id,
  'equipment_id': instance.equipmentId,
  'quantity': instance.quantity,
};
