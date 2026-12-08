import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:kissable/firebase_api/2_firebase_api.dart';
import 'package:kissable/resources/AppColors.dart';
import 'package:kissable/resources/icons.dart';
import 'package:kissable/view/Auth/loginPage/loginController.dart';
import 'package:kissable/view/HomeScreen/Submodules/ViewDetail/DetailsView/DetailsViewController.dart';
import '../../../common/validator.dart';
import '../../../res/components/Button.dart';
import '../../../res/components/CommonTextField.dart';
import '../../../res/components/text.dart';
import '../../HomeScreen/HomeView.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:get/get.dart' hide Trans;

class LoginView extends StatefulWidget {
  LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  LoginController controller = Get.put(LoginController());

  @override
  void initState() {
    super.initState();


    initApp();
  }

  Future<void> initApp() async {
    final notificationService = NotificationService();
    await notificationService.initialize();
  }
  @override
  Widget build(BuildContext context) {

    final bool isTablet = MediaQuery.of(context).size.shortestSide >= 600;

    return Scaffold(
      body: Center(
        child: Container(
          constraints: BoxConstraints(
            maxWidth: isTablet ? 500 : double.infinity,
          ),

          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Form(
              key: controller.formKey,
              child: Center(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Center(
                        child: Image.asset(
                          AppIcons.appLogo,
                          height: 192.h,
                          width: 192.w,
                        ),
                      ),
                      Gap(33),
                      Center(
                        child: CommonText.semiBold(
                          "sign_in".tr(),
                          size: 24.sp,
                          color: AppColors.textpink,
                        ),
                      ),
                      Gap(31),
                      CommonTextField(
                        hintText: "email".tr(),
                        controller: controller.emailController,
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) => validateEmail(value),
                        // inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      ),
                      Gap(24),
                      Obx(() => CommonTextField(
                        hintText: "password".tr(),
                        controller: controller.passwordController,
                        obscureText: !controller.isPasswordVisible.value, // toggle here
                        obscuringCharacter: "*",
                        validator: (value) => validatePassword(value),
                        suffixIcon: IconButton(
                          icon: Icon(
                            controller.isPasswordVisible.value
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),
                          onPressed: () {
                            controller.isPasswordVisible.toggle();
                          },
                        ),
                      )),

                      // Gap(12),
                      // Align(
                      //   alignment: Alignment.centerRight,
                      //   child: CommonText.regular(
                      //     "forgot_password".tr(),
                      //     size: 14,
                      //     // color: context.colorScheme.onSurface,
                      //     textAlign: TextAlign.right,
                      //   ),
                      // ),
                      Gap(47),
                      PrimaryButton(
                        onPressed: () {

                          controller.login(context);

                          // loginController.login(context);
                          // Navigator.push(
                          //   context,
                          //   MaterialPageRoute(
                          //     builder: (_) => HomeScreen(initialTab: 0),
                          //   ),
                          // );
                        },
                        label: 'sign_in'.tr().toUpperCase(),
                      ),
                      Gap(40),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
