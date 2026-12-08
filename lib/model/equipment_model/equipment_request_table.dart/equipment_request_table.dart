import 'package:freezed_annotation/freezed_annotation.dart';

part 'equipment_request_table.freezed.dart';
part 'equipment_request_table.g.dart';

@freezed
abstract class EquipmentRequestDetailsResponse with _$EquipmentRequestDetailsResponse {
  factory EquipmentRequestDetailsResponse({
    @Default(0) int status_code,
    @Default(false) bool status,
    @Default('') String message,
    EquipmentRequestDetailsData? data,
  }) = _EquipmentRequestDetailsResponse;

  factory EquipmentRequestDetailsResponse.fromJson(Map<String, dynamic> json) =>
      _$EquipmentRequestDetailsResponseFromJson(json);
}

@freezed
abstract class EquipmentRequestDetailsData with _$EquipmentRequestDetailsData {
  factory EquipmentRequestDetailsData({
    required String unique_id,
    required List<EquipmentItem> items,
  }) = _EquipmentRequestDetailsData;

  factory EquipmentRequestDetailsData.fromJson(Map<String, dynamic> json) =>
      _$EquipmentRequestDetailsDataFromJson(json);
}

@freezed
abstract class EquipmentItem with _$EquipmentItem {
  factory EquipmentItem({
    required int id,
    required String name,
    required int quantity,
    required int quantity_approved,
  }) = _EquipmentItem;

  factory EquipmentItem.fromJson(Map<String, dynamic> json) =>
      _$EquipmentItemFromJson(json);
}