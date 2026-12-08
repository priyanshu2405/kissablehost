import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:kissable/res/components/text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:get/get.dart' hide Trans;
import 'package:kissable/resources/icons.dart';

import '../../res/routes/routes_name.dart';
import '../../resources/AppColors.dart';
import '../HomeScreen/HomeView.dart';
import 'DrawerController.dart';

class DrawerView extends GetView<DrawerControllerX> {
  final drawerController = Get.put(DrawerControllerX()); // Fetch Controller

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: 300.w,
      child: Container(
        color: AppColors.pink, // Background color
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 100.h), // Top padding

            _drawerItem(
              assetPath: AppIcons.home,
              text: "home".tr(),
              onTap: () => controller.navigateTo(RouteName.homeScreen),
            ),
            Gap(20),

            _drawerItem(
              assetPath: AppIcons.new_reuuest,
              text: "new_requests".tr(),
              onTap: () {
                Get.offAll(() => HomeScreen(initialTab: 0)); // 👈 new requests
              },
            ),
            Gap(20),

            _drawerItem(
              assetPath: AppIcons.completed_request,
              text: "completed_requests".tr(),
              onTap: () {
                Get.offAll(
                  () => HomeScreen(initialTab: 1),
                ); // 👈 completed requests
              },
            ),

            Gap(20),

            _drawerItem(
              assetPath: AppIcons.contact_us,
              text: "contact_us".tr(),
              onTap: () => controller.navigateTo(RouteName.contact_us),
            ),
            // Gap(20),
            //
            // _drawerItem(
            //   assetPath: AppIcons.notificationLogo,
            //   text: "notifications".tr(),
            //   onTap: () => controller.navigateTo(RouteName.notification),
            // ),

            Gap(20),

            _drawerItem(
              assetPath: AppIcons.new_reuuest,
              text: "equipment_request".tr(),
              onTap: () => controller.navigateTo(RouteName.equipment_request),
            ),

            Spacer(), // Push logout to the bottom
            // _drawerItem(
            //   icon: Icons.notifications,
            //   text: S.current.settings,
            //   onTap: () => controller.navigateTo(Routes.setting),
            // ),

            /*

            _drawerItem(
              icon: Icons.notifications,
              text: "Notifications",
              onTap: () => controller.navigateTo(Routes.notification),
            ),
*/
            // _drawerItem(
            //   icon: Icons.article,
            //   text: S.current.template,
            //   onTap: () => controller.navigateTo(Routes.template),
            // ),
            //
            // _drawerItem(
            //   icon: Icons.contact_mail,
            //   text: S.current.contactUs,
            //   onTap: () => controller.navigateTo(Routes.contactUs),
            // ),
            //
            // Spacer(), // Push logout to the bottom
            //
            _drawerItem(
              assetPath: AppIcons.logout,
              text: "logout".tr(),
              onTap: () => controller.logout(context),
            ),

            SizedBox(height: 100), // Bottom padding
          ],
        ),
      ),
    );
  }

  // Drawer item helper function
  Widget _drawerItem({
    required String assetPath,
    required String text,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: ListTile(
        leading: Image.asset(
          assetPath,
          height: 24,
          width: 24,
          color: Colors.white, // optional → removes if icons are colored
        ),
        title: CommonText.medium(text, size: 16, color: Colors.white),
        onTap: onTap,
      ),
    );
  }
}

//   // Drawer item helper function
//   Widget _drawerItem({required IconData icon, required String text, required VoidCallback onTap}) {
//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: 10),
//       child: ListTile(
//         leading: Icon(icon, color: Colors.white, size: 24),
//         title: CommonText.medium(text, size: 16.sp, color: AppColors.white,),//Text(text, style: GoogleFonts.poppins(color: Colors.white, fontSize: 16)),
//         onTap: onTap,
//       ),
//     );
//   }
// }
