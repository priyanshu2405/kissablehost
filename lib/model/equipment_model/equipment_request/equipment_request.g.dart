// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'equipment_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EquipmentRequestSend _$EquipmentRequestSendFromJson(
  Map<String, dynamic> json,
) => _EquipmentRequestSend(
  items: (json['items'] as List<dynamic>)
      .map((e) => EquipmentRequestItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$EquipmentRequestSendToJson(
  _EquipmentRequestSend instance,
) => <String, dynamic>{'items': instance.items};

_EquipmentRequestItem _$EquipmentRequestItemFromJson(
  Map<String, dynamic> json,
) => _EquipmentRequestItem(
  equipment_id: (json['equipment_id'] as num).toInt(),
  quantity: (json['quantity'] as num).toInt(),
);

Map<String, dynamic> _$EquipmentRequestItemToJson(
  _EquipmentRequestItem instance,
) => <String, dynamic>{
  'equipment_id': instance.equipment_id,
  'quantity': instance.quantity,
};

_EquipmentRequestResponse _$EquipmentRequestResponseFromJson(
  Map<String, dynamic> json,
) => _EquipmentRequestResponse(
  status_code: (json['status_code'] as num?)?.toInt() ?? 0,
  status: json['status'] as bool? ?? false,
  message: json['message'] as String? ?? '',
  data: json['data'],
);

Map<String, dynamic> _$EquipmentRequestResponseToJson(
  _EquipmentRequestResponse instance,
) => <String, dynamic>{
  'status_code': instance.status_code,
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};
