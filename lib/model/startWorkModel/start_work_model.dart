import 'package:freezed_annotation/freezed_annotation.dart';

part 'start_work_model.freezed.dart';
part 'start_work_model.g.dart';

/// Request body for start_work
@freezed
abstract class StartWorkBody with _$StartWorkBody {
  const factory StartWorkBody({
    required String user_id,
    required String booking_id,
    required double latitude,
    required double longitude,
  }) = _StartWorkBody;

  factory StartWorkBody.fromJson(Map<String, dynamic> json) =>
      _$StartWorkBodyFromJson(json);
}

/// Response for start_work
@freezed
abstract class StartWorkResponse with _$StartWorkResponse {
  const factory StartWorkResponse({
    @Default(0) int status_code,
    @Default(false) bool status,
    @Default("") String message,
    String? error,
    WorkProgress? data,
  }) = _StartWorkResponse;

  factory StartWorkResponse.fromJson(Map<String, dynamic> json) =>
      _$StartWorkResponseFromJson(json);
}

/// Per-pet progress returned by start_work / end_work.
/// `booking_id` is the pet booking that was started, not the order.
@freezed
abstract class WorkProgress with _$WorkProgress {
  const factory WorkProgress({
    @Default(0) int booking_id,
    @Default(0) int pet_index,
    @Default(0) int pet_count,
    @Default(0) int pets_remaining,
    @Default(false) bool is_last_pet,
  }) = _WorkProgress;

  factory WorkProgress.fromJson(Map<String, dynamic> json) =>
      _$WorkProgressFromJson(json);
}