import 'package:freezed_annotation/freezed_annotation.dart';

part 'EquipmentRequestList.freezed.dart';
part 'EquipmentRequestList.g.dart';

@freezed
abstract class EquipmentRequestListResponse with _$EquipmentRequestListResponse {
  factory EquipmentRequestListResponse({
    @Default(0) int status_code,
    @Default(false) bool status,
    @Default('') String message,
    List<EquipmentRequestData>? data,
  }) = _EquipmentRequestListResponse;

  factory EquipmentRequestListResponse.fromJson(Map<String, dynamic> json) =>
      _$EquipmentRequestListResponseFromJson(json);
}

@freezed
abstract class EquipmentRequestData with _$EquipmentRequestData {
  factory EquipmentRequestData({
    required String unique_id, // Changed from int id to String unique_id
    required int item_count,   // Changed from int quantity to int item_count
    required String date,
    required String status,
  }) = _EquipmentRequestData;

  factory EquipmentRequestData.fromJson(Map<String, dynamic> json) =>
      _$EquipmentRequestDataFromJson(json);
}