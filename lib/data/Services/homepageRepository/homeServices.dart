import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:kissable/model/assign_model/assign_user_model.dart';

import '../../../model/contact_us/contact_us_model.dart';
import '../../../model/endWorkModel/end_work_model.dart';
import '../../../model/request_detail/request_detail_model.dart';
import '../../../model/request_model/request_model.dart';
import '../../../model/startWorkModel/start_work_model.dart';
import '../../../model/uploadImageModel/removeImageModel/remove_image_model.dart';
import '../../../model/uploadImageModel/upload_image_model.dart';
import '../../../model/waiverForm/waiverFormModel.dart';
import '../../network/api/request.dart';
import '../../network/event.dart';
import '../../network/exception.dart';
import '../../network/repository.dart';
import 'package:dio/dio.dart' as dio;

import '../../../data/network/event.dart';

class HomeRepository extends BaseRepository {
  HomeRepository();

  /// Fetch requests by type
  Stream<DataEvent<NewRequestResponse>> getRequests({
    required String type, // "1" = New Requests, "2" = Completed Requests
  }) async* {
    final request = ApiRequest<NewRequestResponse>(
      RequestType.post,
      "new-requests",
      data: {"type": type},
      responseParser: (value) =>
          NewRequestResponse.fromJson(value as Map<String, dynamic>),
    );

    yield* processApi(request);
  }

  Stream<DataEvent<NewRequestResponse>> getTechnician({
    required int bookingId, // "1" = New Requests, "2" = Completed Requests
  }) async* {
    final request = ApiRequest<NewRequestResponse>(
      RequestType.post,
      "technician-hostwiseget",
      data: {"booking_id": bookingId},
      responseParser: (value) =>
          NewRequestResponse.fromJson(value as Map<String, dynamic>),
    );

    yield* processApi(request);
  }

  Stream<DataEvent<NewRequestResponse>> assignTechnician({
    required int bookingId,
    required int technicianId,
    required String note,
  }) async* {
    final request = ApiRequest<NewRequestResponse>(
      RequestType.post,
      "assign-technician",
      data: {
        "booking_id": bookingId,
        "technician_id": technicianId,
        "note": note,
      },
      responseParser: (value) =>
          NewRequestResponse.fromJson(value as Map<String, dynamic>),
    );

    yield* processApi(request);
  }

  Stream<DataEvent<RequestDetailResponse>> getRequestDetail({
    required String bookingId,
  }) async* {
    final request = ApiRequest<RequestDetailResponse>(
      RequestType.post,
      "request-detail",
      data: {"booking_id": bookingId},
      responseParser: (value) =>
          RequestDetailResponse.fromJson(value as Map<String, dynamic>),
    );

    yield* processApi(request);
  }

  Stream<DataEvent<WaiverFormResponse>> getWaiverForm({
    required String bookingId,
  }) async* {
    final request = ApiRequest<WaiverFormResponse>(
      RequestType.post, // 👈 if API is GET
      "waiver-form", // 👈 endpoint (adjust to your backend)
      data: {"booking_id": bookingId},
      responseParser: (value) =>
          WaiverFormResponse.fromJson(value as Map<String, dynamic>),
    );

    yield* processApi(request);
  }

  Stream<DataEvent<ContactUsResponse>> submitContactForm({
    required String name,
    required String email,
    required String phone,
    required String message,
  }) async* {
    final request = ApiRequest<ContactUsResponse>(
      RequestType.post, // Assuming POST method for contact form
      "contact-us", // Adjust endpoint as needed
      data: {"name": name, "email": email, "phone": phone, "message": message},
      responseParser: (value) =>
          ContactUsResponse.fromJson(value as Map<String, dynamic>),
    );

    yield* processApi(request);
  }

  // In your HomeRepository class
  // In your HomeRepository - fix the uploadImages method

