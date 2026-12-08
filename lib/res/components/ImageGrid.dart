import 'dart:io';
import 'package:kissable/core/src/base/getxController.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kissable/res/components/text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:get/get.dart' hide Trans;

import '../../resources/AppColors.dart';
import '../../view/HomeScreen/Submodules/ViewDetail/DetailsView/DetailsViewController.dart';

class ImageGridWidget extends StatelessWidget {
  final DetailsController controller = sharedController(() => DetailsController());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final status = controller.requestDetail.value?.status.toLowerCase();
      print("status: $status");

      final isAssigned = status == "assigned" || status == "pending";
      final isWorkStarted = status == "work started" || status == "in progress";
      final isCompleted = status == "completed";

      final hasBeforeImages = controller.beforeImages.isNotEmpty;
      final hasAfterImages = controller.afterImages.isNotEmpty;

      // Show placeholder if both before and after images are empty
      if (!hasBeforeImages && !hasAfterImages && !isCompleted) {
        return Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Container(
                width: 100.w,
                height: 100.h,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Icon(
                    Icons.image_not_supported_outlined,
                    size: 36,
                    color: Colors.grey[600],
                  ),
                ),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonText.medium(
                      "image_not_found".tr(),
                      fontWeight: FontWeight.w500,
                      size: 14.sp,
                    ),
                    SizedBox(height: 12.h),
                    ElevatedButton(
                      onPressed: () => controller.pickImages(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.pink,
                        foregroundColor: AppColors.white,
                        minimumSize: Size(120.w, 40.h),
                        padding: EdgeInsets.symmetric(
                          horizontal: 20.w,
                          vertical: 10.h,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      child: Text("upload".tr()),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }

      return Obx(() {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Before Images Section
            CommonText.medium(
              "Before Images".tr(),
              fontWeight: FontWeight.w500,
              size: 14.sp,
            ),
            SizedBox(height: 8.h),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount:
                  controller.beforeImages.length +
                  1, // Show "Add More" only if isAssigned is false
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16.w,
                mainAxisSpacing: 11.h,
                childAspectRatio: 1,
              ),
              itemBuilder: (context, index) {
                if (index == controller.beforeImages.length) {
                  // if (isCompleted || isAssigned) {
                  //   // Show "Add More" button when isAssigned is false
                  //   return GestureDetector(
                  //     onTap: () => controller.pickImages(context),
                  //     child: Container(
                  //       decoration: BoxDecoration(
                  //         color: Colors.grey[100],
                  //         borderRadius: BorderRadius.circular(12),
                  //       ),
                  //       child: Column(
                  //         mainAxisAlignment: MainAxisAlignment.center,
                  //         children: [
                  //           Icon(
                  //             Icons.add_photo_alternate_outlined,
                  //             size: 32,
                  //             color: Colors.grey[600],
                  //           ),
                  //           SizedBox(height: 8.h),
                  //           Text(
                  //             "add_more".tr(),
                  //             style: TextStyle(
                  //               fontSize: 12.sp,
                  //               color: Colors.grey[700],
                  //             ),
                  //           ),
                  //         ],
                  //       ),
                  //     ),
                  //   );
                  // } else {
                  //   // Show message when isAssigned is true
                  //   return Center(
                  //     child: CommonText.medium(
                  //       "cannot_add_images".tr(),
                  //       fontWeight: FontWeight.w500,
                  //       size: 12.sp,
                  //       color: Colors.grey[700],
                  //     ),
                  //   );
                  // }
                  return GestureDetector(
                    onTap: () {
                      controller.selectValue.value = 0;
                      controller.pickImages(context);
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.add_photo_alternate_outlined,
                            size: 32,
                            color: Colors.grey[600],
                          ),
                          SizedBox(height: 8.h),
                          Text(
                            "add_more".tr(),
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: Colors.grey[700],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }
                final serverImage = controller.beforeImages[index];
                return Stack(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 4,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          serverImage.image,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                          errorBuilder: (context, error, stackTrace) =>
                              Container(
                                color: Colors.grey[300],
                                child: Icon(Icons.error, color: Colors.red),
                              ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 6,
                      right: 6,
                      child: GestureDetector(
                        onTap: () => controller
                            .removeImage(serverImage.id, context)
                            .then((value) {
                          controller.fetchRequestDetail(
                            context,
                            controller.bookingId.toString(),
                          );
                        }),
                        child: Container(
                          padding: EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.7),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.close,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                      ),
                    ),
                    // if (isCompleted || isAssigned)
                    //   Positioned(
                    //     top: 6,
                    //     right: 6,
                    //     child: GestureDetector(
                    //       onTap: () => controller
                    //           .removeImage(serverImage.id, context)
                    //           .then((value) {
                    //             controller.fetchRequestDetail(
                    //               context,
                    //               controller.bookingId.toString(),
                    //             );
                    //           }),
                    //       child: Container(
                    //         padding: EdgeInsets.all(6),
                    //         decoration: BoxDecoration(
                    //           color: Colors.black.withOpacity(0.7),
                    //           shape: BoxShape.circle,
                    //         ),
                    //         child: Icon(
                    //           Icons.close,
                    //           color: Colors.white,
                    //           size: 18,
                    //         ),
                    //       ),
                    //     ),
                    //   ),
                  ],
                );
              },
            ),
            SizedBox(height: 16.h),

            // After Images Section
            CommonText.medium(
              "After Images".tr(),
              fontWeight: FontWeight.w500,
              size: 14.sp,
            ),
            SizedBox(height: 8.h),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount:
                  controller.afterImages.length +
                  1, // Show "Add More" only if isAssigned is true
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16.w,
                mainAxisSpacing: 11.h,
                childAspectRatio: 1,
              ),
              itemBuilder: (context, index) {
                if (index == controller.afterImages.length) {
                  // if (isWorkStarted && !isAssigned || isCompleted) {
                  //   // Show "Add More" button when isAssigned is true
                  //   return GestureDetector(
                  //     onTap: () => controller.pickImages(context),
                  //     child: Container(
                  //       decoration: BoxDecoration(
                  //         color: Colors.grey[100],
                  //         borderRadius: BorderRadius.circular(12),
                  //       ),
                  //       child: Column(
                  //         mainAxisAlignment: MainAxisAlignment.center,
                  //         children: [
                  //           Icon(
                  //             Icons.add_photo_alternate_outlined,
                  //             size: 32,
                  //             color: Colors.grey[600],
                  //           ),
                  //           SizedBox(height: 8.h),
                  //           Text(
                  //             "add_more".tr(),
                  //             style: TextStyle(
                  //               fontSize: 12.sp,
                  //               color: Colors.grey[700],
                  //             ),
                  //           ),
                  //         ],
                  //       ),
                  //     ),
                  //   );
                  // } else {
                  //   // Show message when isAssigned is false
                  //   return Center(
                  //     child: CommonText.medium(
                  //       "cannot_add_images".tr(),
                  //       fontWeight: FontWeight.w500,
                  //       size: 12.sp,
                  //       color: Colors.grey[700],
                  //     ),
                  //   );
                  // }
                  return GestureDetector(
                    onTap: () {
                      controller.selectValue.value = 1;
                      controller.pickImages(context);
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.add_photo_alternate_outlined,
                            size: 32,
                            color: Colors.grey[600],
                          ),
                          SizedBox(height: 8.h),
                          Text(
                            "add_more".tr(),
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: Colors.grey[700],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }
                final serverImage = controller.afterImages[index];
                return Stack(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 4,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          serverImage.image,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                          errorBuilder: (context, error, stackTrace) =>
                              Container(
                                color: Colors.grey[300],
                                child: Icon(Icons.error, color: Colors.red),
                              ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 6,
                      right: 6,
                      child: GestureDetector(
                        onTap: () => controller
                            .removeImage(serverImage.id, context)
                            .then((value) {
                          controller.fetchRequestDetail(
                            context,
                            controller.bookingId.toString(),
                          );
                        }),
                        child: Container(
                          padding: EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.7),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.close,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                      ),
                    ),
                    // if (isWorkStarted && !isAssigned || isCompleted)
                    //   Positioned(
                    //     top: 6,
                    //     right: 6,
                    //     child: GestureDetector(
                    //       onTap: () => controller
                    //           .removeImage(serverImage.id, context)
                    //           .then((value) {
                    //             controller.fetchRequestDetail(
                    //               context,
                    //               controller.bookingId.toString(),
                    //             );
                    //           }),
                    //       child: Container(
                    //         padding: EdgeInsets.all(6),
                    //         decoration: BoxDecoration(
                    //           color: Colors.black.withOpacity(0.7),
                    //           shape: BoxShape.circle,
                    //         ),
                    //         child: Icon(
                    //           Icons.close,
                    //           color: Colors.white,
                    //           size: 18,
                    //         ),
                    //       ),
                    //     ),
                    //   ),
                  ],
                );
              },
            ),

            SizedBox(height: 16.h),

            // Retry button for failed uploads
            if (controller.uploadingStatus.values.any(
              (status) => status == 'error',
            ))
              Padding(
                padding: EdgeInsets.only(top: 16.h),
                child: ElevatedButton(
                  onPressed: () => controller.uploadImages(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.white,
                  ),
                  child: Text("retry_failed_uploads".tr()),
                ),
              ),
          ],
        );
      });
    });
  }
}

// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:kissable/res/components/text.dart';
// import 'package:easy_localization/easy_localization.dart';
// import 'package:get/get.dart' hide Trans;
//
// import '../../resources/AppColors.dart';
// import '../../view/HomeScreen/Submodules/ViewDetail/DetailsView/DetailsViewController.dart';
//
// class ImageGridWidget extends StatelessWidget {
//   final DetailsController controller = Get.put(DetailsController());
//
//   @override
//   Widget build(BuildContext context) {
//     return Obx(() {
//       // final isPending =
//       //     (controller.requestDetail.value?.status ?? '').toLowerCase() ==
//       //     "work_started";
//
//       final statuslower = controller.requestDetail.value?.status;
//       print("status lower" + statuslower.toString());
//       final status = controller.requestDetail.value?.status.toLowerCase();
//       // final completed = "completed";
//
//       final isAssigned = status == "assigned" || status == "pending";
//       final isWorkStarted = status == "work started" || status == "in progress";
//       final isCompleted = status == "completed";
//
//       final hasBeforeImages = controller.beforeImages.isNotEmpty;
//       final hasAfterImages = controller.afterImages.isNotEmpty;
//
//       // Show placeholder if both before and after images are empty
//       if (!hasBeforeImages && !hasAfterImages && !isCompleted) {
//         return Container(
//           width: double.infinity,
//           padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
//           decoration: BoxDecoration(
//             color: Colors.grey[100],
//             borderRadius: BorderRadius.circular(12),
//           ),
//           child: Row(
//             children: [
//               Container(
//                 width: 100.w,
//                 height: 100.h,
//                 decoration: BoxDecoration(
//                   color: Colors.grey[300],
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 child: Center(
//                   child: Icon(
//                     Icons.image_not_supported_outlined,
//                     size: 36,
//                     color: Colors.grey[600],
//                   ),
//                 ),
//               ),
//               SizedBox(width: 16.w),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     CommonText.medium(
//                       "image_not_found".tr(),
//                       fontWeight: FontWeight.w500,
//                       size: 14.sp,
//                     ),
//                     SizedBox(height: 12.h),
//                     ElevatedButton(
//                       onPressed: () => controller.pickImages(context),
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: AppColors.pink,
//                         foregroundColor: AppColors.white,
//                         minimumSize: Size(120.w, 40.h),
//                         padding: EdgeInsets.symmetric(
//                           horizontal: 20.w,
//                           vertical: 10.h,
//                         ),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(6),
//                         ),
//                       ),
//                       child: Text("upload".tr()),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         );
//       }
//
//       return Obx(() {
//         return Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Before Images Section
//             CommonText.medium(
//               "Before Images".tr(),
//               fontWeight: FontWeight.w500,
//               size: 14.sp,
//             ),
//             SizedBox(height: 8.h),
//
//             GridView.builder(
//               shrinkWrap: true,
//               physics: NeverScrollableScrollPhysics(),
//               itemCount:
//                   controller.beforeImages.length +
//                   (isAssigned
//                       ? 0
//                       : 1), // Show "Add More" only if isAssigned is false              // Always show add-more
//               gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                 crossAxisCount: 2,
//                 crossAxisSpacing: 16.w,
//                 mainAxisSpacing: 11.h,
//                 childAspectRatio: 1,
//               ),
//               itemBuilder: (context, index) {
//                 if (index == controller.beforeImages.length && isAssigned) {
//                   return GestureDetector(
//                     onTap: () {
//                       if (!isAssigned)
//                         controller.pickImages(context); // Only allow if pending
//                     },
//                     child: Container(
//                       decoration: BoxDecoration(
//                         color: Colors.grey[100],
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Icon(
//                             Icons.add_photo_alternate_outlined,
//                             size: 32,
//                             color: isAssigned
//                                 ? Colors.grey[600]
//                                 : Colors.grey[300],
//                           ),
//                           SizedBox(height: 8.h),
//                           Text(
//                             "add_more".tr(),
//                             style: TextStyle(
//                               fontSize: 12.sp,
//                               color: isAssigned
//                                   ? Colors.grey[700]
//                                   : Colors.grey[400],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 }
//
//                 final serverImage = controller.beforeImages[index];
//                 return Stack(
//                   children: [
//                     Container(
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(12),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black12,
//                             blurRadius: 4,
//                             offset: Offset(0, 2),
//                           ),
//                         ],
//                       ),
//                       child: ClipRRect(
//                         borderRadius: BorderRadius.circular(12),
//                         child: Image.network(
//                           serverImage.image,
//                           fit: BoxFit.cover,
//                           width: double.infinity,
//                           height: double.infinity,
//                           errorBuilder: (context, error, stackTrace) =>
//                               Container(
//                                 color: Colors.grey[300],
//                                 child: Icon(Icons.error, color: Colors.red),
//                               ),
//                         ),
//                       ),
//                     ),
//                     Positioned(
//                       top: 6,
//                       right: 6,
//                       child: GestureDetector(
//                         onTap: () => controller
//                             .removeImage(serverImage.id, context)
//                             .then((value) {
//                               controller.fetchRequestDetail(
//                                 context,
//                                 controller.bookingId.toString(),
//                               );
//                             }),
//                         child: Container(
//                           padding: EdgeInsets.all(6),
//                           decoration: BoxDecoration(
//                             color: Colors.black.withOpacity(0.7),
//                             shape: BoxShape.circle,
//                           ),
//                           child: Icon(
//                             Icons.close,
//                             color: Colors.white,
//                             size: 18,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 );
//               },
//             ),
//             SizedBox(height: 16.h),
//
//             // After Images Section
//             CommonText.medium(
//               "After Images".tr(),
//               fontWeight: FontWeight.w500,
//               size: 14.sp,
//             ),
//
//             SizedBox(height: 8.h),
//
//             GridView.builder(
//               shrinkWrap: true,
//               physics: NeverScrollableScrollPhysics(),
//               itemCount:
//                   controller.afterImages.length +
//                   (isAssigned
//                       ? 1
//                       : 0), // Show "Add More" only if isAssigned is true              // Always show add-more
//               gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                 crossAxisCount: 2,
//                 crossAxisSpacing: 16.w,
//                 mainAxisSpacing: 11.h,
//                 childAspectRatio: 1,
//               ),
//               itemBuilder: (context, index) {
//                 if (index == controller.afterImages.length && isAssigned) {
//                   return GestureDetector(
//                     onTap: () {
//                       controller.pickImages(
//                         context,
//                       ); // Only allow if not pending
//                     },
//                     child: Container(
//                       decoration: BoxDecoration(
//                         color: Colors.grey[100],
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Icon(
//                             Icons.add_photo_alternate_outlined,
//                             size: 32,
//                             color: isAssigned
//                                 ? Colors.grey[600]
//                                 : Colors.grey[300],
//                           ),
//                           SizedBox(height: 8.h),
//                           Text(
//                             "add_more".tr(),
//                             style: TextStyle(
//                               fontSize: 12.sp,
//                               color: isAssigned
//                                   ? Colors.grey[700]
//                                   : Colors.grey[400],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 }
//
//                 final serverImage = controller.afterImages[index];
//                 return Stack(
//                   children: [
//                     Container(
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(12),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black12,
//                             blurRadius: 4,
//                             offset: Offset(0, 2),
//                           ),
//                         ],
//                       ),
//                       child: ClipRRect(
//                         borderRadius: BorderRadius.circular(12),
//                         child: Image.network(
//                           serverImage.image,
//                           fit: BoxFit.cover,
//                           width: double.infinity,
//                           height: double.infinity,
//                           errorBuilder: (context, error, stackTrace) =>
//                               Container(
//                                 color: Colors.grey[300],
//                                 child: Icon(Icons.error, color: Colors.red),
//                               ),
//                         ),
//                       ),
//                     ),
//                     Positioned(
//                       top: 6,
//                       right: 6,
//                       child: GestureDetector(
//                         onTap: () =>
//                             controller.removeImage(serverImage.id, context),
//                         child: Container(
//                           padding: EdgeInsets.all(6),
//                           decoration: BoxDecoration(
//                             color: Colors.black.withOpacity(0.7),
//                             shape: BoxShape.circle,
//                           ),
//                           child: Icon(
//                             Icons.close,
//                             color: Colors.white,
//                             size: 18,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 );
//               },
//             ),
//
//             SizedBox(height: 16.h),
//
//             // Retry button for failed uploads
//             if (controller.uploadingStatus.values.any(
//               (status) => status == 'error',
//             ))
//               Padding(
//                 padding: EdgeInsets.only(top: 16.h),
//                 child: ElevatedButton(
//                   onPressed: () => controller.uploadImages(context),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.orange,
//                     foregroundColor: Colors.white,
//                   ),
//                   child: Text("retry_failed_uploads".tr()),
//                 ),
//               ),
//           ],
//         );
//       });
//     });
//   }
// }
