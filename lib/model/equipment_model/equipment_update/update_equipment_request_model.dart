import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_equipment_request_model.freezed.dart';
part 'update_equipment_request_model.g.dart';

@freezed
abstract class UpdateEquipmentRequestResponse with _$UpdateEquipmentRequestResponse {
  factory UpdateEquipmentRequestResponse({
    @JsonKey(name: 'status_code') required int statusCode,
    required bool status,
    required String message,
    List<dynamic>? data,
  }) = _UpdateEquipmentRequestResponse;

  factory UpdateEquipmentRequestResponse.fromJson(Map<String, dynamic> json) =>
      _$UpdateEquipmentRequestResponseFromJson(json);
}

@freezed
abstract class UpdateEquipmentRequestItem with _$UpdateEquipmentRequestItem {
  factory UpdateEquipmentRequestItem({
    int? id, // Can be null for new items
    @JsonKey(name: 'equipment_id') required int equipmentId,
    required int quantity,
  }) = _UpdateEquipmentRequestItem;

  factory UpdateEquipmentRequestItem.fromJson(Map<String, dynamic> json) =>
      _$UpdateEquipmentRequestItemFromJson(json);
}