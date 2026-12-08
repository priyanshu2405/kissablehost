import 'package:freezed_annotation/freezed_annotation.dart';

part 'equipment_updated_request_details.freezed.dart';
part 'equipment_updated_request_details.g.dart';

@freezed
abstract class EquipmentUpdatedRequestDetails with _$EquipmentUpdatedRequestDetails {
  factory EquipmentUpdatedRequestDetails({
    @JsonKey(name: 'status_code') required int statusCode,
    required bool status,
    required String message,
    List<EquipmentRequestDetail>? data,
  }) = _EquipmentUpdatedRequestDetails;

  factory EquipmentUpdatedRequestDetails.fromJson(Map<String, dynamic> json) =>
      _$EquipmentUpdatedRequestDetailsFromJson(json);
}

@freezed
abstract class EquipmentRequestDetail with _$EquipmentRequestDetail {
  factory EquipmentRequestDetail({
    required int id,
    @JsonKey(name: 'equipment_id') required int equipmentId,
    required int quantity,
  }) = _EquipmentRequestDetail;

  factory EquipmentRequestDetail.fromJson(Map<String, dynamic> json) =>
      _$EquipmentRequestDetailFromJson(json);
}