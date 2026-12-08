import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:get/get.dart' hide Trans;
import '../../../res/components/Button.dart';
import '../../../res/components/ReusableDropDown.dart';
import '../../../res/components/text.dart';
import '../../../resources/AppColors.dart';
import 'AddEquipmentDropdown.dart';

class Addequipment extends StatefulWidget {
  const Addequipment({super.key});

  @override
  State<Addequipment> createState() => _AddequipmentState();
}

class _AddequipmentState extends State<Addequipment> {
  AddEquipmentController controller = Get.put(AddEquipmentController());

  // @override
  // void initState() {
  //   // TODO: implement initState
  //   super.initState();
  //   controller.dropdowns.refresh();
  //
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white, size: 24),
          onPressed: () => Navigator.pop(context),
        ),
        backgroundColor: AppColors.pink,
        title: CommonText(
          "supplies_request".tr(),
          color: AppColors.white,
          size: 16.sp,
        ),
      ),
      body: Obx(() {
        // Show loading indicator while fetching equipment
        if (controller.isLoading.value) {
          return Center(
            child: CircularProgressIndicator(color: AppColors.pink),
          );
        }

        // Show error message if equipment failed to load
        // if (controller.items.isEmpty) {
        //   return Center(
        //     child: Column(
        //       mainAxisAlignment: MainAxisAlignment.center,
        //       children: [
        //         CommonText(
        //           "failed_to_load_equipment".tr(),
        //           color: Colors.red,
        //           size: 16.sp,
        //         ),
        //         Gap(16.h),
        //         PrimaryButton(
        //           onPressed: controller.fetchEquipmentList,
        //           label: 'retry'.tr(),
        //         ),
        //       ],
        //     ),
        //   );
        // }

        if (controller.dropdowns.isEmpty) {
          controller.addDropdown();
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔹 Title Row
              Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: CommonText(
                      "select_an_item".tr(),
                      size: 14.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  Gap(80.w),
                  Expanded(
                    flex: 3,
                    child: CommonText(
                      "enter_quantity".tr(),
                      size: 14.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(width: 40), // space for buttons
                ],
              ),
              Gap(8.h),

              ...controller.dropdowns.asMap().entries.map((entry) {
                final index = entry.key;
                final value = entry.value;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          // 🔹 Dropdown
                          Expanded(
                            flex: 2,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ReusableDropdown(
                                  items: controller.items,
                                  selectedValue: value["value"] ?? "",
                                  hintText: "select_an_item".tr(),
                                  height: 45,
                                  onChanged: (val) =>
                                      controller.updateDropdown(index, val),
                                ),
                                if (value["hasError"] == true &&
                                    (value["value"] == null ||
                                        value["value"].toString().isEmpty))
                                  Padding(
                                    padding: const EdgeInsets.only(top: 4.0),
                                    child: Text(
                                      "Please select an item".tr(),
                                      style: TextStyle(
                                        color: Colors.red,
                                        fontSize: 12.sp,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),

                          // 🔹 Qty TextField
                          Expanded(
                            flex: 1,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TextField(
                                  decoration: InputDecoration(
                                    hintText: "qty".tr(),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 10,
                                    ),
                                  ),
                                  keyboardType: TextInputType.number,
                                  onChanged: (val) =>
                                      controller.updateQty(index, val),
                                ),
                                if (value["hasError"] == true &&
                                    (value["qty"] == null ||
                                        value["qty"].toString().isEmpty))
                                  Padding(
                                    padding: const EdgeInsets.only(top: 4.0),
                                    child: Text(
                                      "Please enter quantity".tr(),
                                      style: TextStyle(
                                        color: Colors.red,
                                        fontSize: 12.sp,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),

                          // 🔹 Add/Remove buttons
                          if (index == 0)
                            IconButton(
                              icon: const Icon(
                                Icons.add_circle,
                                color: Colors.green,
                                size: 30,
                              ),
                              onPressed: controller.addDropdown,
                            )
                          else
                            IconButton(
                              icon: const Icon(
                                Icons.remove_circle,
                                color: Colors.red,
                                size: 30,
                              ),
                              onPressed: () => controller.removeDropdown(index),
                            ),
                        ],
                      ),
                    ],
                  ),
                );
              }).toList(),

              // 🔹 Dropdown + Quantity rows
              // ...controller.dropdowns.asMap().entries.map((entry) {
              //   final index = entry.key;
              //   final value = entry.value;
              //
              //   return Padding(
              //     padding: const EdgeInsets.only(bottom: 12.0),
              //     child: Row(
              //       children: [
              //         // 🔹 Smaller Dropdown
              //         Expanded(
              //           flex: 2,
              //           child: ReusableDropdown(
              //             items: controller.items,
              //             selectedValue:
              //                 value["value"] ?? "", // Handle null case
              //             hintText: "select_an_item".tr(),
              //             height: 45, // smaller height
              //             onChanged: (val) =>
              //                 controller.updateDropdown(index, val),
              //           ),
              //         ),
              //         const SizedBox(width: 8),
              //
              //         // 🔹 Qty TextField
              //         Expanded(
              //           flex: 1,
              //           child: TextField(
              //             decoration: InputDecoration(
              //               hintText: "qty".tr(),
              //               border: OutlineInputBorder(
              //                 borderRadius: BorderRadius.circular(8),
              //               ),
              //               contentPadding: const EdgeInsets.symmetric(
              //                 horizontal: 10,
              //                 vertical: 10,
              //               ),
              //             ),
              //             keyboardType: TextInputType.text,
              //             onChanged: (val) => controller.updateQty(index, val),
              //           ),
              //         ),
              //         const SizedBox(width: 8),
              //
              //         // 🔹 Only first dropdown shows "+"
              //         if (index == 0)
              //           IconButton(
              //             icon: const Icon(
              //               Icons.add_circle,
              //               color: Colors.green,
              //               size: 30,
              //             ),
              //             onPressed: controller.addDropdown,
              //           )
              //         else
              //           IconButton(
              //             icon: const Icon(
              //               Icons.remove_circle,
              //               color: Colors.red,
              //               size: 30,
              //             ),
              //             onPressed: () => controller.removeDropdown(index),
              //           ),
              //       ],
              //     ),
              //   );
              // }).toList(),
              Gap(10.h),
              PrimaryButton(
                onPressed: () {
                  controller.sendEquipmentRequest(context);
                },
                label: 'send_request'.tr(),
              ),
              Gap(10.h),
            ],
          ),
        );
      }),
    );
  }
}
