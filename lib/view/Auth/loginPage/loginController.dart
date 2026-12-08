// class LoginController extends BaseController {
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:kissable/firebase_api/2_firebase_api.dart';
import 'package:kissable/view/HomeScreen/HomeView.dart';
import 'package:kissable/view/HomeScreen/Submodules/ViewDetail/DetailsView/DetailsViewController.dart';
import '../../../common/alerts.dart';
import '../../../core/src/base/getxController.dart';
import '../../../data/Services/app_pref.dart';
import '../../../data/Services/auth/authServices.dart';
import '../../../data/network/exception.dart';
import '../../../main.dart';

class LoginController extends BaseController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final DetailsController detailsController = sharedController(() => DetailsController());
  RxBool isView = true.obs;
  RxBool loading = false.obs;
  // final _api = Repositories();
  final formKey = GlobalKey<FormState>();
  late final AuthRepository _authRepository = Get.find<AuthRepository>();
  final _box = GetStorage();
  var isPasswordVisible = false.obs;

  void isShowPassword() {
    isView.value = !isView.value;
    // update();
  }



  Future<void> login(BuildContext context) async {
    if (formKey.currentState!.validate()) {
      currentRoute = "Login";
      print(currentRoute);
      final notificationService = NotificationService();
      await notificationService.initialize();
      var fcmToken = ''.obs;
      fcmToken.value = _box.read('fcm_token') ?? '';

      debugPrint("device token : ${fcmToken.value}");

      processData(
        _authRepository.login(
          email: emailController.text.trim(),
          password: passwordController.text.trim(),
          fcmToken:"$fcmToken"
        ),
        onSuccess: (data) {
          final message = data['message'] ?? "Login successful";
          print("data:: $data");
          showSuccessMessage(
            context: context,
            content: message,
            title: "Success",
          );
          // AppPref.instance.userId = "${data['id']}";
          // AppPref.instance.userToken = "${data['access_token']}";

          // In your login success callback
          AppPref.instance.userToken = "${data['data']['access_token']}";
          AppPref.instance.userId = "${data['data']['id']}";
          AppPref.instance.email = "${data['data']['email']}";
          AppPref.instance.isLogin = true;

// Verify immediately
          print("Token after save: ${AppPref.instance.userToken}");
          print("User ID after save: ${AppPref.instance.userId}");
          print("User Email after save: ${AppPref.instance.email}");

          // print("token"+AppPref.instance.userToken.toString());


          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => HomeScreen(initialTab: 0)),
          );
          emailController.clear();
          passwordController.clear();
        },
        onFailure: (exception) {
          String errorMessage = "Something went wrong";

          if (exception is ApiResponseException) {
            errorMessage = exception.error?.isNotEmpty == true
                ? exception.error!
                : (exception.message?.isNotEmpty == true
                ? exception.message!
                : errorMessage);
          } else {
            errorMessage = exception.message ?? errorMessage;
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
}
