import 'package:flutter/material.dart';
import 'package:kissable/core/src/base/getxController.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:gap/gap.dart';
import 'package:kissable/res/components/InfoRow.dart';
import 'package:kissable/view/HomeScreen/Submodules/ViewDetail/DetailsView/Waver_form/WaiverForm.dart';
import '../../../../../helpers/status_labels.dart';
import '../../../../../model/request_model/request_model.dart';
import '../../../../../res/components/Button.dart';
import '../../../../../res/components/ImageGrid.dart';
import '../../RequestView.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:get/get.dart' hide Trans;
import '../../../../../res/components/text.dart';
import '../../../../../resources/AppColors.dart';
import '../../../../../resources/icons.dart';
import 'DetailsViewController.dart';

class DetailsView extends StatefulWidget {
  final String bookingId;

  /// The full order (with its pets), when opened from a request card.
  final RequestData? order;

  const DetailsView({super.key, required this.bookingId, this.order});

  @override
  State<DetailsView> createState() => _DetailsViewState();
}

class _DetailsViewState extends State<DetailsView> {
  final DetailsController controller = sharedController(() => DetailsController());

  @override
  void initState() {
    super.initState();
    debugPrint("bookingId : ${widget.bookingId}");
    controller.buttonLabel.value = 'start_working'.tr();
    // TODO: implement initState
    controller.bookingId.value = widget.bookingId;

    // Multi-pet orders are worked one pet at a time — point the screen at the
    // first pet that still needs work before anything is fetched.
    controller.initPets(
      orderBookingId: int.tryParse(widget.bookingId) ?? 0,
      petList: widget.order?.pets ?? const [],
      groupId: widget.order?.booking_group_id,
    );

    print(controller.bookingId.value);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.fetchRequestDetail(context, controller.workBookingId);
      controller.getCurrentLocation(context); // Add parentheses and context
    });

    // controller.getCurrentLocation;
  }

  /// "Pet 2 of 3 — Buddy" progress banner for the pet being worked on.
  Widget _buildPetProgress() {
    final total = controller.pets.length;
    final done = controller.completedPetCount;
    final active = controller.activePet;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.pink.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: AppColors.pink),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CommonText(
            "pet_progress".tr(
              namedArgs: {"done": done.toString(), "total": total.toString()},
            ),
            fontWeight: FontWeight.w600,
            size: 13.sp,
          ),
          if (active != null) ...[
            SizedBox(height: 4.h),
            CommonText(
              "now_working_on".tr(
                namedArgs: {
                  "index": active.pet_index.toString(),
                  "total": total.toString(),
                  "name": active.pet_name,
                },
              ),
              size: 12.sp,
            ),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    print("booking id frmo another page" + widget.bookingId.toString());
    // final data = widget.requestData; // get the passed data
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.pink,
        title: CommonText("Details", color: AppColors.white, size: 16.sp),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white, size: 24),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Obx(() {
            final detail = controller.requestDetail.value;
            final order = widget.order;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // request-detail carries the order context; the card that
                // opened this screen is only the fallback before it lands.
                if (detail?.is_multi_pet == true ||
                    order?.is_multi_pet == true) ...[
                  StatusChip(
                    label: "multiple_pets".tr(),
                    color: AppColors.pink,
                  ),
                  SizedBox(height: 10.h),
                ],

                // Show Order No only if exists
                InfoRowDetails(
                  label: "order_no".tr(),
                  value: detail?.order_no ?? order?.order_no ?? "",
                ),
                InfoRowDetails(
                  label: "location".tr(),
                  value: detail?.city ?? order?.location ?? "N/A",
                ),
                InfoRowDetails(
                  label: "date_time".tr(),
                  value: detail?.date_time ?? order?.date_time ?? "",
                ),

                // Status Row — order level, not the current pet
                InfoRowDetails(
                  label: "status".tr(),
                  value: statusLabel(
                    detail?.order_status.isNotEmpty == true
                        ? detail!.order_status
                        : (order?.order_status.isNotEmpty == true
                              ? order!.order_status
                              : (detail?.status ?? "")),
                    isCompleted: detail?.order_completed ?? false,
                  ),
                ),

                Builder(
                  builder: (context) {
                    final petCount = (detail?.pet_count ?? 0) > 0
                        ? detail!.pet_count
                        : (order?.pet_count ?? controller.pets.length);
                    final petNames = detail?.pet_names.isNotEmpty == true
                        ? detail!.pet_names
                        : (order?.pet_names ??
                              controller.pets
                                  .map((p) => p.pet_name)
                                  .join(", "));
                    final petsDone =
                        detail?.pets_completed ??
                        order?.pets_completed ??
                        controller.completedPetCount;

                    if (petCount == 0) return const SizedBox.shrink();

                    return Column(
                      children: [
                        InfoRowDetails(
                          label: "pet_count".tr(),
                          value: petCount.toString(),
                        ),
                        InfoRowDetails(
                          label: "pet_names".tr(),
                          value: petNames,
                        ),
                        InfoRowDetails(
                          label: "completed_pets".tr(),
                          value: "$petsDone / $petCount",
                        ),
                      ],
                    );
                  },
                ),

                SizedBox(height: 8.h),

                /// All pets of this order — worked one at a time
                Obx(() {
                  if (controller.pets.isEmpty) return const SizedBox.shrink();

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildPetProgress(),
                      Gap(12),
                      CommonText(
                        "pets".tr(),
                        fontWeight: FontWeight.w500,
                        size: 14.sp,
                      ),
                      Gap(10),
                      ...controller.pets.asMap().entries.map(
                        (entry) => _PetCard(
                          pet: entry.value,
                          isActive: entry.key == controller.activePetIndex.value,
                        ),
                      ),
                      Gap(10),
                    ],
                  );
                }),

                OutlinedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => WaiverformView(
                          booking_Id: widget.bookingId.toString(),
                        ),
                      ),
                    );
                  },

                  style: OutlinedButton.styleFrom(
                    backgroundColor: AppColors.pink,

                    // Pink background
                    foregroundColor: AppColors.white,
                    side: BorderSide(color: Colors.pink),
                    minimumSize: Size(120, 36),
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  child: Text("view_waiver_form".tr()),
                ),

                SizedBox(height: 20.h),

                Container(
                  height: 6.h,
                  width: double.infinity,
                  color: AppColors.grey200,
                ),
                Gap(20),



                // // The grid uploads for the pet being worked on, so name it.
                // Obx(() {
                //   final pet = controller.activePet;
                //   return CommonText(
                //     pet == null
                //         ? "uploaded_images_title".tr()
                //         : "uploaded_images_for_pet".tr(
                //             namedArgs: {"name": pet.pet_name},
                //           ),
                //     fontWeight: FontWeight.w500,
                //     size: 14.sp,
                //   );
                // }),
                //
                // Gap(20),
                //
                // ImageGridWidget(),

                Gap(20),
                // In your DetailsView widget
                Obx(() {
                  final detail = controller.requestDetail.value;
                  if (detail == null) return SizedBox.shrink();

                  // One button, one stage: start the current pet, complete it,
                  // and only after the last pet does Finish Work appear.
                  final stage = controller.workStage;
                  debugPrint("stage : $stage");

                  if (stage == WorkStage.done) {
                    return Text(
                      "completed".tr(),
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.green.shade700,
                      ),
                    );
                  }

                  final remaining =
                      controller.pets.length - controller.completedPetCount;

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      PrimaryButton(
                        onPressed: () => controller.handleWorkAction(context),
                        label: controller.buttonLabel.value,
                      ),

                      // Finish Work stays hidden until every pet is done.
                      if (stage != WorkStage.finishOrder &&
                          controller.pets.isNotEmpty) ...[
                        SizedBox(height: 10.h),
                        Row(
                          children: [
                            Icon(
                              Icons.lock_outline,
                              size: 14.sp,
                              color: AppColors.grey400,
                            ),
                            SizedBox(width: 6.w),
                            Expanded(
                              child: Text(
                                "finish_locked_hint".tr(
                                  namedArgs: {
                                    "remaining": remaining.toString(),
                                  },
                                ),
                                style: TextStyle(
                                  fontSize: 11.sp,
                                  color: AppColors.grey400,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  );
                }),
                Gap(20),
                // HorizontalWeekPicker()
              ],
            );
          }),
        ),
      ),
    );
  }
}

