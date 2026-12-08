// contact_us.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:get/get.dart' hide Trans;

import '../../common/validator.dart';
import '../../res/components/text.dart';
import '../../resources/AppColors.dart';
import '../DrawerScreen/DrawerScreen.dart';
import 'ContactUsController.dart';

class Contactus extends StatelessWidget {
  Contactus({super.key});

  final ContactUsController controller = Get.put(ContactUsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.pink,
        title: CommonText("contact_us".tr(), color: AppColors.white, size: 16.sp),
        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: Icon(Icons.menu, color: Colors.white),
              onPressed: () => Scaffold.of(context).openDrawer(),
            );
          },
        ),
      ),
      drawer: DrawerView(),
      body: SingleChildScrollView(
        child: SafeArea(
          child: GestureDetector(
            onTap: () => FocusScope.of(context).unfocus(),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 0)
                  .copyWith(bottom: Get.mediaQuery.viewInsets.bottom),
              child: Form(
                key: controller.formKey,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ContactField(
                        label: "full_name".tr(),
                        controller: controller.fullNameController,
                        hint: "enter_name".tr(),
                        validator: (value) => validateEmptyField(value, "enter_name".tr()),
                      ),
                      Gap(20.h),
                      ContactField(
                        label: "email".tr(),
                        controller: controller.emailController,
                        hint: "enter_email".tr(),
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "enter_email".tr();
                          } else if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value.trim())) {
                            return "please_enter_valid_email".tr();
                          }
                          return null;
                        },
                      ),
                      Gap(20.h),
                      ContactField(
                        label: "mobile".tr(),
                        controller: controller.phoneController,
                        hint: "enter_mobile".tr(),
                        keyboardType: TextInputType.phone,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "enter_mobile".tr();
                          } else if (!RegExp(r'^\d{8,13}$').hasMatch(value.trim())) {
                            return "mobile_must_be_8_to_13".tr();
                          }
                          return null;
                        },
                      ),
                      Gap(20.h),
                      ContactField(
                        label: "message".tr(),
                        controller: controller.messageController,
                        hint: "enter_message".tr(),
                        isMultiline: true,
                        validator: (value) => validateEmptyField(value, "enter_message".tr()),
                      ),
                      Gap(100.h),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.pink,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                          ),
                          onPressed: () => controller.submitContactForm(context),
                          child: CommonText.bold(
                            "submit".tr(),
                            fontWeight: FontWeight.w900,
                            color: AppColors.white,
                            size: 18.sp,
                          ),
                        ),
                      ),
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

class ContactField extends StatelessWidget {
  final String label;
  final String hint;
  final bool isMultiline;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;

  const ContactField({
    required this.label,
    required this.hint,
    this.isMultiline = false,
    required this.controller,
    this.keyboardType,
    this.validator,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CommonText(label, size: 14.sp),
        Gap(10.h),
        TextFormField(
          controller: controller,
          maxLines: isMultiline ? 5 : 1,
          keyboardType: keyboardType,
          validator: validator,
          decoration: InputDecoration(
            hintText: hint,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(5),
              borderSide: const BorderSide(color: AppColors.black),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 10,
            ),
            errorStyle: TextStyle(fontSize: 12.sp),
          ),
        ),
      ],
    );
  }
}