import 'package:freezed_annotation/freezed_annotation.dart';

part 'assign_user_model.freezed.dart';
part 'assign_user_model.g.dart';

@freezed
abstract class AssignUserResponse with _$AssignUserResponse {
  const factory AssignUserResponse({
    @Default(false) bool success,
    @Default("") String type,
    @Default("") String message,
    AssignUserData? data,
  }) = _AssignUserResponse;

  factory AssignUserResponse.fromJson(Map<String, dynamic> json) =>
      _$AssignUserResponseFromJson(json);
}

/// Order level result of an assign — the API always answers with the whole
/// order, even when a single pet id was sent.
@freezed
abstract class AssignUserData with _$AssignUserData {
  const factory AssignUserData({
    /// ORDER id, even if a pet id was sent
    @Default(0) int booking_id,
    @Default(0) int assigned_count,
    @Default(0) int pet_count,
    @Default("") String pet_names,
    @Default(<AssignedPet>[]) List<AssignedPet> pets,
  }) = _AssignUserData;

  factory AssignUserData.fromJson(Map<String, dynamic> json) =>
      _$AssignUserDataFromJson(json);
}

/// A pet touched by the assign call
@freezed
abstract class AssignedPet with _$AssignedPet {
  const factory AssignedPet({
    @Default(0) int booking_id,
    @Default("") String pet_name,
    @Default("") String slot_time,
    @Default("") String status,
  }) = _AssignedPet;

  factory AssignedPet.fromJson(Map<String, dynamic> json) =>
      _$AssignedPetFromJson(json);
}
