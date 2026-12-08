import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:kissable/res/components/text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:get/get.dart' hide Trans;
import 'package:kissable/view/HomeScreen/Submodules/ViewDetail/DetailsView/Waver_form/waiverViewController.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../../../../../../resources/AppColors.dart';

class WaiverformView extends StatefulWidget {
  final String booking_Id; // <-- add this

  const WaiverformView({super.key, required this.booking_Id});

  @override
  State<WaiverformView> createState() => _WaiverformViewState();
}

class _WaiverformViewState extends State<WaiverformView> {
  final WaiverViewController controller = Get.put(WaiverViewController());
  bool isLoading = true;
  bool controllerReady = false;

  @override
  void initState() {
    super.initState();
    controller.bookingId.value = widget.booking_Id;
    controller.fetchWaiverForm(context); // fetch data when screen opens
  }

  @override
  void dispose() {
    Get.delete<WaiverViewController>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print("booking is = " + widget.booking_Id.toString());
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.pink,
        title: CommonText(
          "view_waiver_form_title".tr(),
          color: AppColors.white,
          size: 16.sp,
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white, size: 24),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: GetBuilder<WaiverViewController>(builder: (controller) {
        return Stack(
          children: [
            //if (controllerReady)
            WebViewWidget(controller: controller.webViewController ??
                WebViewController())
            // else
            //   const SizedBox.expand(),
          ],
        );
      }),
      /* body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.w),
        child: Obx(() {
          final data = controller.waiverForm.value;

          Uint8List? signatureBytes;

          if (data?.signature != null) {
            // Remove the prefix if it exists
            final base64Str = data?.signature!.split(',').last;
            signatureBytes = base64Decode(base64Str!);
          }

          // Show loader until data is fetched
          // if (data == null) {
          //   return const Center(child: CircularProgressIndicator());
          // }

          // Helper to handle null/empty
          String safeValue(String? value, {String suffix = ''}) {
            if (value == null || value.isEmpty) return "N/A";
            return "$value$suffix";
          }

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonText.medium(
                  "your_name".tr(),
                  fontWeight: FontWeight.w500,
                  size: 14.sp,
                ),
                CommonText(
                  safeValue(data?.your_name),
                  fontWeight: FontWeight.w400,
                  size: 14.sp,
                ),
                Gap(20),

                CommonText.medium(
                  "city_town".tr(),
                  fontWeight: FontWeight.w500,
                  size: 14.sp,
                ),
                CommonText(
                  safeValue(data?.city),
                  fontWeight: FontWeight.w400,
                  size: 14.sp,
                ),
                Gap(20),

                CommonText.medium(
                  "phone_number".tr(),
                  fontWeight: FontWeight.w500,
                  size: 14.sp,
                ),
                CommonText(
                  safeValue(data?.phone_no),
                  fontWeight: FontWeight.w400,
                  size: 14.sp,
                ),
                Gap(20),

                CommonText.medium(
                  "pet_name".tr(),
                  fontWeight: FontWeight.w500,
                  size: 14.sp,
                ),
                CommonText(
                  safeValue(data?.pet_name),
                  fontWeight: FontWeight.w400,
                  size: 14.sp,
                ),
                Gap(20),

                CommonText.medium(
                  "age".tr(),
                  fontWeight: FontWeight.w500,
                  size: 14.sp,
                ),
                CommonText(
                  data?.age != 0 ? "${data?.age} Years" : "N/A",
                  fontWeight: FontWeight.w400,
                  size: 14.sp,
                ),
                Gap(20),

                CommonText.medium(
                  "breed".tr(),
                  fontWeight: FontWeight.w500,
                  size: 14.sp,
                ),
                CommonText(
                  safeValue(data?.breed),
                  fontWeight: FontWeight.w400,
                  size: 14.sp,
                ),
                Gap(20),

                CommonText.medium(
                  "health_issue".tr(),
                  fontWeight: FontWeight.w500,
                  size: 14.sp,
                ),
                CommonText(
                  safeValue(data?.health),
                  fontWeight: FontWeight.w400,
                  size: 14.sp,
                ),
                Gap(20),

                CommonText.medium(
                  "email".tr(),
                  fontWeight: FontWeight.w500,
                  size: 14.sp,
                ),
                CommonText(
                  safeValue(data?.email),
                  fontWeight: FontWeight.w400,
                  size: 14.sp,
                ),
                Gap(20),

                CommonText.medium(
                  "date".tr(),
                  fontWeight: FontWeight.w500,
                  size: 14.sp,
                ),
                CommonText(
                  safeValue(data?.date),
                  fontWeight: FontWeight.w400,
                  size: 14.sp,
                ),
                Gap(20),

                CommonText.medium(
                  "signature".tr(),
                  fontWeight: FontWeight.w500,
                  size: 14.sp,
                ),
                signatureBytes != null
                    ? Center(
                        child: Container(
                          margin: EdgeInsets.only(
                            right: 150.w,
                          ), // adjust margin as needed
                          // width: 10, // increase width
                          height: 50, // add height to make image bigger
                          child: Image.memory(
                            signatureBytes,
                            fit: BoxFit
                                .contain, // scales image to fit inside container
                          ),
                        ),
                      )
                    : CommonText(
                        "N/A",
                        fontWeight: FontWeight.w400,
                        size: 14.sp,
                      ),
              ],
            ),
          );
        }),
      ),*/
    );
  }
}