/// A single pet of a multi-pet order.
class _PetCard extends StatelessWidget {
  final PetData pet;
  final bool isActive;

  const _PetCard({required this.pet, this.isActive = false});

  @override
  Widget build(BuildContext context) {
    final isCompleted = pet.is_completed;

    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: isActive ? AppColors.pink.withValues(alpha: 0.06) : AppColors.white,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(
          color: isActive ? AppColors.pink : AppColors.grey400,
          width: isActive ? 1.5 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: CommonText(
                  "${pet.pet_index}. ${pet.pet_name}",
                  fontWeight: FontWeight.w600,
                  size: 14.sp,
                ),
              ),
              if (isActive && !isCompleted) ...[
                StatusChip(label: "current_pet".tr(), color: AppColors.pink),
                SizedBox(width: 6.w),
              ],
              StatusChip(
                label: statusLabel(pet.status, isCompleted: isCompleted),
                color: isCompleted ? Colors.green.shade600 : AppColors.pink,
              ),
            ],
          ),
          SizedBox(height: 10.h),

          /// This pet's own picture next to its own details — never a single
          /// shared image for the whole order.
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // _PetAvatar(pet: pet),
              // SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InfoRowDetails(label: "breed".tr(), value: pet.breed),
                    InfoRowDetails(
                      label: "age".tr(),
                      value: pet.age?.toString() ?? "",
                    ),
                    InfoRowDetails(label: "health".tr(), value: pet.health),
                    InfoRowDetails(
                      label: "slot_time".tr(),
                      value: pet.slot_time,
                    ),
                  ],
                ),
              ),
            ],
          ),

          /// Every image belonging to this pet
          _PetImageStrip(
            label: "before".tr(),
            images: pet.before_image,
            pet: pet,
            type: "0",
          ),
          _PetImageStrip(
            label: "after".tr(),
            images: pet.after_image,
            pet: pet,
            type: "1",
          ),

          /// Upload for THIS pet — saved against its own booking id
          SizedBox(height: 10.h),
          _PetUploadButton(pet: pet),
        ],
      ),
    );
  }
}

