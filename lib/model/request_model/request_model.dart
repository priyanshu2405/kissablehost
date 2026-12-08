import 'package:freezed_annotation/freezed_annotation.dart';

part 'request_model.freezed.dart';
part 'request_model.g.dart';
/// Request body for new-requests
@freezed
abstract class NewRequestBody with _$NewRequestBody {
  factory NewRequestBody({
    @Default("0") String type, // 1 = New Requests, 2 = Completed Requests
  }) = _NewRequestBody;

  factory NewRequestBody.fromJson(Map<String, dynamic> json) =>
      _$NewRequestBodyFromJson(json);
}

/// Response for new-requests
@freezed
abstract class NewRequestResponse with _$NewRequestResponse {
  factory NewRequestResponse({
    @Default(0) int statusCode,
    @Default(false) bool status,
    @Default("") String message,
    @Default([]) List<RequestData> data,
  }) = _NewRequestResponse;

  factory NewRequestResponse.fromJson(Map<String, dynamic> json) =>
      _$NewRequestResponseFromJson(json);
}

/// Each request item (one order — may contain multiple pets)
@freezed
abstract class RequestData with _$RequestData {
  factory RequestData({
    @Default(0) int id,
    @Default("") String order_no,
    @Default("") String name,
    @Default("") String email,
    @Default("") String phone_no,
    @Default("") String location,
    @Default("") String date_time,

    /// Multi-pet order fields
    String? booking_group_id,
    @Default("") String appointment_date,
    @Default(0) int pet_count,
    @Default("") String pet_names,
    @Default(false) bool is_multi_pet,
    @Default(0) int pets_completed,
    @Default(0) int pets_remaining,
    @Default("") String order_status,
    @Default(false) bool order_completed,
    @Default(0) int is_accepted,
    @Default(false) bool needs_response,

    /// Primary/next pet (kept for backward compatibility)
    @Default("") String pet_name,
    @Default("") String breed,
    @Default(dynamic) dynamic age,
    @Default("") String health,

    /// All pets belonging to this order
    @Default(<PetData>[]) List<PetData> pets,
  }) = _RequestData;

  factory RequestData.fromJson(Map<String, dynamic> json) =>
      _$RequestDataFromJson(json);
}

/// A single pet inside an order
@freezed
abstract class PetData with _$PetData {
  factory PetData({
    @Default(0) int booking_id,
    @Default(0) int pet_index,
    @Default("") String pet_name,
    @Default("") String breed,
    dynamic age,
    @Default("") String health,
    @Default(0) int slot_id,
    @Default("") String slot_time,
    @Default("") String status,
    @Default(false) bool is_completed,
    @Default(0) int is_accepted,

    /// Images uploaded for this pet (request-detail only)
    @Default(<PetImage>[]) List<PetImage> before_image,
    @Default(<PetImage>[]) List<PetImage> after_image,
  }) = _PetData;

  factory PetData.fromJson(Map<String, dynamic> json) =>
      _$PetDataFromJson(json);
}

/// Image attached to a single pet
@freezed
abstract class PetImage with _$PetImage {
  factory PetImage({
    @Default(0) int id,
    @Default("") String image,
  }) = _PetImage;

  factory PetImage.fromJson(Map<String, dynamic> json) =>
      _$PetImageFromJson(json);
}
