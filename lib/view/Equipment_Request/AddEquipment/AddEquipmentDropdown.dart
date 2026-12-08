import 'package:get/get.dart';

import 'package:flutter/material.dart';
import '../../../common/alerts.dart';
import '../../../core/src/base/getxController.dart';
import '../../../data/Services/equipmentServices/equipmentServices.dart';
import '../../../data/network/exception.dart';
import '../../../model/equipment_model/equipment_list/equipment_list.dart';
import '../../../model/equipment_model/equipment_request/equipment_request.dart';
import '../equipment_request.dart';

class AddEquipmentController extends BaseController {
  final EquipmentRepository _equipmentRepository = EquipmentRepository();

  final RxList<Map<String, dynamic>> dropdowns = <Map<String, dynamic>>[].obs;
  final RxList<EquipmentData> equipmentItems = <EquipmentData>[].obs;
  final RxList<String> items = <String>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchEquipmentList();
  }

  void fetchEquipmentList() {
    isLoading.value = true;

    processData(
      _equipmentRepository.getEquipmentList(),
      onSuccess: (response) {
        equipmentItems.value = response.data ?? [];
        items.value = equipmentItems.map((e) => e.name).toList();
        isLoading.value = false;
      },
      onFailure: (exception) {
        isLoading.value = false;
        String errorMessage = "Failed to fetch equipment list";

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

  void addDropdown() {
    dropdowns.add({"value": null, "qty": "", "hasError": false});
  }

  void updateDropdown(int index, String? value) {
    if (index < dropdowns.length) {
      dropdowns[index]["value"] = value;
      dropdowns[index]["hasError"] = false; // reset error when user selects
      dropdowns.refresh();
    }
  }

  void updateQty(int index, String value) {
    if (index < dropdowns.length) {
      dropdowns[index]["qty"] = value;
      dropdowns[index]["hasError"] = false; // reset error when user types
      dropdowns.refresh();
    }
  }


  // void addDropdown() {
  //   dropdowns.add({"value": null, "qty": ""});
  // }

  void removeDropdown(int index) {
    if (dropdowns.length > 1) {
      dropdowns.removeAt(index);
    }
  }

  // void updateDropdown(int index, String? value) {
  //   if (index < dropdowns.length) {
  //     dropdowns[index]["value"] = value;
  //     dropdowns.refresh();
  //   }
  // }
  //
  // void updateQty(int index, String value) {
  //   if (index < dropdowns.length) {
  //     dropdowns[index]["qty"] = value;
  //     dropdowns.refresh();
  //   }
  // }

  List<EquipmentRequestItem> getSelectedItems() {
    return dropdowns
        .where((dropdown) => dropdown["value"] != null &&
        dropdown["qty"] != null &&
        dropdown["qty"]!.isNotEmpty)
        .map((dropdown) {
      final equipment = equipmentItems.firstWhere(
            (item) => item.name == dropdown["value"],
        orElse: () => EquipmentData(id: 0, name: ''),
      );

      return EquipmentRequestItem(
        equipment_id: equipment.id,
        quantity: int.tryParse(dropdown["qty"] ?? "0") ?? 0,
      );
    })
        .toList();
  }

  bool validateForm() {
    bool isValid = true;

    for (var element in dropdowns) {
      if (element["value"] == null || element["value"].toString().isEmpty ||
          element["qty"] == null || element["qty"].toString().isEmpty) {
        element["hasError"] = true;
        isValid = false;
      } else {
        element["hasError"] = false;
      }
    }

    dropdowns.refresh();
    return isValid;
  }

  void sendEquipmentRequest(BuildContext context) {

    if (!validateForm()) {
      Get.snackbar(
        'Warning',
        'Please fill all fields before submitting',
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return;
    }


    final selectedItems = getSelectedItems();

    if (selectedItems.isEmpty) {
      Get.snackbar(
        'Warning',
        'Please select at least one item with quantity',
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return;
    }

    isLoading.value = true;

    processData(
      _equipmentRepository.sendEquipmentRequest(selectedItems),
      onSuccess: (response) {
        isLoading.value = false;
        final message = response.message ?? "Request sent successfully";

        showSuccessMessage(
          context: context,
          content: message,
          title: "Success",
        );

        Get.to(EquipmentRequest());

        // Clear the form
        dropdowns.clear();
        addDropdown();
      },
      onFailure: (exception) {
        isLoading.value = false;
        String errorMessage = "Failed to send equipment request";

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


// If you need to send the equipment request to API
  // void sendEquipmentRequest(BuildContext context, List<Map<String, dynamic>> selectedItems) {
  //   isLoading.value = true;
  //
  //   // Assuming you have a method in repository to send the request
  //   processData(
  //     _equipmentRepository.sendEquipmentRequest(selectedItems),
  //     onSuccess: (response) {
  //       isLoading.value = false;
  //       final message = response.message ?? "Request sent successfully";
  //
  //       showSuccessMessage(
  //         context: context,
  //         content: message,
  //         title: "Success",
  //       );
  //
  //       // Clear the form or navigate
  //       dropdowns.clear();
  //       addDropdown(); // Add one empty dropdown
  //     },
  //     onFailure: (exception) {
  //       isLoading.value = false;
  //       String errorMessage = "Failed to send equipment request";
  //
  //       if (exception is ApiResponseException) {
  //         errorMessage = exception.error?.isNotEmpty == true
  //             ? exception.error!
  //             : (exception.message?.isNotEmpty == true
  //             ? exception.message!
  //             : errorMessage);
  //       }
  //
  //       showErrorMessage(
  //         content: errorMessage,
  //         title: "Error",
  //         context: context,
  //       );
  //     },
  //   );
  // }
}