/// "Upload Image" action on a pet card. Every upload is tagged with the pet's
/// own booking id, so pets in a multi-pet order never share pictures.
class _PetUploadButton extends StatelessWidget {
  final PetData pet;

  const _PetUploadButton({required this.pet});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<DetailsController>();

    return Obx(() {
      final uploading = controller.isUploadingFor(pet.booking_id);

      return SizedBox(
        width: double.infinity,
        child: OutlinedButton.icon(
          onPressed: uploading
              ? null
              : () => _showUploadSheet(context, controller),
          icon: uploading
              ? SizedBox(
                  height: 14.h,
                  width: 14.w,
                  child: const CircularProgressIndicator(strokeWidth: 2),
                )
              : Icon(Icons.cloud_upload_outlined, size: 16.sp),
          label: Text(
            uploading
                ? "uploading".tr()
                : "upload_image_for_pet".tr(
                    namedArgs: {"name": pet.pet_name},
                  ),
            style: TextStyle(fontSize: 12.sp),
          ),
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.pink,
            side: BorderSide(color: AppColors.pink),
            minimumSize: Size(0, 36.h),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ),
      );
    });
  }

  void _showUploadSheet(BuildContext context, DetailsController controller) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (sheetContext) {
        Widget option({
          required IconData icon,
          required String label,
          required String type,
          required ImageSource source,
        }) {
          return ListTile(
            leading: Icon(icon, color: AppColors.pink),
            title: Text(label, style: TextStyle(fontSize: 13.sp)),
            onTap: () {
              Navigator.of(sheetContext).pop();
              controller.uploadPetImage(
                context,
                pet,
                type: type,
                source: source,
              );
            },
          );
        }

        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: EdgeInsets.all(14.w),
                child: CommonText(
                  "upload_image_for_pet".tr(
                    namedArgs: {"name": pet.pet_name},
                  ),
                  fontWeight: FontWeight.w600,
                  size: 14.sp,
                ),
              ),
              option(
                icon: Icons.camera_alt,
                label: "${"before".tr()} • ${"camera".tr()}",
                type: "0",
                source: ImageSource.camera,
              ),
              option(
                icon: Icons.photo_library,
                label: "${"before".tr()} • ${"gallery".tr()}",
                type: "0",
                source: ImageSource.gallery,
              ),
              const Divider(height: 1),
              option(
                icon: Icons.camera_alt_outlined,
                label: "${"after".tr()} • ${"camera".tr()}",
                type: "1",
                source: ImageSource.camera,
              ),
              option(
                icon: Icons.photo_library_outlined,
                label: "${"after".tr()} • ${"gallery".tr()}",
                type: "1",
                source: ImageSource.gallery,
              ),
              SizedBox(height: 8.h),
            ],
          ),
        );
      },
    );
  }
}


