import 'package:freezed_annotation/freezed_annotation.dart';

part 'equipment_request.freezed.dart';
part 'equipment_request.g.dart';

@freezed
abstract class EquipmentRequestSend with _$EquipmentRequestSend {
  factory EquipmentRequestSend({
    required List<EquipmentRequestItem> items,
  }) = _EquipmentRequestSend;

  factory EquipmentRequestSend.fromJson(Map<String, dynamic> json) =>
      _$EquipmentRequestSendFromJson(json);
}

@freezed
abstract class EquipmentRequestItem with _$EquipmentRequestItem {
  factory EquipmentRequestItem({
    required int equipment_id,
    required int quantity,
  }) = _EquipmentRequestItem;

  factory EquipmentRequestItem.fromJson(Map<String, dynamic> json) =>
      _$EquipmentRequestItemFromJson(json);
}

@freezed
abstract class EquipmentRequestResponse with _$EquipmentRequestResponse {
  factory EquipmentRequestResponse({
    @Default(0) int status_code,
    @Default(false) bool status,
    @Default('') String message,
    dynamic data,
  }) = _EquipmentRequestResponse;

  factory EquipmentRequestResponse.fromJson(Map<String, dynamic> json) =>
      _$EquipmentRequestResponseFromJson(json);
}
