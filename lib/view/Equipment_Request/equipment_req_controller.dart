import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/Services/equipmentServices/equipmentServices.dart';
import '../../model/equipment_model/equipment_request_list/EquipmentRequestList.dart';
import '../../../common/alerts.dart';
import '../../../core/src/base/getxController.dart';
import '../../../data/network/exception.dart';

import '../../model/equipment_model/equipment_update/update_equipment_request_model.dart';
final RxBool isUpdating = false.obs;

class EquipmentReqController extends BaseController {
  final EquipmentRepository _equipmentRepository = EquipmentRepository();

  final RxList<EquipmentRequestData> equipmentRequests =
      <EquipmentRequestData>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchEquipmentRequestList();
  }

  void fetchEquipmentRequestList() {
    isLoading.value = true;

    processData(
      _equipmentRepository.getEquipmentRequestList(),
      onSuccess: (response) {
        equipmentRequests.assignAll(response.data ?? []);
        isLoading.value = false;
      },
      onFailure: (exception) {
        isLoading.value = false;
        String errorMessage = "Failed to fetch equipment requests";

        if (exception is ApiResponseException) {
          errorMessage = exception.error?.isNotEmpty == true
              ? exception.error!
              : (exception.message?.isNotEmpty == true
              ? exception.message!
              : errorMessage);
        }

        Get.snackbar(
          'Error',
          errorMessage,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      },
    );
  }

  void deleteEquipmentRequest(String uniqueId, BuildContext context) {
    isLoading.value = true;

    processData(
      _equipmentRepository.deleteEquipmentRequest(uniqueId),
      onSuccess: (response) {
        isLoading.value = false;
        final message =
            response.message ?? "Equipment request deleted successfully";

        if (context.mounted) {
          showSuccessMessage(
            context: context,
            content: message,
            title: "Success",
          );
        }

        // Remove the item from the local list immediately
        equipmentRequests.removeWhere((item) => item.unique_id == uniqueId);

        // Also refresh the list from server to ensure consistency
        fetchEquipmentRequestList();
      },
      onFailure: (exception) {
        isLoading.value = false;
        String errorMessage = "Failed to delete equipment request";

        if (exception is ApiResponseException) {
          errorMessage = exception.error?.isNotEmpty == true
              ? exception.error!
              : (exception.message?.isNotEmpty == true
              ? exception.message!
              : errorMessage);
        }

        showErrorMessage(
          content: errorMessage,
          title: "Error",
          context: context,
        );
      },
    );
  }

  // In your EquipmentReqController

  // void updateEquipmentRequest(
  //     String uniqueId,
  //     List<UpdateEquipmentRequestItem> items,
  //     ) {
  //   isUpdating.value = true;
  //
  //   processData(
  //     _equipmentRepository.updateEquipmentRequest(uniqueId, items),
  //     onSuccess: (response) {
  //       isUpdating.value = false;
  //
  //       if (response.status) {
  //         // Show success message
  //         Get.snackbar(
  //           'Success',
  //           response.message,
  //           backgroundColor: Colors.green,
  //           colorText: Colors.white,
  //         );
  //
  //         // Refresh the list after successful update
  //         fetchEquipmentRequestList();
  //       } else {
  //         // Show error message if status is false
  //         Get.snackbar(
  //           'Error',
  //           response.message,
  //           backgroundColor: Colors.red,
  //           colorText: Colors.white,
  //         );
  //       }
  //     },
  //     onFailure: (exception) {
  //       isUpdating.value = false;
  //       String errorMessage = "Failed to update equipment request";
  //
  //       if (exception is ApiResponseException) {
  //         errorMessage = exception.message?.isNotEmpty == true
  //             ? exception.message!
  //             : errorMessage;
  //       }
  //
  //       Get.snackbar(
  //         'Error',
  //         errorMessage,
  //         backgroundColor: Colors.red,
  //         colorText: Colors.white,
  //       );
  //     },
  //   );
  // }
  //
  void refreshList() {
    fetchEquipmentRequestList();
  }
}