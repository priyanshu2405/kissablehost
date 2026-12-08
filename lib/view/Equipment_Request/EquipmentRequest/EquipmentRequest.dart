import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:get/get.dart' hide Trans;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kissable/view/Equipment_Request/EquipmentRequest/EquipmentRequestController.dart';
import '../../../res/components/text.dart';
import '../../../resources/AppColors.dart';

class EquipmentRequestTable extends StatelessWidget {
  final String uniqueId;

  EquipmentRequestTable({super.key, required this.uniqueId});

  final EquipmentTableRequestController controller = Get.put(
    EquipmentTableRequestController(),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.pink,
        title: CommonText(
          "equipment_req".tr(),
          color: AppColors.white,
          size: 16.sp,
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white, size: 24),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Obx(() {
          // Reset controller and call API when uniqueId changes
          if (controller.currentUniqueId.value != uniqueId) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              controller.resetData();
              controller.fetchEquipmentRequestDetails(uniqueId);
            });
          }

          // if (controller.isLoading.value) {
          //   return Center(child: CircularProgressIndicator(color: AppColors.pink));
          // }

          if (controller.equipmentDetails.value == null) {
            return Center(child: Text("no_data_available".tr()));
          }

          final details = controller.equipmentDetails.value!;

          if (details.items.isEmpty) {
            return Center(child: Text("no_items_available".tr()));
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Display unique_id
              // Padding(
              //   padding: const EdgeInsets.only(bottom: 16.0),
              //   child: Text(
              //     "${'request_id'.tr()}: ${details.unique_id}",
              //     style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
              //   ),
              // ),

              // Simple table without horizontal scrolling
              Expanded(
                child: SingleChildScrollView(
                  child: Table(
                    border: TableBorder.all(color: Colors.grey),
                    columnWidths: const {
                      0: FlexColumnWidth(2),
                      1: FixedColumnWidth(100),
                      2: FixedColumnWidth(90),
                    },
                    children: [
                      // Header row
                      TableRow(
                        decoration: BoxDecoration(color: Colors.grey[300]),
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              'equipment_name'.tr(),
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              'ask'.tr(),
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              'received'.tr(),
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),

                      // Data rows for each item
                      ...details.items.map((item) {
                        return TableRow(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                item.name.isNotEmpty ? item.name : "N/A",
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(item.quantity.toString()),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(item.quantity_approved.toString()),
                            ),
                          ],
                        );
                      }).toList(),
                    ],
                  ),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}

