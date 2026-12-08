// In your EquipmentRequest screen
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:kissable/api_message_string_file.dart';
import 'package:kissable/res/components/InfoRow.dart';
import 'package:kissable/view/Equipment_Request/AddEquipment/AddEquipment.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:get/get.dart' hide Trans;
import 'package:kissable/view/Equipment_Request/updateEquipmentRequest/updateEquipmentRequest.dart';
import '../../res/components/text.dart';
import '../../resources/AppColors.dart';
import '../../resources/icons.dart';
import '../DrawerScreen/DrawerController.dart';
import '../DrawerScreen/DrawerScreen.dart';
import 'EquipmentRequest/EquipmentRequest.dart';
import 'equipment_req_controller.dart';

class EquipmentRequest extends StatefulWidget {
  const EquipmentRequest({super.key});

  @override
  State<EquipmentRequest> createState() => _EquipmentRequestState();
}

class _EquipmentRequestState extends State<EquipmentRequest> {
  final EquipmentReqController controller = Get.put(EquipmentReqController());

  @override
  void initState() {
    super.initState();
    // Refresh the list every time this widget is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.refreshList();
    });
  }

  @override
  Widget build(BuildContext context) {
    Get.put(DrawerControllerX());

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.pink,
        title: CommonText(
          "equipment_req".tr(),
          color: AppColors.white,
          size: 16.sp,
        ),
        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: Icon(Icons.menu, color: Colors.white),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            );
          },
        ),
        actions: [
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => Addequipment()),
              ).then((_) {
                // Refresh the list when returning from AddEquipment screen
                controller.refreshList();
              });
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.pink,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.add_circle, color: Colors.white, size: 24),
                  SizedBox(width: 6),
                  Text(
                    "add".tr(),
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      drawer: DrawerView(),
      body: Obx(() {
        // if (controller.isLoading.value) {
        //   return Center(
        //     child: CircularProgressIndicator(color: AppColors.pink),
        //   );
        // }

        // if (controller.equipmentRequests.isEmpty) {
        //   return Center(
        //     child: Column(
        //       mainAxisAlignment: MainAxisAlignment.center,
        //       children: [
        //         CommonText(
        //           "no_equipment_requests".tr(),
        //           color: Colors.grey,
        //           size: 16.sp,
        //         ),
        //         Gap(16.h),
        //         // PrimaryButton(
        //         //   onPressed: controller.fetchEquipmentRequestList,
        //         //   label: 'retry'.tr(),
        //         // ),
        //       ],
        //     ),
        //   );
        // }

        return Column(
          children: [
            Expanded(
              child: RefreshIndicator(
                color: AppColors.pink,
                onRefresh: () async => controller.refreshList(),

                child: ListView.separated(
                  itemCount: controller.equipmentRequests.length,
                  separatorBuilder: (context, index) => Container(
                    height: 6.h,
                    width: double.infinity,
                    color: AppColors.grey200,
                  ),
                  itemBuilder: (context, index) {
                    final item = controller.equipmentRequests[index];

                    print("status = " + item.status.toString());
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
                              gradient: const LinearGradient(
                                colors: [Color(0xFFEBEBEB), Color(0xFFFFDFED)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(6),
                              child: Image.asset(
                                AppIcons.appLogo,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(height: 4.h),
                                InfoRowEquipment(
                                  label: "request".tr(),
                                  value: item
                                      .unique_id, // Use unique_id instead of id
                                ),
                                InfoRowEquipment(
                                  label: "date".tr(),
                                  value: item.date,
                                ),
                                InfoRowEquipment(
                                  label: "item_count".tr(),
                                  value: item.item_count
                                      .toString(), // Use item_count instead of quantity
                                ),
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          // DELETE button
                                          Container(
                                            width: 40,
                                            height: 40,
                                            decoration: BoxDecoration(
                                              color: (item.status.toLowerCase() == "pending" || item.status.toLowerCase() == "cancel")
                                                  ? Colors.redAccent.withOpacity(0.1)
                                                  : Colors.grey.withOpacity(0.1),
                                              borderRadius: BorderRadius.circular(8),
                                            ),
                                            child: IconButton(
                                              icon: Icon(
                                                Icons.delete,
                                                color: (item.status.toLowerCase() == "pending" || item.status.toLowerCase() == "cancel")
                                                    ? Colors.redAccent
                                                    : Colors.grey.withOpacity(0.5),
                                                size: 20,
                                              ),
                                              onPressed: (item.status.toLowerCase() == "pending" ||
                                                  item.status.toLowerCase() == "cancel")
                                                  ? () {
                                                showConfirmDialog(
                                                  title: "delete_title".tr(),
                                                  message: 'delete_message'.tr(),
                                                  onConfirm: () => controller.deleteEquipmentRequest(
                                                    item.unique_id.toString(),
                                                    context,
                                                  ),
                                                );
                                              }
                                                  : null, // disabled if dispatched
                                            ),
                                          ),
                                          SizedBox(width: 10.w),

                                          // VIEW button (always enabled)
                                          Container(
                                            width: 40,
                                            height: 40,
                                            decoration: BoxDecoration(
                                              color: Colors.blue.withOpacity(0.1),
                                              borderRadius: BorderRadius.circular(8),
                                            ),
                                            child: IconButton(
                                              icon: Icon(
                                                Icons.remove_red_eye,
                                                color: Colors.blue,
                                                size: 20,
                                              ),
                                              onPressed: () {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) => EquipmentRequestTable(
                                                      uniqueId: item.unique_id,
                                                    ),
                                                  ),
                                                );
                                              },
                                            ),
                                          ),
                                          SizedBox(width: 10.w),

                                          // EDIT button
                                          Container(
                                            width: 40,
                                            height: 40,
                                            decoration: BoxDecoration(
                                              color: (item.status.toLowerCase() == "cancel"  || item.status.toLowerCase() == "dispatched")
                                                  ? Colors.grey.withOpacity(0.1)
                                                  : Colors.blue.withOpacity(0.1),
                                              borderRadius: BorderRadius.circular(8),
                                            ),
                                            child: IconButton(
                                              icon: Icon(
                                                Icons.edit,
                                                color: (item.status.toLowerCase() == "dispatched" || item.status.toLowerCase() == "cancel")
                                                    ? Colors.grey.withOpacity(0.5)
                                                    : Colors.blue,
                                                size: 20,
                                              ),
                                              onPressed: (item.status.toLowerCase() == "pending")
                                                  ? () async {
                                                final result = await Get.to(
                                                      () => UpdateEquipmentScreen(
                                                    uniqueId: item.unique_id,
                                                  ),
                                                );
                                                if (result == true) {
                                                  controller.refreshList();
                                                }
                                              }
                                                  : null, // disabled if not pending
                                            ),
                                          ),
                                        ],
                                      ),


                                      Gap(10.h),
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 12.w,
                                          vertical: 6.h,
                                        ),
                                        decoration: BoxDecoration(
                                          color: _getStatusColor(item.status),
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                        child: Text(
                                          ApiMessageStringFile2.getApiErrorMessage(item.status),
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white,
                                            fontSize: 12.sp,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        );
      }),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case "pending":
        return Colors.blue;
      case "dispatched":
        return Colors.green;
      case "cancel":
        return Colors.red;
      default:
        return Colors.grey; // fallback for unknown statuses
    }
  }

  Future<bool?> showConfirmDialog({
    required String title,
    required String message,
    required Function onConfirm,
    String confirmText = "yes",
    String cancelText = "no",
    Color confirmColor = Colors.redAccent,
    Color cancelColor = Colors.grey,
  }) {
    return Get.dialog<bool>(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: CommonText(title, size: 20.sp, fontWeight: FontWeight.bold),
        content: CommonText(message, size: 16.sp, fontWeight: FontWeight.w300),
        actionsPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 10,
        ),
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: cancelColor,
              minimumSize: const Size(100, 45),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () => Get.back(result: false),
            child: Text(
              cancelText,
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: confirmColor,
              minimumSize: const Size(100, 45),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () {
              Get.back(result: true);
              onConfirm();
            },
            child: Text(
              confirmText,
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),
          ),
        ],
      ),
      barrierDismissible: false,
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:gap/gap.dart';
// import 'package:kissable/res/components/InfoRow.dart';
// import 'package:kissable/view/Equipment_Request/AddEquipment/AddEquipment.dart';
// import 'package:easy_localization/easy_localization.dart';
// import 'package:get/get.dart' hide Trans;
// import '../../res/components/text.dart';
// import '../../resources/AppColors.dart';
// import '../../resources/icons.dart';
// import '../DrawerScreen/DrawerController.dart';
// import '../DrawerScreen/DrawerScreen.dart';
// import 'EquipmentRequest/EquipmentRequest.dart';
// import 'EquipmentRequest/EquipmentRequestController.dart';
// import 'equipment_req_controller.dart';
//
// class EquipmentRequest extends StatefulWidget {
//   const EquipmentRequest({super.key});
//
//   @override
//   State<EquipmentRequest> createState() => _EquipmentRequestState();
// }
//
// class _EquipmentRequestState extends State<EquipmentRequest> {
//   final EquipmentReqController controller = Get.put(EquipmentReqController());
//   final EquipmentTableRequestController controllertable = Get.put(
//     EquipmentTableRequestController(),
//   );
//
//   @override
//   void initState() {
//     super.initState();
//     // Refresh the list every time this widget is built
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       controller.refreshList();
//       controller.fetchEquipmentRequestList();
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     Get.put(DrawerControllerX());
//
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: AppColors.pink,
//         title: CommonText(
//           "equipment_req".tr(),
//           color: AppColors.white,
//           size: 16.sp,
//         ),
//         leading: Builder(
//           builder: (context) {
//             return IconButton(
//               icon: Icon(Icons.menu, color: Colors.white),
//               onPressed: () {
//                 Scaffold.of(context).openDrawer();
//               },
//             );
//           },
//         ),
//         actions: [
//           GestureDetector(
//             onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (_) => Addequipment()),
//               );
//             },
//             child: Container(
//               padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//               decoration: BoxDecoration(
//                 color: AppColors.pink,
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               child: Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Icon(Icons.add_circle, color: Colors.white, size: 24),
//                   SizedBox(width: 6),
//                   Text(
//                     "add".tr(),
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 16,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//       drawer: DrawerView(),
//       body: Obx(() {
//         // if (controller.isLoading.value) {
//         //   return Center(
//         //     child: CircularProgressIndicator(color: AppColors.pink),
//         //   );
//         // }
//
//         // if (controller.equipmentRequests.isEmpty) {
//         //   return Center(
//         //     child: Column(
//         //       mainAxisAlignment: MainAxisAlignment.center,
//         //       children: [
//         //         CommonText(
//         //           "no_equipment_requests".tr(),
//         //           color: Colors.grey,
//         //           size: 16.sp,
//         //         ),
//         //         Gap(16.h),
//         //         // PrimaryButton(
//         //         //   onPressed: controller.fetchEquipmentRequestList,
//         //         //   label: 'retry'.tr(),
//         //         // ),
//         //       ],
//         //     ),
//         //   );
//         // }
//
//         return Column(
//           children: [
//             Expanded(
//               child: ListView.separated(
//                 itemCount: controller.equipmentRequests.length,
//                 separatorBuilder: (context, index) => Container(
//                   height: 6.h,
//                   width: double.infinity,
//                   color: AppColors.grey200,
//                 ),
//                 itemBuilder: (context, index) {
//                   final item = controller.equipmentRequests[index];
//                   return Padding(
//                     padding: const EdgeInsets.all(20),
//                     child: Row(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Container(
//                           height: 67.h,
//                           width: 67.w,
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(6),
//                             gradient: const LinearGradient(
//                               colors: [Color(0xFFEBEBEB), Color(0xFFFFDFED)],
//                               begin: Alignment.topLeft,
//                               end: Alignment.bottomRight,
//                             ),
//                           ),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(6),
//                             child: Image.asset(
//                               AppIcons.appLogo,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                         SizedBox(width: 12),
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               SizedBox(height: 4.h),
//                               InfoRowEquipment(
//                                 label: "request".tr(),
//                                 value: item.name,
//                               ),
//                               InfoRowEquipment(
//                                 label: "date".tr(),
//                                 value: item.date,
//                               ),
//                               InfoRowEquipment(
//                                 label: "item_count".tr(),
//                                 value: item.quantity.toString(),
//                               ),
//                               Align(
//                                 alignment: Alignment.centerLeft,
//                                 child: Row(
//                                   mainAxisAlignment: MainAxisAlignment.start,
//                                   children: [
//                                     Row(
//                                       children: [
//                                         Container(
//                                           width: 40,
//                                           height: 40,
//                                           decoration: BoxDecoration(
//                                             color: Colors.redAccent.withOpacity(
//                                               0.1,
//                                             ),
//                                             borderRadius: BorderRadius.circular(
//                                               8,
//                                             ),
//                                           ),
//                                           child: IconButton(
//                                             icon: Icon(
//                                               Icons.delete,
//                                               color: Colors.redAccent,
//                                               size: 20,
//                                             ),
//                                             onPressed: () {
//                                               showConfirmDialog(
//                                                 title: "delete_title".tr(),
//                                                 message: 'delete_message'.tr(),
//                                                 onConfirm: () => controller
//                                                     .deleteEquipmentRequest(
//                                                       item.id,
//                                                       context,
//                                                     ),
//                                               );
//                                             },
//                                           ),
//                                         ),
//                                         SizedBox(width: 10.w),
//                                         Container(
//                                           width: 40,
//                                           height: 40,
//                                           decoration: BoxDecoration(
//                                             color: Colors.blue.withOpacity(0.1),
//                                             borderRadius: BorderRadius.circular(
//                                               8,
//                                             ),
//                                           ),
//                                           child: IconButton(
//                                             icon: Icon(
//                                               Icons.remove_red_eye,
//                                               color: Colors.blue,
//                                               size: 20,
//                                             ),
//                                             onPressed: () {
//                                               // First fetch the data
//                                               controllertable
//                                                   .fetchEquipmentRequestDetails(
//                                                     item.id,
//                                                   );
//
//                                               // Then navigate to the table screen
//                                               Navigator.push(
//                                                 context,
//                                                 MaterialPageRoute(
//                                                   builder: (context) =>
//                                                       EquipmentRequestTable(),
//                                                 ),
//                                               );
//                                             },
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                     Gap(10.h),
//                                     Container(
//                                       padding: EdgeInsets.symmetric(
//                                         horizontal: 12.w,
//                                         vertical: 6.h,
//                                       ),
//                                       decoration: BoxDecoration(
//                                         color: item.status == "pending"
//                                             ? Colors.red
//                                             : Colors.green,
//                                         borderRadius: BorderRadius.circular(20),
//                                       ),
//                                       child: Text(
//                                         item.status.toUpperCase(),
//                                         style: TextStyle(
//                                           fontWeight: FontWeight.bold,
//                                           color: Colors.white,
//                                           fontSize: 12.sp,
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ],
//         );
//       }),
//     );
//   }
//
//   Future<bool?> showConfirmDialog({
//     required String title,
//     required String message,
//     required Function onConfirm,
//     String confirmText = "yes",
//     String cancelText = "no",
//     Color confirmColor = Colors.redAccent,
//     Color cancelColor = Colors.grey,
//   }) {
//     return Get.dialog<bool>(
//       AlertDialog(
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//         title: CommonText(title, size: 20.sp, fontWeight: FontWeight.bold),
//         content: CommonText(message, size: 16.sp, fontWeight: FontWeight.w300),
//         actionsPadding: const EdgeInsets.symmetric(
//           horizontal: 20,
//           vertical: 10,
//         ),
//         actions: [
//           ElevatedButton(
//             style: ElevatedButton.styleFrom(
//               backgroundColor: cancelColor,
//               minimumSize: const Size(100, 45),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(8),
//               ),
//             ),
//             onPressed: () => Get.back(result: false),
//             child: Text(
//               cancelText,
//               style: const TextStyle(color: Colors.white, fontSize: 16),
//             ),
//           ),
//           ElevatedButton(
//             style: ElevatedButton.styleFrom(
//               backgroundColor: confirmColor,
//               minimumSize: const Size(100, 45),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(8),
//               ),
//             ),
//             onPressed: () {
//               Get.back(result: true);
//               onConfirm();
//             },
//             child: Text(
//               confirmText,
//               style: const TextStyle(color: Colors.white, fontSize: 16),
//             ),
//           ),
//         ],
//       ),
//       barrierDismissible: false,
//     );
//   }
// }
