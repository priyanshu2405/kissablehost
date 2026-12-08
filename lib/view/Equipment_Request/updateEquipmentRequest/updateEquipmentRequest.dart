// update_equipment_screen.dart
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart' hide Trans;
import 'package:kissable/view/Equipment_Request/updateEquipmentRequest/updateEquipmentController.dart';

import '../../../res/components/Button.dart';
import '../../../res/components/ReusableDropDown.dart';
import '../../../res/components/text.dart';
import '../../../resources/AppColors.dart';

class UpdateEquipmentScreen extends StatefulWidget {
  final String uniqueId;

  const UpdateEquipmentScreen({super.key, required this.uniqueId});

  @override
  State<UpdateEquipmentScreen> createState() => _UpdateEquipmentScreenState();
}

class _UpdateEquipmentScreenState extends State<UpdateEquipmentScreen> {
  UpdateEquipmentController controller = Get.put(UpdateEquipmentController());

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.initializeWithRequest(widget.uniqueId);
    });
  }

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
          "update_supplies_request".tr(),
          color: AppColors.white,
          size: 16.sp,
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(
            child: CircularProgressIndicator(color: AppColors.pink),
          );
        }

        if (controller.equipmentItems.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "No equipment available",
                  style: TextStyle(fontSize: 16.sp, color: Colors.grey),
                ),
                Gap(16.h),
                ElevatedButton(
                  onPressed: () => controller.fetchEquipmentList(),
                  child: Text("Retry"),
                ),
              ],
            ),
          );
        }

        return Obx(() {
          if (controller.isFetchingDetails.value) {
            return Center(
              child: CircularProgressIndicator(color: AppColors.pink),
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header row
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
                    const SizedBox(width: 40),
                  ],
                ),
                Gap(8.h),

                // Dropdowns and quantity fields
                ...controller.dropdowns.asMap().entries.map((entry) {
                  final index = entry.key;
                  final value = entry.value;

                  final qtyController = TextEditingController(
                    text: value["qty"] ?? "",
                  );

                  final hasError =
                      controller.showValidationErrors.value &&
                      (value["value"] == null ||
                          value["value"]!.isEmpty ||
                          value["qty"] == null ||
                          value["qty"]!.isEmpty);

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ReusableDropdown(
                                items: controller.getAvailableItemsForDropdown(
                                  index,
                                ),
                                selectedValue: value["value"] ?? "",
                                hintText: "select_an_item".tr(),
                                height: 45,
                                onChanged: (val) =>
                                    controller.updateDropdown(index, val),
                              ),

                              if (hasError &&
                                  (value["value"] == null ||
                                      value["value"]!.isEmpty))
                                Padding(
                                  padding: const EdgeInsets.only(top: 4.0),
                                  child: Text(
                                    "select_item".tr(),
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

                        Expanded(
                          flex: 1,
                          child: TextField(
                            controller: qtyController,
                            decoration: InputDecoration(
                              hintText: "qty".tr(),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 10,
                              ),
                              errorMaxLines:
                                  3, // 👈 allow wrapping instead of truncating

                              errorText:
                                  hasError &&
                                      (value["qty"] == null ||
                                          value["qty"]!.isEmpty)
                                  ? "select_qty".tr()
                                  : null,
                            ),

                            keyboardType: TextInputType.text,
                            onChanged: (val) =>
                                controller.updateQty(index, val),
                          ),
                        ),

                        const SizedBox(width: 8),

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
                  );
                }).toList(),

                // Add new item button
                Align(
                  alignment: Alignment.centerRight,
                  child: IconButton(
                    icon: const Icon(
                      Icons.add_circle,
                      color: Colors.green,
                      size: 40,
                    ),
                    onPressed: controller.addDropdown,
                  ),
                ),

                Gap(20.h),
                Obx(() {
                  if (controller.isUpdating.value) {
                    return Center(
                      child: CircularProgressIndicator(color: AppColors.pink),
                    );
                  }
                  return PrimaryButton(
                    onPressed: () => controller.updateEquipmentRequest(context),
                    label: 'update_request'.tr(),
                  );
                }),
                Gap(10.h),
              ],
            ),
          );
        });
      }),
    );
  }
} //   final List<EquipmentRequestDetail> existingItems;
