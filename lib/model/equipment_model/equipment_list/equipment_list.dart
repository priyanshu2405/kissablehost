import 'package:freezed_annotation/freezed_annotation.dart';

part 'equipment_list.freezed.dart';
part 'equipment_list.g.dart';

@freezed
abstract class EquipmentListResponse with _$EquipmentListResponse {
  factory EquipmentListResponse({
    @Default(0) int status_code,
    @Default(false) bool status,
    @Default('') String message,
    List<EquipmentData>? data,
  }) = _EquipmentListResponse;

  factory EquipmentListResponse.fromJson(Map<String, dynamic> json) =>
      _$EquipmentListResponseFromJson(json);
}

@freezed
abstract class EquipmentData with _$EquipmentData {
  factory EquipmentData({
    @Default(0) int id,
    @Default('') String name,
  }) = _EquipmentData;

  factory EquipmentData.fromJson(Map<String, dynamic> json) =>
      _$EquipmentDataFromJson(json);
}

// import 'package:freezed_annotation/freezed_annotation.dart';
//
// part 'equipment_list_model.freezed.dart';
// part 'equipment_list_model.g.dart';
//
// @freezed
// abstract class EquipmentListResponse with _$EquipmentListResponse {
//   factory EquipmentListResponse({
//     @Default(0) int status_code,
//     @Default(false) bool status,
//     @Default('') String message,
//     List<EquipmentData>? data,
//   }) = _EquipmentListResponse;
//
//   factory EquipmentListResponse.fromJson(Map<String, dynamic> json) =>
//       _$EquipmentListResponseFromJson(json);
// }
//
// @freezed
// abstract class EquipmentData with _$EquipmentData {
//   factory EquipmentData({
//     @Default(0) int id,
//     @Default('') String name,
//   }) = _EquipmentData;
//
//   factory EquipmentData.fromJson(Map<String, dynamic> json) =>
//       _$EquipmentDataFromJson(json);
// }