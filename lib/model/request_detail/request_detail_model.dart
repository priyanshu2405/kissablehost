import 'package:freezed_annotation/freezed_annotation.dart';

import '../request_model/request_model.dart';

part 'request_detail_model.freezed.dart';
part 'request_detail_model.g.dart';

/// Response for request-detail
@freezed
abstract class RequestDetailResponse with _$RequestDetailResponse {
  const factory RequestDetailResponse({
    @Default(0) int statusCode,
    @Default(false) bool status,
    @Default("") String message,
    RequestDetailData? data, // This contains the actual data
  }) = _RequestDetailResponse;

  factory RequestDetailResponse.fromJson(Map<String, dynamic> json) =>
      _$RequestDetailResponseFromJson(json);
}

/// Data object for request-detail
@freezed
abstract class RequestDetailData with _$RequestDetailData {
  const factory RequestDetailData({
    /// Booking id that was requested — a PET booking for multi-pet orders
    @Default(0) int id,
    @Default(0) int host_id,
    @Default("") String order_no,
    @Default("") String city,
    @Default("") String date_time,
    @Default("") String status,
    List<BookingImage>? before_image,
    List<BookingImage>? after_image,

    /// Order level context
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

    /// The requested pet
    @Default(0) int pet_index,
    @Default("") String pet_name,

    /// Every pet of the order, with its own images
    @Default(<PetData>[]) List<PetData> pets,
    @Default(<PetData>[]) List<PetData> order_pets,
  }) = _RequestDetailData;


  factory RequestDetailData.fromJson(Map<String, dynamic> json) =>
      _$RequestDetailDataFromJson(json);
}

/// Model for booking images
@freezed
abstract class BookingImage with _$BookingImage {
  const factory BookingImage({
    @Default(0) int id,
    @Default(0) int user_id,
    @Default(0) int booking_id,
    @Default("") String image,
  }) = _BookingImage;

  factory BookingImage.fromJson(Map<String, dynamic> json) =>
      _$BookingImageFromJson(json);
}