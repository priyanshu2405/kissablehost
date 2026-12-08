import 'package:freezed_annotation/freezed_annotation.dart';

import '../startWorkModel/start_work_model.dart';

part 'end_work_model.freezed.dart';
part 'end_work_model.g.dart';

/// Request body for end_work
@freezed
abstract class EndWorkBody with _$EndWorkBody {
  const factory EndWorkBody({
    required String user_id,
    required String booking_id,
    required double latitude,
    required double longitude,
  }) = _EndWorkBody;

  factory EndWorkBody.fromJson(Map<String, dynamic> json) =>
      _$EndWorkBodyFromJson(json);
}

/// Response for end_work
@freezed
abstract class EndWorkResponse with _$EndWorkResponse {
  const factory EndWorkResponse({
    @Default(0) int status_code,
    @Default(false) bool status,
    @Default("") String message,
    String? error,
    WorkProgress? data,
  }) = _EndWorkResponse;

  factory EndWorkResponse.fromJson(Map<String, dynamic> json) =>
      _$EndWorkResponseFromJson(json);
}