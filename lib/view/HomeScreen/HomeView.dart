import 'package:flutter/material.dart';
import 'package:kissable/core/src/base/getxController.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kissable/data/Services/app_pref.dart';
import 'package:kissable/model/request_model/request_model.dart';
import 'package:kissable/res/components/CommonTextField.dart';
import 'package:kissable/res/components/common_dropdown_field.dart';
import 'package:kissable/res/components/text.dart';
import 'package:kissable/resources/AppColors.dart';
import 'package:kissable/resources/icons.dart';
import 'package:kissable/view/HomeScreen/HomeViewController.dart';
import '../../res/components/CommonLanguageBottomSheet.dart';
import '../DrawerScreen/DrawerScreen.dart';
import 'Submodules/RequestView.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:get/get.dart' hide Trans;

import 'Submodules/ViewDetail/DetailsView/DetailsViewController.dart';


class HomeScreen extends StatefulWidget {
  final int initialTab;

  HomeScreen({super.key, required this.initialTab});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final HomeController controller = sharedController(() => HomeController());
  final DetailsController detailsController = sharedController(() => DetailsController());


  // @override
  // void initState() {
  //   super.initState();
  //
  //   WidgetsBinding.instance.addPostFrameCallback((_) async {
  //     // Initialize home controller first
  //     controller.selectTab(widget.initialTab);
  //     // controller.fetchRequests();
  //
  //     print("Initial tab = ${widget.initialTab}");
  //
  //     // Request location with delay to ensure UI is stable
  //     await Future.delayed(Duration(milliseconds: 800));
  //
  //     if (mounted) { // Check if widget is still mounted
  //       try {
  //         await detailsController.getCurrentLocation(context);
  //       } catch (e) {
  //         print("Location request failed in initState: $e");
  //       }
  //     }
  //   });
  // }
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      // ✅ ONLY THIS (Removed duplicate fetch)
      controller.selectTab(widget.initialTab);
      print("User ID after save: ${AppPref.instance.userId}");
      print("User Email after save: ${AppPref.instance.email}");
    });
  }

  void _showLanguageBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext bottomSheetContext) {
        return CommonLanguageBottomSheet();
      },
    );
  }



  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    print("Screen Width: ${ScreenUtil().screenWidth}");
    print("Screen Height: ${ScreenUtil().screenHeight}");

    print("Screen Width: $width");
    print("Screen Height: $height");
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.pink,
        title: CommonText("home".tr(), color: AppColors.white, size: 16.sp),
        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: Icon(Icons.menu, color: Colors.white),
              onPressed: () => Scaffold.of(context).openDrawer(),
            );
          },
        ),
        actions: [
          // IconButton(
          //   icon: Image.asset(
          //     AppIcons.notificationLogo,
          //     height: 21.h,
          //     width: 17.w,
          //     color: Colors.white,
          //   ),
          //   onPressed: () {},
          // ),
          IconButton(
            icon: Icon(Icons.language, color: Colors.white),
            onPressed: () => _showLanguageBottomSheet(context),
          ),
        ],
      ),
      drawer: DrawerView(),

      body: RefreshIndicator(
        // onRefresh: () async {
        //   controller.fetchRequests(
        //     type: controller.selectedIndex.value == 0
        //         ? RequestType.newRequests
        //         : RequestType.completedRequests,
        //   );
        // },
        onRefresh: () async {
          controller.selectTab(controller.selectedIndex.value);
        },

        child: Column(
          children: [
            Container(
              color: AppColors.white,
              padding: EdgeInsets.symmetric(vertical: 8.h),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Obx(() {
                  return Row(
                    children: [
                      SizedBox(width: 15.w),

                      _buildButton("new_requests".tr(), 0),
                      SizedBox(width: 8.w),

                      _buildButton("on_going".tr(), 1),
                      SizedBox(width: 8.w),

                      _buildButton("completed_requests".tr(), 2),
                      SizedBox(width: 15.w),

                    ],
                  );
                }),
              ),
            ),


            Expanded(
              child: Obx(() {
                final RxList<RequestData> requests;

                if (controller.selectedIndex.value == 0) {
                  requests = controller.newRequests;
                } else if (controller.selectedIndex.value == 1) {
                  requests = controller.onGoingRequests;
                } else {
                  requests = controller.completedRequests;
                }

                return Request(
                  selected: controller.selectedIndex.value == 0,
                  requests: requests,
                );
              }),
            ),

          ],
        ),
      ),
    );
  }


  // @override
  // Widget build(BuildContext context) {
  //   return Scaffold(
  //     appBar: AppBar(
  //       backgroundColor: AppColors.pink,
  //       title: CommonText("home".tr(), color: AppColors.white, size: 16.sp),
  //       leading: Builder(
  //         builder: (context) {
  //           return IconButton(
  //             icon: Icon(Icons.menu, color: Colors.white),
  //             onPressed: () => Scaffold.of(context).openDrawer(),
  //           );
  //         },
  //       ),
  //       actions: [
  //         IconButton(
  //           icon: Image.asset(
  //             AppIcons.notificationLogo,
  //             height: 21.h,
  //             width: 17.w,
  //             color: Colors.white,
  //           ),
  //           onPressed: () {},
  //         ),
  //         IconButton(
  //           icon: Icon(Icons.language, color: Colors.white),
  //           onPressed: () => _showLanguageBottomSheet(context),
  //         ),
  //       ],
  //     ),
  //     drawer: DrawerView(),
  //     body: Column(
  //       children: [
  //         // Replace TabBar with Buttons
  //         Container(
  //           color: AppColors.white,
  //           padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 15.w),
  //           child: Obx(() {
  //             return Row(
  //               children: [
  //                 _buildButton("new_requests".tr(), 0),
  //                 SizedBox(width: 10.w),
  //                 _buildButton("completed_requests".tr(), 1),
  //               ],
  //             );
  //           }),
  //         ),
  //
  //         // Content changes based on button selection
  //         // In HomeScreen.dart
  //         Expanded(
  //           child: Obx(() {
  //             final isNew = controller.selectedIndex.value == 0;
  //             final requests = isNew
  //                 ? controller.newRequests
  //                 : controller.completedRequests;
  //
  //             print(requests);
  //             return Request(
  //               selected: isNew,
  //               requests: requests,
  //             );
  //           }),
  //         ),
  //       ],
  //     ),
  //   );
  // }
  //
  Widget _buildButton(String text, int index) {
    final isSelected = controller.selectedIndex.value == index;

    return GestureDetector(
      onTap: () {
        controller.selectTab(index);
      },
      child: Container(
        height: 50.h, // slightly smaller is better
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          color: isSelected ? AppColors.pink : AppColors.white,
          border: Border.all(
            color: isSelected ? AppColors.pink : AppColors.grey400,
            width: 1,
          ),
        ),
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: Text(
          text,
          // maxLines: 2,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 13.sp,
            fontWeight: FontWeight.w500,
            color: isSelected ? AppColors.white : AppColors.black,
          ),
        ),
      ),
    );
  }

}