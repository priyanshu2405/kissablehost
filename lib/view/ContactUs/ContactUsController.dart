import 'package:flutter/material.dart';
import 'package:get/get.dart' hide Trans;
import 'package:kissable/core/src/base/getxController.dart';
import 'package:kissable/res/routes/routes_name.dart';
import '../../common/alerts.dart';
import '../../data/Services/homepageRepository/homeServices.dart';
import 'package:easy_localization/easy_localization.dart';


class ContactUsController extends BaseController {
  final HomeRepository _homeRepository = HomeRepository();

  // Form key for validation
  final formKey = GlobalKey<FormState>();

  // Text editing controllers
  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final messageController = TextEditingController();

  /// Submit contact form
  void submitContactForm(BuildContext context) {
    if (formKey.currentState!.validate()) {
      // Form is valid, proceed with submission
      final name = fullNameController.text.trim();
      final email = emailController.text.trim();
      final phone = phoneController.text.trim();
      final message = messageController.text.trim();

      processData(
        _homeRepository.submitContactForm(
          name: name,
          email: email,
          phone: phone,
          message: message,
        ),
        onSuccess: (data) {
          // Clear form on success
          fullNameController.clear();
          emailController.clear();
          phoneController.clear();
          messageController.clear();
          Get.toNamed(RouteName.homeScreen);
          showSuccessMessage(
            context: context,
            title: "success".tr(),
            content: data.message,
          );
        },
        onFailure: (exception) {
          showErrorMessage(
            context: context,
            title: "error".tr(),
            content: exception.message ?? "something_went_wrong".tr(), // ✅ Fixed: added parentheses
          );
        },
      );
    }
  }

  @override
  void onClose() {
    fullNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    messageController.dispose();
    super.onClose();
  }
}