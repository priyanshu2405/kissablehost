import 'package:freezed_annotation/freezed_annotation.dart';

part 'waiverFormModel.freezed.dart';
part 'waiverFormModel.g.dart';

@freezed
abstract class WaiverFormResponse with _$WaiverFormResponse {
   factory WaiverFormResponse({
    @Default(false) bool status,
    @Default('') String message,
    WaiverFormData? data,
  }) = _WaiverFormResponse;

  factory WaiverFormResponse.fromJson(Map<String, dynamic> json) =>
      _$WaiverFormResponseFromJson(json);
}

@freezed
abstract class WaiverFormData with _$WaiverFormData {
   factory WaiverFormData({
    @Default(0) int id,
    @Default('') String? your_name,
    @Default('') String? city,
    @Default('') String? phone_no,
    @Default('') String? pet_name,
    @Default(0) int? age,
    @Default('') String? breed,
    @Default('') String? health,
    @Default('') String? email,
    @Default('') String? date,
    @Default('') String? signature,
    @Default('') String? url,
  }) = _WaiverFormData;

  factory WaiverFormData.fromJson(Map<String, dynamic> json) =>
      _$WaiverFormDataFromJson(json);
}
