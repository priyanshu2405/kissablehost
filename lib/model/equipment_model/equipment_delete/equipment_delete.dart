import 'package:freezed_annotation/freezed_annotation.dart';

part 'equipment_delete.freezed.dart';
part 'equipment_delete.g.dart';

/// Request model
@freezed
abstract class EquipmentDeleteRequest with _$EquipmentDeleteRequest {
  factory EquipmentDeleteRequest({
    /// API expects `unique_id` not `equipment_id`
    @JsonKey(name: 'unique_id') required String uniqueId,
  }) = _EquipmentDeleteRequest;

  factory EquipmentDeleteRequest.fromJson(Map<String, dynamic> json) =>
      _$EquipmentDeleteRequestFromJson(json);
}

/// Response model
@freezed
abstract class EquipmentDeleteResponse with _$EquipmentDeleteResponse {
  factory EquipmentDeleteResponse({
    @Default(0) @JsonKey(name: 'status_code') int statusCode,
    @Default(false) bool status,
    @Default('') String message,
    @Default([]) dynamic data,
  }) = _EquipmentDeleteResponse;

  factory EquipmentDeleteResponse.fromJson(Map<String, dynamic> json) =>
      _$EquipmentDeleteResponseFromJson(json);
}