/// Horizontal strip of a single pet's before/after images.
class _PetImageStrip extends StatelessWidget {
  final String label;
  final List<PetImage> images;
  final PetData pet;
  final String type; // "0" before, "1" after

  const _PetImageStrip({
    required this.label,
    required this.images,
    required this.pet,
    required this.type,
  });

  void _openFullScreen(BuildContext context, String url) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: EdgeInsets.all(16.w),
        child: InteractiveViewer(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: Image.network(
              url,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) =>
                  Image.asset(AppIcons.appLogo, fit: BoxFit.contain),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _confirmRemove(BuildContext context, PetImage image) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        title: Text("delete_image_title".tr()),
        content: Text("delete_image_message".tr()),
        actions: [
          OutlinedButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.pink,
              side: BorderSide(color: AppColors.pink),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            child: Text("no".tr()),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.pink,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            child: Text("yes".tr(), style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    Get.find<DetailsController>().removePetImage(
      context,
      petBookingId: pet.booking_id,
      imageId: image.id,
      type: type,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (images.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: EdgeInsets.only(top: 10.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CommonText(label, fontWeight: FontWeight.w500, size: 12.sp),
          SizedBox(height: 6.h),
          SizedBox(
            height: 72.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(vertical: 2.h),
              itemCount: images.length,
              separatorBuilder: (_, __) => SizedBox(width: 10.w),
              itemBuilder: (context, index) {
                final image = images[index];
                final url = image.image;

                return SizedBox(
                  height: 68.h,
                  width: 68.w,
                  // The badge sits INSIDE the thumbnail — a negative offset
                  // gets clipped by the horizontal list.
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      GestureDetector(
                        onTap: () => _openFullScreen(context, url),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(6.r),
                          child: Image.network(
                            url,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              color: AppColors.grey200,
                              child: Icon(
                                Icons.broken_image_outlined,
                                size: 18.sp,
                                color: AppColors.grey400,
                              ),
                            ),
                            loadingBuilder: (context, child, progress) =>
                                progress == null
                                ? child
                                : Container(
                                    color: AppColors.grey200,
                                    child: const Center(
                                      child: SizedBox(
                                        height: 16,
                                        width: 16,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                        ),
                                      ),
                                    ),
                                  ),
                          ),
                        ),
                      ),

                      /// Remove, so a picture can be replaced per pet
                      Positioned(
                        top: 2,
                        right: 2,
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () => _confirmRemove(context, image),
                          child: Container(
                            height: 20.w,
                            width: 20.w,
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.55),
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white70),
                            ),
                            child: Icon(
                              Icons.close_rounded,
                              size: 12.sp,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
