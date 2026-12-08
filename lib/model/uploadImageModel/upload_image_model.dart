// upload_image_model.freezed.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'upload_image_model.freezed.dart';
part 'upload_image_model.g.dart';

/// Request body for upload-image
@freezed
abstract class UploadImageRequestBody with _$UploadImageRequestBody {
  factory UploadImageRequestBody({
    required String type, // 1 = before, 2 = after
    required String booking_id,
  }) = _UploadImageRequestBody;

  factory UploadImageRequestBody.fromJson(Map<String, dynamic> json) =>
      _$UploadImageRequestBodyFromJson(json);
}

/// Response for upload-image
@freezed
abstract class UploadImageResponse with _$UploadImageResponse {
  factory UploadImageResponse({
    @Default(0) int status_code,
    @Default(false) bool status,
    @Default("") String message,
    @Default([]) List<dynamic> data,
  }) = _UploadImageResponse;

  factory UploadImageResponse.fromJson(Map<String, dynamic> json) =>
      _$UploadImageResponseFromJson(json);
}