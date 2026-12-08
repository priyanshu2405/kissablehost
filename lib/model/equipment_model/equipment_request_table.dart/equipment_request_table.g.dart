// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'equipment_request_table.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EquipmentRequestDetailsResponse _$EquipmentRequestDetailsResponseFromJson(
  Map<String, dynamic> json,
) => _EquipmentRequestDetailsResponse(
  status_code: (json['status_code'] as num?)?.toInt() ?? 0,
  status: json['status'] as bool? ?? false,
  message: json['message'] as String? ?? '',
  data: json['data'] == null
      ? null
      : EquipmentRequestDetailsData.fromJson(
          json['data'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$EquipmentRequestDetailsResponseToJson(
  _EquipmentRequestDetailsResponse instance,
) => <String, dynamic>{
  'status_code': instance.status_code,
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

_EquipmentRequestDetailsData _$EquipmentRequestDetailsDataFromJson(
  Map<String, dynamic> json,
) => _EquipmentRequestDetailsData(
  unique_id: json['unique_id'] as String,
  items: (json['items'] as List<dynamic>)
      .map((e) => EquipmentItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$EquipmentRequestDetailsDataToJson(
  _EquipmentRequestDetailsData instance,
) => <String, dynamic>{
  'unique_id': instance.unique_id,
  'items': instance.items,
};

_EquipmentItem _$EquipmentItemFromJson(Map<String, dynamic> json) =>
    _EquipmentItem(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      quantity: (json['quantity'] as num).toInt(),
      quantity_approved: (json['quantity_approved'] as num).toInt(),
    );

Map<String, dynamic> _$EquipmentItemToJson(_EquipmentItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'quantity': instance.quantity,
      'quantity_approved': instance.quantity_approved,
    };
