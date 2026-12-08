import '../../../model/equipment_model/equipment_delete/equipment_delete.dart';
import '../../../model/equipment_model/equipment_list/equipment_list.dart';
import '../../../model/equipment_model/equipment_request/equipment_request.dart';
import '../../../model/equipment_model/equipment_request_list/EquipmentRequestList.dart';
import '../../../model/equipment_model/equipment_request_table.dart/equipment_request_table.dart';
import '../../../model/equipment_model/equipment_update/update_equipment_request_model.dart';
import '../../../model/equipment_model/equipmente_update_list/equipment_updated_request_details.dart';
import '../../network/api/request.dart';
import '../../network/event.dart';
import '../../network/repository.dart';

class EquipmentRepository extends BaseRepository {
  EquipmentRepository();

  Stream<DataEvent<EquipmentListResponse>> getEquipmentList() async* {
    final request = ApiRequest<EquipmentListResponse>(
      RequestType.post,
      "equipment_list",
    )..responseParser = (value) => EquipmentListResponse.fromJson(value);

    yield* processApi(request);
  }

  Stream<DataEvent<EquipmentRequestResponse>> sendEquipmentRequest(
      List<EquipmentRequestItem> items) async* {
    final request = ApiRequest<EquipmentRequestResponse>(
      RequestType.post,
      "equipment_request_send",
    )
      ..data = {
        "equipment": items.map((item) => item.toJson()).toList(),
      }
      ..responseParser = (value) => EquipmentRequestResponse.fromJson(value);

    yield* processApi(request);
  }

  Stream<DataEvent<EquipmentRequestListResponse>> getEquipmentRequestList() async* {
    final request = ApiRequest<EquipmentRequestListResponse>(
      RequestType.post,
      "equipment_request_list",
    )..responseParser = (value) => EquipmentRequestListResponse.fromJson(value);

    yield* processApi(request);
  }


  Stream<DataEvent<EquipmentRequestDetailsResponse>> getEquipmentRequestDetails(
      String uniqueId,
      ) async* {
    final request = ApiRequest<EquipmentRequestDetailsResponse>(
      RequestType.post,
      "equipment_request_details",
      data: {'unique_id': uniqueId},
    )..responseParser = (value) => EquipmentRequestDetailsResponse.fromJson(value);

    yield* processApi(request);
  }


// In your equipment repository
//   Stream<DataEvent<UpdateEquipmentRequestResponse>> updateEquipmentRequest(
//       String uniqueId,
//       List<UpdateEquipmentRequestItem> items,
//       ) async* {
//     final params = UpdateEquipmentRequestParams(
//       uniqueId: uniqueId,
//       items: items,
//     );
//
//     final request = ApiRequest<UpdateEquipmentRequestResponse>(
//       RequestType.post,
//       "update_equipment_request",
//       data: params.toJson(),
//     )..responseParser = (value) => UpdateEquipmentRequestResponse.fromJson(value);
//
//     yield* processApi(request);
//   }



  Stream<DataEvent<EquipmentDeleteResponse>> deleteEquipmentRequest(String equipmentId) async* {
    final request = ApiRequest<EquipmentDeleteResponse>(
      RequestType.post,
      "equipment_request_delete",
    )
      ..data = {
        "unique_id": equipmentId,
      }
      ..responseParser = (value) => EquipmentDeleteResponse.fromJson(value);

    yield* processApi(request);
  }

  // Update equipment request
  Stream<DataEvent<EquipmentUpdatedRequestDetails>> getUpdatedEquipmentRequestDetails(
      String uniqueId) async* {
    final request = ApiRequest<EquipmentUpdatedRequestDetails>(
      RequestType.post,
      "get_equipment_request",
      data: {'unique_id': uniqueId},
    )..responseParser = (value) => EquipmentUpdatedRequestDetails.fromJson(value);

    yield* processApi(request);
  }

  // Update equipment request - for UPDATE operation
  Stream<DataEvent<UpdateEquipmentRequestResponse>> updateEquipmentRequest(
      String uniqueId,
      List<UpdateEquipmentRequestItem> items,
      ) async* {
    final request = ApiRequest<UpdateEquipmentRequestResponse>(
      RequestType.post,
      "update_equipment_request",
      data: {
        'unique_id': uniqueId,
        'items': items.map((item) => item.toJson()).toList(),
      },
    )..responseParser = (value) => UpdateEquipmentRequestResponse.fromJson(value);

    yield* processApi(request);
  }


// Update equipment request
  // Stream<DataEvent<UpdateEquipmentRequestResponse>> updateEquipmentRequest(
  //     String uniqueId,
  //     List<UpdateEquipmentRequestItem> items,
  //     ) async* {
  //   final params = {
  //     "unique_id": uniqueId,
  //     "items": items.map((item) => item.toJson()).toList(),
  //   };
  //
  //   final request = ApiRequest<UpdateEquipmentRequestResponse>(
  //     RequestType.post,
  //     "update_equipment_request", // From your API screenshot
  //     data: params,
  //   )..responseParser = (value) => UpdateEquipmentRequestResponse.fromJson(value);
  //
  //   yield* processApi(request);
  // }
// Stream<DataEvent<EquipmentRequestDetailsResponse>> getEquipmentRequestDetails(int equipmentId) async* {
  //   final request = ApiRequest<EquipmentRequestDetailsResponse>(
  //     RequestType.post,
  //     "equipment_request_details",
  //   )
  //     ..queryParameters = {
  //       "equipment_id": equipmentId,
  //     }
  //     ..responseParser = (value) => EquipmentRequestDetailsResponse.fromJson(value);
  //
  //   yield* processApi(request);
  // }



}
