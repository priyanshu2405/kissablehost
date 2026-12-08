import 'package:freezed_annotation/freezed_annotation.dart';

part 'remove_image_model.freezed.dart';
part 'remove_image_model.g.dart';

/// Request body for remove_image
@freezed
abstract class RemoveImageBody with _$RemoveImageBody {
  const factory RemoveImageBody({
    required int image_id,
  }) = _RemoveImageBody;

  factory RemoveImageBody.fromJson(Map<String, dynamic> json) =>
      _$RemoveImageBodyFromJson(json);
}

/// Response for remove_image
@freezed
abstract class RemoveImageResponse with _$RemoveImageResponse {
  const factory RemoveImageResponse({
    @Default(0) int statusCode,
    @Default(false) bool status,
    @Default("") String message,
    String? error,
  }) = _RemoveImageResponse;

  factory RemoveImageResponse.fromJson(Map<String, dynamic> json) =>
      _$RemoveImageResponseFromJson(json);
}