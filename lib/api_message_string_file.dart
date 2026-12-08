import 'package:easy_localization/easy_localization.dart';

class ApiMessageStringFile {
  static String getApiErrorMessage(String message) {
    final normalized = message
        .trim()
        .replaceAll('\n', '')
        .replaceAll('\r', '');

    final Map<String, String> errorMap = {
      "The booking id field is required.": "bookingIdRequired".tr(),
      "The selected booking id is invalid.": "bookingIdInvalid".tr(),
      "The technician id field is required.": "technicianIdRequired".tr(),
      "The selected technician id is invalid.": "technicianIdInvalid",
      "The note must be a string.": "noteMustBeString".tr(),
      "Booking not found": "bookingNotFound".tr(),
      "Technician assigned successfully": "technicianAssignedSuccessfully".tr(),

      "The ids field is required.": "idsFieldRequired".tr(),
      "This booking is already assigned.": "bookingAlreadyAssigned".tr(),
      "Assistant assigned successfully!": "assistantAssignedSuccessfully".tr(),

      // contact form
      "The name field is required.": "nameFieldRequired".tr(),
      "The email field is required.": "emailFieldRequired".tr(),
      "The email must be a valid email address.": "emailInvalid".tr(),
      "The phone field is required.": "phoneFieldRequired".tr(),
      "The phone must be a string.": "phoneMustBeString".tr(),
      "The phone must be between 8 and 13 characters.": "phoneLengthValidation".tr(),
      "The message field is required.": "messageFieldRequired".tr(),
      "Thank you, your message has been received and we will get in touch with you.": "contactMessageSuccess".tr(),
      "Success" : "success".tr(),
      "Logout Successfully": "logoutSuccessfully".tr(),
      "The password field is required.": "passwordFieldRequired".tr(),
      "Sorry, we couldn’t find that user.": "userNotFound".tr(),
      "Incorrect password": "incorrectPassword".tr(),
      "Login Successful": "loginSuccessful".tr(),
      "Error": "error".tr(),

      "The type field is required.": "typeFieldRequired".tr(),
      "The selected type is invalid.": "typeInvalid".tr(),
      "please enter valid type": "pleaseEnterValidType".tr(),
      "No data found": "noDataFound".tr(),
      "Data fetched successfully": "dataFetchedSuccessfully".tr(),

      // equipment request
      "The equipment field is required.": "equipmentFieldRequired".tr(),
      "The equipment must be an array.": "equipmentMustBeArray".tr(),
      "The equipment.*.equipment_id field is required.": "equipmentIdFieldRequired".tr(),
      "The selected equipment.*.equipment_id is invalid.": "equipmentIdInvalid".tr(),
      "The equipment.*.quantity field is required.": "equipmentQuantityRequired".tr(),
      "The equipment.*.quantity must be an integer.": "equipmentQuantityInteger".tr(),
      "The equipment.*.quantity must be at least 1.": "equipmentQuantityMinOne".tr(),
      "Equipment request submitted successfully": "equipmentRequestSubmittedSuccessfully".tr(),
      "pending": "pending".tr(),
      "dispatched":"dispatched".tr(),
      "cancel" : "cancel".tr()

    };

    /// dynamic API message match
    if (normalized.startsWith("Booking No.") &&
        normalized.contains("technician already occupied")) {
      return "technicianAlreadyOccupied".tr();
    }

    /// exact match
    if (errorMap.containsKey(normalized)) {
      return errorMap[normalized]!.tr();
    }

    /// multiple errors
    if (normalized.contains(',')) {
      return normalized
          .split(',')
          .map((e) {
        final key = errorMap[e.trim()];
        return key != null ? key.tr() : e.trim();
      })
          .join('\n');
    }

    return normalized;
  }
}



class ApiMessageStringFile2 {
  static String getApiErrorMessage(String message) {
    final normalized = message.trim().replaceAll('\n', '').replaceAll('\r', '');

    final Map<String, String> errorMap = {
      "pending": "pending",
      "dispatched": "dispatched",
      "cancel": "cancel",
    };

    final lowerCaseMessage = normalized.toLowerCase();

    if (errorMap.containsKey(lowerCaseMessage)) {
      return errorMap[lowerCaseMessage]!.tr();
    }

    return normalized;
  }
}