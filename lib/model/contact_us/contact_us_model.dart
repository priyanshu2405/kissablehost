// contact_us_model.freezed.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'contact_us_model.freezed.dart';
part 'contact_us_model.g.dart';

/// Request body for contact-us
@freezed
abstract class ContactUsRequestBody with _$ContactUsRequestBody {
  factory ContactUsRequestBody({
    required String name,
    required String email,
    required String phone,
    required String message,
  }) = _ContactUsRequestBody;

  factory ContactUsRequestBody.fromJson(Map<String, dynamic> json) =>
      _$ContactUsRequestBodyFromJson(json);
}

/// Response for contact-us
@freezed
abstract class ContactUsResponse with _$ContactUsResponse {
  factory ContactUsResponse({
    @Default(0) int statusCode,
    @Default(false) bool status,
    @Default("") String message,
    @Default([]) List<dynamic> data, // Empty array as per your response
  }) = _ContactUsResponse;

  factory ContactUsResponse.fromJson(Map<String, dynamic> json) =>
      _$ContactUsResponseFromJson(json);
}