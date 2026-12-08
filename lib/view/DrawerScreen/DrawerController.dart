import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kissable/view/auth/loginPage/LoginPage.dart';

import '../../../../common/alerts.dart';
import '../../../../data/Services/app_pref.dart';
import '../../../../data/Services/auth/authServices.dart';
import '../../core/src/base/getxController.dart';

class DrawerControllerX extends BaseController {
  // void logout() async {
  //   Get.offAll(LoginView());
  // }
  late final AuthRepository _authRepository = Get.find<AuthRepository>();

  void logout(BuildContext context) {
    processData(
      _authRepository.logout(),
      handleLoading: true,
      onSuccess: (data) async {
        showSuccessMessage(
          context: context,
          content: data['message'] ?? 'Logout successful',
          title: "Success",
        );

        // Wait a moment to let the snackbar show
        // await Future.delayed(Duration(milliseconds: 20));

        AppPref.instance.clear();

        Get.offAll(() => LoginView());
      },
    );
  }

  void navigateTo(String route) {
    Get.back(); // Close the drawer
    Get.toNamed(route); // Navigate to the selected screen
  }
  // void navigateTo(Widget screen) {
  //   Get.back();
  //   Get.offAll(() => screen);
  // }
}
