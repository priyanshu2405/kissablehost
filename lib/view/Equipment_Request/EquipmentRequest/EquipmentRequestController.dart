import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kissable/core/src/base/getxController.dart';

import '../../../data/Services/equipmentServices/equipmentServices.dart';
import '../../../data/network/exception.dart';
import '../../../model/equipment_model/equipment_request_table.dart/equipment_request_table.dart';


class EquipmentTableRequestController extends BaseController {
  final EquipmentRepository _equipmentRepository = EquipmentRepository();
  final Rx<EquipmentRequestDetailsData?> equipmentDetails = Rx<EquipmentRequestDetailsData?>(null);
  final RxBool isLoading = false.obs;
  final RxString currentUniqueId = ''.obs;

  void fetchEquipmentRequestDetails(String uniqueId) {
    isLoading.value = true;
    currentUniqueId.value = uniqueId;

    processData(
      _equipmentRepository.getEquipmentRequestDetails(uniqueId),
      onSuccess: (response) {
        equipmentDetails.value = response.data;
        isLoading.value = false;
      },
      onFailure: (exception) {
        isLoading.value = false;
        String errorMessage = "Failed to fetch equipment request details";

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

  void resetData() {
    equipmentDetails.value = null;
    isLoading.value = false;
    currentUniqueId.value = '';
  }
}// class EquipmentTableRequestController extends BaseController {
//
//   final EquipmentRepository _equipmentRepository = EquipmentRepository();
//
//   final Rx<EquipmentRequestDetailsData?> equipmentDetails = Rx<EquipmentRequestDetailsData?>(null);
//   final RxBool isLoading = false.obs;
//
//   // Sample data for 6 rows
//   void fetchEquipmentRequestDetails(int equipmentId) {
//     isLoading.value = true;
//
//     processData(
//       _equipmentRepository.getEquipmentRequestDetails(equipmentId),
//       onSuccess: (response) {
//         equipmentDetails.value = response.data;
//
//         print("equipment details value = "+equipmentDetails.value.toString());
//         isLoading.value = false;
//       },
//       onFailure: (exception) {
//         isLoading.value = false;
//         String errorMessage = "Failed to fetch equipment request details";
//
//         if (exception is ApiResponseException) {
//           errorMessage = exception.error?.isNotEmpty == true
//               ? exception.error!
//               : (exception.message?.isNotEmpty == true
//               ? exception.message!
//               : errorMessage);
//         }
//
//         Get.snackbar(
//           'Error',
//           errorMessage,
//           backgroundColor: Colors.red,
//           colorText: Colors.white,
//         );
//       },
//     );
//   }
//
// }