  Stream<DataEvent<UploadImageResponse>> uploadImages({
    required String type,
    required String bookingId,
    required List<XFile> images,
  }) async* {
    try {
      // Use dio.FormData instead of FormData
      final formData = dio.FormData();

      // Add text fields
      formData.fields.add(MapEntry('type', type));
      formData.fields.add(MapEntry('booking_id', bookingId));

      // Add images to form data
      for (int i = 0; i < images.length; i++) {
        try {
          final file = File(images[i].path);
          final multipartFile = await dio.MultipartFile.fromFile(
            file.path,
            filename: images[i].name.isNotEmpty
                ? images[i].name
                : 'image_${DateTime.now().millisecondsSinceEpoch}_$i.jpg',
          );

          formData.files.add(
            MapEntry(
              'images[]', // Use array syntax
              multipartFile,
            ),
          );
        } catch (e) {
          print('❌ Error attaching image ${i + 1}: $e');
          rethrow;
        }
      }

      final request = ApiRequest<UploadImageResponse>(
        RequestType.post,
        "upload-image",
        data: formData,
        useFormData: true,
        responseParser: (value) {
          return UploadImageResponse.fromJson(value as Map<String, dynamic>);
        },
      );

      yield* processApi(request);
    } catch (e) {
      print('❌ Error in uploadImages: $e');
      yield Failure(UnknownException(message: 'Failed to prepare upload: $e'));
    }
  }

  Stream<DataEvent<StartWorkResponse>> startWork({
    required String hostId,
    required String bookingId,
    required double latitude,
    required double longitude,
  }) async* {
    final request = ApiRequest<StartWorkResponse>(
      RequestType.post,
      "start_work",
      data: {
        "user_id": hostId,
        "booking_id": bookingId,
        "latitude": latitude,
        "longitude": longitude,
      },
      responseParser: (value) =>
          StartWorkResponse.fromJson(value as Map<String, dynamic>),
    );

    yield* processApi(request);
  }

  Stream<DataEvent<RemoveImageResponse>> removeImage({
    required int imageId,
  }) async* {
    final request = ApiRequest<RemoveImageResponse>(
      RequestType.post,
      "remove_image",
      data: {"image_id": imageId},
      responseParser: (value) =>
          RemoveImageResponse.fromJson(value as Map<String, dynamic>),
    );

    yield* processApi(request);
  }

  // End work method
  Stream<DataEvent<EndWorkResponse>> endWork({
    required String userId,
    required String bookingId,
    required double latitude,
    required double longitude,
  }) async* {
    final request = ApiRequest<EndWorkResponse>(
      RequestType.post,
      "end_work",
      data: {
        "user_id": userId,
        "booking_id": bookingId,
        "latitude": latitude,
        "longitude": longitude,
      },
      responseParser: (value) =>
          EndWorkResponse.fromJson(value as Map<String, dynamic>),
    );

    yield* processApi(request);
  }

  /// Close a whole multi-pet order once every pet is completed.
  /// Identified by booking_group_id rather than a single pet booking.
  Stream<DataEvent<EndWorkResponse>> finishOrder({
    required String userId,
    required String bookingGroupId,
    required double latitude,
    required double longitude,
  }) async* {
    final request = ApiRequest<EndWorkResponse>(
      RequestType.post,
      "end_work",
      data: {
        "user_id": userId,
        "booking_group_id": bookingGroupId,
        "latitude": latitude,
        "longitude": longitude,
      },
      responseParser: (value) =>
          EndWorkResponse.fromJson(value as Map<String, dynamic>),
    );

    yield* processApi(request);
  }

  Stream<DataEvent<AssignUserResponse>> assignUser({required int id}) async* {
    final request = ApiRequest<AssignUserResponse>(
      RequestType.post,
      "assignUser",
      data: {"ids": id},
      responseParser: (value) =>
          AssignUserResponse.fromJson(value as Map<String, dynamic>),
    );

    yield* processApi(request);
  }

}
