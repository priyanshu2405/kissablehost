// update_equipment_controller.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kissable/core/src/base/getxController.dart';
import '../../../common/alerts.dart';
import '../../../data/Services/equipmentServices/equipmentServices.dart';
import '../../../data/network/exception.dart';
import '../../../model/equipment_model/equipment_list/equipment_list.dart';
import '../../../model/equipment_model/equipment_update/update_equipment_request_model.dart';
import '../../../model/equipment_model/equipmente_update_list/equipment_updated_request_details.dart';

class UpdateEquipmentController extends BaseController {
  final EquipmentRepository _equipmentRepository = Get.put(
    EquipmentRepository(),
  );
  final RxList<Map<String, dynamic>> dropdowns = <Map<String, dynamic>>[].obs;
  final RxList<EquipmentData> equipmentItems = <EquipmentData>[].obs;
  final RxList<String> availableEquipmentNames = <String>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isUpdating = false.obs;
  final RxBool isFetchingDetails = false.obs;
  final RxString uniqueId = ''.obs;
  final RxBool isEquipmentListLoaded = false.obs;
  final RxBool showValidationErrors = false.obs;


  @override
  void onInit() {
    super.onInit();
    fetchEquipmentList();
  }

  void initializeWithRequest(String requestUniqueId) {
    uniqueId.value = requestUniqueId;

    // If equipment list is already loaded, fetch request details
    if (isEquipmentListLoaded.value) {
      fetchRequestDetails();
    } else {
      // Wait for equipment list to load, then fetch request details
      ever(isEquipmentListLoaded, (loaded) {
        if (loaded) {
          fetchRequestDetails();
        }
      });
    }
  }

