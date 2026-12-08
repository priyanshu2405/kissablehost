// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_equipment_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UpdateEquipmentRequestResponse _$UpdateEquipmentRequestResponseFromJson(
  Map<String, dynamic> json,
) => _UpdateEquipmentRequestResponse(
  statusCode: (json['status_code'] as num).toInt(),
  status: json['status'] as bool,
  message: json['message'] as String,
  data: json['data'] as List<dynamic>?,
);

Map<String, dynamic> _$UpdateEquipmentRequestResponseToJson(
  _UpdateEquipmentRequestResponse instance,
) => <String, dynamic>{
  'status_code': instance.statusCode,
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

_UpdateEquipmentRequestItem _$UpdateEquipmentRequestItemFromJson(
  Map<String, dynamic> json,
) => _UpdateEquipmentRequestItem(
  id: (json['id'] as num?)?.toInt(),
  equipmentId: (json['equipment_id'] as num).toInt(),
  quantity: (json['quantity'] as num).toInt(),
);

Map<String, dynamic> _$UpdateEquipmentRequestItemToJson(
  _UpdateEquipmentRequestItem instance,
) => <String, dynamic>{
  'id': instance.id,
  'equipment_id': instance.equipmentId,
  'quantity': instance.quantity,
};
