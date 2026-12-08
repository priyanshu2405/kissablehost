import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:kissable/data/Services/app_pref.dart';
import 'package:kissable/resources/AppColors.dart';
import 'package:kissable/view/HomeScreen/HomeViewController.dart';
import 'package:kissable/view/HomeScreen/Submodules/ViewDetail/DetailsView/DetailsView.dart';

import '../../../model/request_model/request_model.dart';
import '../../../res/components/InfoRow.dart';
import '../../../resources/icons.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:get/get.dart' hide Trans;

class Request extends StatelessWidget {
  final bool selected;

  final RxList<RequestData> requests;

  Request({super.key, required this.selected, required this.requests});

  final HomeController controller = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              if (requests.isEmpty) {
                return Center(
                  child: Text(
                    "no_requests_found".tr(),
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: AppColors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              }
              return ListView.separated(
                itemCount: requests.length,
                separatorBuilder: (context, index) => Container(
                  height: 6.h,
                  width: double.infinity,
                  color: AppColors.grey200,
                ),
                itemBuilder: (context, index) {
                  return _OrderCard(
                    order: requests[index],
                    selected: selected,
                    controller: controller,
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}

/// One card per order — an order can hold multiple pets.
class _OrderCard extends StatelessWidget {
  final RequestData order;
  final bool selected;
  final HomeController controller;

  const _OrderCard({
    required this.order,
    required this.selected,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 67.h,
            width: 67.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              gradient: LinearGradient(
                colors: [Color(0xFFEBEBEB), Color(0xFFFFDFED)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Image.asset(AppIcons.appLogo, fit: BoxFit.cover),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 4.h),

                /// Multiple pets / completed badges
                Wrap(
                  spacing: 6.w,
                  runSpacing: 6.h,
                  children: [
                    if (order.is_multi_pet)
                      StatusChip(
                        label: "multiple_pets".tr(),
                        color: AppColors.pink,
                      ),
                    if (order.order_completed)
                      StatusChip(
                        label: "completed".tr(),
                        color: Colors.green.shade600,
                      ),
                  ],
                ),
                if (order.is_multi_pet || order.order_completed)
                  SizedBox(height: 6.h),

                InfoRowRequest(label: "order_no".tr(), value: order.order_no),
                InfoRowRequest(label: "location".tr(), value: order.location),
                InfoRowRequest(label: "date_time".tr(), value: order.date_time),
                InfoRowRequest(
                  label: "pet_count".tr(),
                  value: (order.pet_count > 0
                          ? order.pet_count
                          : order.pets.length)
                      .toString(),
                ),
                InfoRowRequest(
                  label: "pet_names".tr(),
                  value: controller.petNamesLabel(order),
                ),
                InfoRowRequest(
                  label: "order_status".tr(),
                  value: controller.orderStatusLabel(order),
                  show: controller.orderStatusLabel(order).isNotEmpty,
                ),
                InfoRowRequest(
                  label: "completed_pets".tr(),
                  value: controller.completedPetsLabel(order),
                ),
                SizedBox(height: 12.h),

                _buildActions(context),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActions(BuildContext context) {
    // Completed orders can only be viewed — no actions left to take.
    if (order.order_completed) {
      return Row(
        children: [
          if (!selected) _viewDetailsButton(context),
          if (!selected) Gap(8),
          Flexible(
            child: Text(
              "completed".tr(),
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
                color: Colors.green.shade700,
              ),
            ),
          ),
        ],
      );
    }

    return Wrap(
      spacing: 8.w,
      runSpacing: 8.h,
      children: [
        if (!selected) _viewDetailsButton(context),

        /// Accept / Reject only while the order still awaits a response
        if (order.needs_response) ...[
          Obx(
            () => ElevatedButton(
              // Disabled while an accept is in flight — no duplicate calls.
              onPressed: controller.isAccepting.value
                  ? null
                  : () {
                      print("User ID after save: ${AppPref.instance.userId}");
                      print(
                        "User Email after save: ${AppPref.instance.email}",
                      );
                      controller.acceptOrder(order);
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.pink,
                minimumSize: Size(110, 36),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              child: Text("accept".tr(), style: TextStyle(color: Colors.white)),
            ),
          ),
        ],

        if (!selected && controller.selectedIndex.value == 1)
          ElevatedButton(
            onPressed: () => controller.fetchTechnician(bookingId: order.id),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.pink,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            child: Text("swipe".tr(), style: TextStyle(color: Colors.white)),
          ),
      ],
    );
  }

  Widget _viewDetailsButton(BuildContext context) {
    return OutlinedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                DetailsView(bookingId: order.id.toString(), order: order),
          ),
        );
      },
      style: OutlinedButton.styleFrom(
        foregroundColor: Colors.pink,
        side: BorderSide(color: Colors.pink),
        minimumSize: Size(120, 36),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
      child: Text("view_details".tr()),
    );
  }
}

class StatusChip extends StatelessWidget {
  final String label;
  final Color color;

  const StatusChip({super.key, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: color, width: 1),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10.sp,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}
