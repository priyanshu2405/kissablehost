import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kissable/res/components/text.dart';
import 'package:kissable/resources/AppColors.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:get/get.dart' hide Trans;
import '../DrawerScreen/DrawerController.dart';
import '../DrawerScreen/DrawerScreen.dart';

class Notification extends StatefulWidget {
  const Notification({super.key});

  @override
  State<Notification> createState() => _NotificationState();
}

class _NotificationState extends State<Notification> {
  @override
  Widget build(BuildContext context) {
    // Get.find<NotificationController>();
    Get.put(DrawerControllerX());
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.pink,
        title: CommonText("notifications".tr(), color: AppColors.white, size: 16.sp),
        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: Icon(Icons.menu, color: Colors.white), // Drawer Menu Icon
              onPressed: () {
                Scaffold.of(context).openDrawer(); // Open Drawer
              },
            );
          },
        ),
      ),

      drawer: DrawerView(), // Attach the GetX Drawer View

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
        child: ListView(
          children: [
            NotificationCard(
              title: "Lorem ipsum dolor sit amet, consectetur",
              description:
                  "Lorem ipsum dolor sit amet, consetetur sadipscing elitr, sed diam nonumy eirmod tempor invidunt ut",
              time: "09:49 AM",
              isNew: true,
            ),
            NotificationCard(
              title: "Lorem ipsum dolor sit amet, consectetur...",
              description:
                  "Lorem ipsum dolor sit amet, consetetur sadipscing elitr, sed diam nonumy eirmod tempor invidunt ut",
              time: "09:49 AM",
              isNew: false,
            ),
            NotificationCard(
              title: "Lorem ipsum dolor sit amet, consectetur...",
              description:
                  "Lorem ipsum dolor sit amet, consetetur sadipscing elitr, sed diam nonumy eirmod tempor invidunt ut",
              time: "09:49 AM",
              isNew: false,
            ),
          ],
        ),
      ),
    );
  }
}

class NotificationCard extends StatelessWidget {
  final String title;
  final String description;
  final String time;
  final bool isNew;

  const NotificationCard({
    required this.title,
    required this.description,
    required this.time,
    required this.isNew,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 15),
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: isNew ? Colors.pink[50] : Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.pink),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: AppColors.pink,
            child: Icon(Icons.edit, color: Colors.white),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title),
                SizedBox(height: 5.h),
                Text(
                  description,
                  // ),
                ),
                SizedBox(height: 5.h),
                Text(time),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