  Future<void> fetchEquipmentList() async {
    isLoading.value = true;

    processData(
      _equipmentRepository.getEquipmentList(),
      onSuccess: (response) {
        if (response.status && response.data != null) {
          equipmentItems.value = response.data!;
          availableEquipmentNames.value = equipmentItems
              .map((e) => e.name)
              .toList();
          isEquipmentListLoaded.value = true;

          print("✅ Fetched equipment items: ${equipmentItems.length}");
          print("✅ Equipment names: ${availableEquipmentNames.value}");
        } else {
          Get.snackbar(
            'Error',
            response.message ?? 'Failed to fetch equipment list',
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
        }
        isLoading.value = false;
      },
      onFailure: (exception) {
        isLoading.value = false;
        String errorMessage = "Failed to fetch equipment list";

        if (exception is ApiResponseException) {
          errorMessage = exception.message?.isNotEmpty == true
              ? exception.message!
              : errorMessage;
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

  void fetchRequestDetails() {
    if (uniqueId.value.isEmpty) return;

    isFetchingDetails.value = true;

    processData(
      _equipmentRepository.getUpdatedEquipmentRequestDetails(uniqueId.value),
      onSuccess: (response) {
        if (response.status && response.data != null) {
          dropdowns.clear();

          for (var item in response.data!) {
            addDropdownWithData(item);
          }

          print("✅ Fetched ${response.data!.length} request details");
          updateAvailableEquipmentNames();
        } else {
          Get.snackbar(
            'Error',
            response.message ?? 'Failed to fetch request details',
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
        }
        isFetchingDetails.value = false;
      },
      onFailure: (exception) {
        isFetchingDetails.value = false;
        String errorMessage = "Failed to fetch request details";

        if (exception is ApiResponseException) {
          errorMessage = exception.message?.isNotEmpty == true
              ? exception.message!
              : errorMessage;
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

  void addDropdownWithData(EquipmentRequestDetail item) {
    final equipmentName = _getEquipmentNameById(item.equipmentId);

    dropdowns.add({
      "id": item.id,
      "value": equipmentName,
      "qty": item.quantity.toString(),
      "equipment_id": item.equipmentId,
    });

    print(
      "➕ Added dropdown: $equipmentName (ID: ${item.equipmentId}), Qty: ${item.quantity}",
    );
  }

  String _getEquipmentNameById(int equipmentId) {
    final equipment = equipmentItems.firstWhere(
      (item) => item.id == equipmentId,
      orElse: () => EquipmentData(id: 0, name: 'Unknown Equipment'),
    );
    return equipment.name;
  }


  void updateQty(int index, String value) {
    if (index < dropdowns.length) {
      dropdowns[index]["qty"] = value;
      dropdowns.refresh();
    }
  }

  // In UpdateEquipmentController
  void updateAvailableEquipmentNames() {
    // Always show all equipment names - no filtering
    availableEquipmentNames.value = equipmentItems.map((e) => e.name).toList();
    print("📋 All equipment available: ${availableEquipmentNames.value}");
  }

  List<String> getAvailableItemsForDropdown(int index) {
    // Return all equipment names for every dropdown
    return equipmentItems.map((e) => e.name).toList();
  }

  void updateDropdown(int index, String? value) {
    if (index < dropdowns.length && value != null) {
      final equipment = equipmentItems.firstWhere(
        (item) => item.name == value,
        orElse: () => EquipmentData(id: 0, name: ''),
      );

      if (equipment.id != 0) {
        dropdowns[index]["value"] = value;
        dropdowns[index]["equipment_id"] = equipment.id;
        dropdowns.refresh();
        // No need to update available names since all are always available
      }
    }
  }

  // In UpdateEquipmentController
  bool validateDropdowns() {
    for (var dropdown in dropdowns) {
      if (dropdown["value"] == null || dropdown["value"]!.isEmpty) {
        return false;
      }
      if (dropdown["qty"] == null || dropdown["qty"]!.isEmpty) {
        return false;
      }
    }
    return true;
  }

  void addDropdown() {
    dropdowns.add({"value": null, "qty": "", "id": null, "equipment_id": null});
    // No need to update available names since all are always available
  }

  void removeDropdown(int index) {
    if (dropdowns.length > 1) {
      dropdowns.removeAt(index);
      // No need to update available names since all are always available
    }
  }

  List<UpdateEquipmentRequestItem> getSelectedItems() {
    return dropdowns
        .where(
          (dropdown) =>
              dropdown["equipment_id"] != null &&
              dropdown["qty"] != null &&
              dropdown["qty"]!.isNotEmpty,
        )
        .map((dropdown) {
          return UpdateEquipmentRequestItem(
            id: dropdown["id"],
            equipmentId: dropdown["equipment_id"],
            quantity: int.tryParse(dropdown["qty"] ?? "0") ?? 0,
          );
        })
        .toList();
  }

  void updateEquipmentRequest(BuildContext context) {

    showValidationErrors.value = false;

    // Validate again
    if (!validateDropdowns()) {
      showValidationErrors.value = true;
      // Get.snackbar(
      //   'Warning',
      //   'Please fill all item selections and quantities',
      //   backgroundColor: Colors.orange,
      //   colorText: Colors.white,
      // );
      return;
    }

    final selectedItems = getSelectedItems();

    // final selectedItems = getSelectedItems();

    if (selectedItems.isEmpty) {
      Get.snackbar(
        'Warning',
        'Please select at least one item with quantity',
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return;
    }

    isUpdating.value = true;

    processData(
      _equipmentRepository.updateEquipmentRequest(
        uniqueId.value,
        selectedItems,
      ),
      onSuccess: (response) {
        isUpdating.value = false;

        if (response.status) {
          final message = response.message ?? "Request updated successfully";
          showSuccessMessage(
            context: context,
            content: message,
            title: "Success",
          );
          Get.back(result: true);
        } else {
          Get.snackbar(
            'Error',
            response.message ?? "Failed to update request",
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
        }
      },
      onFailure: (exception) {
        isUpdating.value = false;
        String errorMessage = "Failed to update equipment request";

        if (exception is ApiResponseException) {
          errorMessage = exception.message?.isNotEmpty == true
              ? exception.message!
              : errorMessage;
        }

        showErrorMessage(
          content: errorMessage,
          title: "Error",
          context: context,
        );
      },
    );
  }
}
