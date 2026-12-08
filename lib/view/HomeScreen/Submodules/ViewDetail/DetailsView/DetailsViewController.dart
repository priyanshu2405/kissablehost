import 'dart:io';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart' hide Trans;
import 'package:image_picker/image_picker.dart';
import 'package:kissable/core/src/base/getxController.dart';
import 'package:kissable/view/HomeScreen/HomeView.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../../../common/alerts.dart';
import '../../../../../data/Services/homepageRepository/homeServices.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../data/network/event.dart';
import '../../../../../model/endWorkModel/end_work_model.dart';
import '../../../../../model/request_detail/request_detail_model.dart';
import '../../../../../model/request_model/request_model.dart';
import '../../../../../model/startWorkModel/start_work_model.dart';
import '../../../../../model/uploadImageModel/upload_image_model.dart';
import '../../../HomeViewController.dart';

/// The one action available to the host at any moment of an order.
enum WorkStage {
  /// Start work on the current (first pending) pet
  startPet,

  /// Complete the pet that is currently in progress
  completePet,

  /// Every pet is done — close the order
  finishOrder,

  /// Order already closed
  done,
}

class DetailsController extends BaseController {
  RxList<XFile> selectedImages = <XFile>[].obs;
  final ImagePicker _picker = ImagePicker();
  RxBool isPicking = false.obs;
  RxString buttonLabel = 'START WORKING'.obs;
  Rx<RequestDetailData?> requestDetail = Rx<RequestDetailData?>(null);
  RxString status = "".obs; // 👈 new reactive variable
  // RxBool isPicking = false.obs; // To prevent multiple simultaneous pickers

  final HomeRepository _homeRepository = HomeRepository();
  RxMap<int, String> uploadingStatus = <int, String>{}.obs;
  RxMap<int, int> imageIds = <int, int>{}.obs; // Store server image IDs
  RxList<BookingImage> beforeImages = <BookingImage>[].obs;
  RxList<BookingImage> afterImages = <BookingImage>[].obs;

  Position? currentPosition;
  RxBool imagesUploaded = false.obs;
  var bookingId = "".obs; // reactive variable for bookingId

  final HomeController homeController = sharedController(() => HomeController());


  RxInt selectValue = 0.obs;

  // ───────────────────────── per-pet work queue ─────────────────────────
  // A multi-pet order is worked one pet at a time: start_work / end_work are
  // always sent with the CURRENT pet's booking_id, never the order id.

  /// Every pet of the order, in slot order.
  RxList<PetData> pets = <PetData>[].obs;

  /// Index into [pets] of the pet being worked on (-1 when all are done).
  RxInt activePetIndex = (-1).obs;

  /// Status of the active pet: pending / assigned / work started / completed.
  RxString activePetStatus = "".obs;

  /// pet_index / pet_count / pets_remaining / is_last_pet from the last
  /// start_work or end_work call.
  Rx<WorkProgress?> workProgress = Rx<WorkProgress?>(null);

  /// The order id (falls back to the booking id for single-pet orders).
  RxInt orderId = 0.obs;

  /// booking_group_id — how a multi-pet order is closed with Finish Work.
  RxString bookingGroupId = "".obs;

  /// Group id from the detail response, falling back to whatever the card
  /// supplied before the response landed.
  String get orderGroupId {
    final fromDetail = requestDetail.value?.booking_group_id ?? "";
    return fromDetail.isNotEmpty ? fromDetail : bookingGroupId.value;
  }

  PetData? get activePet =>
      (activePetIndex.value >= 0 && activePetIndex.value < pets.length)
      ? pets[activePetIndex.value]
      : null;

  /// Booking id every work call must use — the active pet's, or the order's
  /// own id for single-pet / legacy bookings.
  String get workBookingId =>
      (activePet?.booking_id ?? 0) != 0
      ? activePet!.booking_id.toString()
      : bookingId.value;

  bool get allPetsCompleted =>
      pets.isNotEmpty && pets.every((pet) => pet.is_completed);

  int get completedPetCount => pets.where((pet) => pet.is_completed).length;

  /// True once the order itself has been closed with Finish Work.
  RxBool orderFinished = false.obs;

  /// The single action the host is allowed to take right now.
  ///
  /// Pet 1 start → complete → Pet 2 start → complete → … → Finish Work.
  /// Only one pet is ever actionable, and Finish Work stays out of reach
  /// until every pet is completed.
  WorkStage get workStage {
    // Single-pet / legacy bookings keep the old order-level behaviour.
    if (pets.isEmpty) {
      final status = _normalize(requestDetail.value?.status ?? '');
      if (status == "completed") return WorkStage.done;
      if (_isInProgress(status)) return WorkStage.finishOrder;
      return WorkStage.startPet;
    }

    if (orderFinished.value || requestDetail.value?.order_completed == true) {
      return WorkStage.done;
    }

    if (allPetsCompleted) return WorkStage.finishOrder;

    return _isInProgress(activePetStatus.value)
        ? WorkStage.completePet
        : WorkStage.startPet;
  }

  /// Label for the single action button, derived from [workStage].
  String get actionLabel {
    switch (workStage) {
      case WorkStage.startPet:
        final pet = activePet;
        return pet == null
            ? "start_working".tr()
            : "start_work_for_pet".tr(namedArgs: {"name": pet.pet_name});
      case WorkStage.completePet:
        final pet = activePet;
        return pet == null
            ? "complete_work".tr()
            : "complete_pet".tr(namedArgs: {"name": pet.pet_name});
      case WorkStage.finishOrder:
        return "finish_working".tr();
      case WorkStage.done:
        return "completed".tr();
    }
  }

  /// Seed the queue from the order card and point the screen at the first pet
  /// that still needs work.
  void initPets({
    required int orderBookingId,
    required List<PetData> petList,
    String? groupId,
  }) {
    // The controller is a singleton — clear the previous order's progress.
    orderFinished.value = false;
    workProgress.value = null;
    bookingGroupId.value = groupId ?? "";

    orderId.value = orderBookingId;

    if (petList.isEmpty) {
      pets.clear();
      activePetIndex.value = -1;
      bookingId.value = orderBookingId.toString();
      return;
    }

    // A pet already mid-work wins over the first pending one.
    var next = petList.indexWhere(
      (pet) => !pet.is_completed && _isInProgress(pet.status),
    );
    if (next == -1) {
      next = petList.indexWhere((pet) => !pet.is_completed);
    }

    pets.assignAll(petList);
    activePetIndex.value = next;

    if (next != -1) {
      final pet = pets[next];
      bookingId.value = pet.booking_id.toString();
      activePetStatus.value = pet.status;
      _updateButtonLabel(pet.status);
    } else {
      bookingId.value = orderBookingId.toString();
      activePetStatus.value = "completed";
      _refreshActionLabel(); // every pet done → Finish Work
    }
  }

  /// The API spells statuses both ways ("work_started" / "work started").
  String _normalize(String status) =>
      status.toLowerCase().trim().replaceAll("_", " ");

  bool _isInProgress(String status) {
    final s = _normalize(status);
    return s == "work started" || s == "in progress" || s == "started";
  }

  /// Rebuild the queue from the server copy of the order, keeping the user on
  /// the pet they are working on.
  void syncPets(List<PetData> serverPets) {
    pets.assignAll(serverPets);

    final currentId = int.tryParse(bookingId.value) ?? 0;

    // 1. the pet already on screen, 2. any pet mid-work, 3. the next pending one
    var index = pets.indexWhere(
      (pet) => pet.booking_id == currentId && !pet.is_completed,
    );
    if (index == -1) {
      index = pets.indexWhere(
        (pet) => !pet.is_completed && _isInProgress(pet.status),
      );
    }
    if (index == -1) {
      index = pets.indexWhere((pet) => !pet.is_completed);
    }

    activePetIndex.value = index;

    if (index == -1) {
      activePetStatus.value = "completed";
      _refreshActionLabel(); // every pet done → Finish Work
      return;
    }

    final pet = pets[index];
    bookingId.value = pet.booking_id.toString();
    activePetStatus.value = pet.status;

    // Images belong to the pet, not the order.
    beforeImages.value = _toBookingImages(pet.before_image, pet.booking_id);
    afterImages.value = _toBookingImages(pet.after_image, pet.booking_id);

    _updateButtonLabel(pet.status);
  }

  List<BookingImage> _toBookingImages(List<PetImage> images, int petBookingId) {
    return images
        .map(
          (image) => BookingImage(
            id: image.id,
            booking_id: petBookingId,
            image: image.image,
          ),
        )
        .toList();
  }

  /// Mark the active pet locally so the UI advances without a refetch.
  void _setActivePetStatus(String status, {bool completed = false}) {
    activePetStatus.value = status;

    final index = activePetIndex.value;
    if (index >= 0 && index < pets.length) {
      pets[index] = pets[index].copyWith(
        status: status,
        is_completed: completed || pets[index].is_completed,
      );
      pets.refresh();
    }

    _refreshActionLabel();
  }

  /// Move to the next unfinished pet. Returns false when the order is done.
  bool _advanceToNextPet() {
    // A pet already mid-work comes before the next untouched one.
    var next = pets.indexWhere(
      (pet) => !pet.is_completed && _isInProgress(pet.status),
    );
    if (next == -1) {
      next = pets.indexWhere((pet) => !pet.is_completed);
    }

    if (next == -1) {
      activePetIndex.value = -1;
      activePetStatus.value = "completed";
      _refreshActionLabel(); // every pet done → Finish Work
      return false;
    }

    activePetIndex.value = next;
    final pet = pets[next];

    // Every screen resource (images, detail) follows the current pet.
    bookingId.value = pet.booking_id.toString();
    activePetStatus.value = pet.status;
    selectedImages.clear();
    uploadingStatus.clear();
    imageIds.clear();
    beforeImages.clear();
    afterImages.clear();
    imagesUploaded.value = false;
    selectValue.value = 0;
    _refreshActionLabel(); // next pet → Start Work

    return true;
  }


  // Future<void> getCurrentLocation1(BuildContext context) async {
  //   bool serviceEnabled;
  //   LocationPermission permission;
  //
  //   try {
  //     serviceEnabled = await Geolocator.isLocationServiceEnabled();
  //     if (!serviceEnabled) {
  //       Get.snackbar(
  //         'Error'.tr(),
  //         'location_services_disabled'.tr(),
  //         snackPosition: SnackPosition.BOTTOM,
  //       );
  //       return;
  //     }
  //
  //     permission = await Geolocator.checkPermission();
  //     if (permission == LocationPermission.denied) {
  //       permission = await Geolocator.requestPermission();
  //       if (permission == LocationPermission.denied) {
  //         Get.snackbar(
  //           'Error'.tr(),
  //           'location_permission_denied'.tr(),
  //           snackPosition: SnackPosition.BOTTOM,
  //         );
  //         return;
  //       }
  //     }
  //
  //     if (permission == LocationPermission.deniedForever) {
  //       Get.snackbar(
  //         'Error'.tr(),
  //         'location_permission_permanently_denied'.tr(),
  //         snackPosition: SnackPosition.BOTTOM,
  //       );
  //       return;
  //     }
  //
  //     final position = await Geolocator.getCurrentPosition(
  //       desiredAccuracy: LocationAccuracy.high,
  //     );
  //
  //     currentPosition = position;
  //     print("Current location: ${position.latitude}, ${position.longitude}");
  //   } catch (e) {
  //     print("Error getting location: $e");
  //     Get.snackbar(
  //       'Error'.tr(),
  //       'failed_to_get_location'.tr(),
  //       snackPosition: SnackPosition.BOTTOM,
  //     );
  //   }
  // }

  // 1. MAIN ISSUE: Replace getCurrentLocation method in DetailsController
  Future<void> getCurrentLocation(BuildContext context) async {
    try {
      print("🔍 Starting location request...");

      // Step 1: Check if location services are enabled
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        print("❌ Location services disabled");
        Get.snackbar(
          'Location Required',
          'Please enable location services to start or end a job.',
          duration: Duration(seconds: 5),
          mainButton: TextButton(
            onPressed: () => Geolocator.openLocationSettings(),
            child: Text('Enable', style: TextStyle(color: Colors.white)),
          ),
          backgroundColor: Colors.black87,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
        );
        return;
      }

      // Step 2: Handle permissions
      LocationPermission permission = await Geolocator.checkPermission();
      print("📍 Current permission: $permission");

      if (permission == LocationPermission.denied) {
        print("🔄 Requesting permission...");
        permission = await Geolocator.requestPermission();
        print("📍 Permission after request: $permission");
      }

      if (permission == LocationPermission.denied) {
        Get.snackbar(
          'Permission Denied',
          'Location permission is required for this app to work properly.',
          duration: Duration(seconds: 4),
        );
        return;
      }

      if (permission == LocationPermission.deniedForever) {
        Get.snackbar(
          'Location Required',
          'To start or end a job, please enable location in your device settings.',
          duration: Duration(seconds: 5),
          mainButton: TextButton(
            onPressed: () => Geolocator.openAppSettings(),
            child: Text('Settings', style: TextStyle(color: Colors.white)),
          ),
          backgroundColor: Colors.black87,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
        );
        return;
      }

      // Step 3: Get location with multiple fallbacks
      print("🎯 Getting location...");
      Position? position;

      try {
        // Try high accuracy first
        position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 10),
        );
        print("✅ High accuracy location obtained");
      } catch (e) {
        print("⚠️ High accuracy failed: $e");

        try {
          // Fallback to medium accuracy
          position = await Geolocator.getCurrentPosition(
            desiredAccuracy: LocationAccuracy.medium,
            timeLimit: Duration(seconds: 8),
          );
          print("✅ Medium accuracy location obtained");
        } catch (e2) {
          print("⚠️ Medium accuracy failed: $e2");

          try {
            // Final fallback to low accuracy
            position = await Geolocator.getCurrentPosition(
              desiredAccuracy: LocationAccuracy.low,
              timeLimit: Duration(seconds: 5),
            );
            print("✅ Low accuracy location obtained");
          } catch (e3) {
            print("❌ All location attempts failed: $e3");

            // Try last known position as absolute fallback
            try {
              position = await Geolocator.getLastKnownPosition();
              if (position != null) {
                print("✅ Using last known position");
              }
            } catch (e4) {
              print("❌ Last known position also failed: $e4");
            }
          }
        }
      }

      if (position != null) {
        currentPosition = position;
        print("🎉 Location success: ${position.latitude}, ${position.longitude}");

        // Optional: Show success message (remove if too frequent)
        // Get.snackbar(
        //   'Success',
        //   'Location obtained successfully',
        //   duration: Duration(seconds: 2),
        //   backgroundColor: Colors.green,
        //   colorText: Colors.white,
        // );
      } else {
        print("❌ No location could be obtained");
        Get.snackbar(
          'Location Error',
          'Unable to get your location. Please ensure GPS is enabled and try again.',
          duration: Duration(seconds: 4),
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }

    } catch (e) {
      print("💥 Unexpected error in getCurrentLocation: $e");
      Get.snackbar(
        'Error',
        'Location error: $e',
        duration: Duration(seconds: 4),
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }





  Future<void> fetchRequestDetail(
    BuildContext context,
    String bookingId, {
    /// Runs once the detail has landed and the pet queue has been synced.
    void Function(RequestDetailData? detail)? onLoaded,
  }) async {
    // isLoading.value = true; // Start loading

    try {
      processData(
        _homeRepository.getRequestDetail(bookingId: bookingId.toString()),
        onSuccess: (data) {
          requestDetail.value = data.data;
          final detail = data.data;
          if (detail != null) {
            // Create mutable copies to avoid unmodifiable list issues
            beforeImages.value = (detail.before_image ?? []).toList();
            afterImages.value = (detail.after_image ?? []).toList();
            print("status = ${detail.status}");

            // request-detail answers with the whole order, so the pet queue is
            // rebuilt from the server on every fetch.
            final serverPets = detail.pets.isNotEmpty
                ? detail.pets
                : detail.order_pets;

            if (serverPets.isNotEmpty) {
              syncPets(serverPets);
            } else {
              _updateButtonLabel(detail.status);
            }
          }
          print("Request Detail: ${data.data}");
          onLoaded?.call(detail);
          // isLoading.value = false;
        },

        onFailure: (exception) {
          showErrorMessage(
            context: context,
            title: "Error",
            content: exception.message ?? "Something went wrong",
          );
        },
      );
    } catch (e) {
      showErrorMessage(
        context: context,
        title: "Error",
        content: "Unexpected error occurred: $e",
      );
    }
  }



  /// Single source of truth for the action button caption.
  void _refreshActionLabel() => buttonLabel.value = actionLabel;

  void _updateButtonLabel(String status) {
    // With a pet queue the caption is decided by the stage machine.
    if (pets.isNotEmpty) {
      _refreshActionLabel();
      return;
    }

    final statusLower = _normalize(status);
    print("statis lower" + statusLower.toString());

    // Map the status text to appropriate button labels
    if (statusLower == "assigned" || statusLower == "pending") {
      buttonLabel.value = "start_working".tr();
    } else if (_isInProgress(statusLower)) {
      buttonLabel.value = "finish_working".tr();
    } else if (statusLower == "completed") {
      buttonLabel.value = "completed".tr();
    } else {
      // Fallback for any unknown status
      buttonLabel.value = "view_details".tr();
    }

    print("🔄 Status: $status, Button: ${buttonLabel.value}");
  }

  Future<void> pickImages(BuildContext context) async {
    if (isPicking.value) return;
    isPicking.value = true;

    await showModalBottomSheet(
      context: context,
      builder: (BuildContext bc) {
        return SafeArea(
          child: Wrap(
            children: <Widget>[
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: Text('Photo Library'.tr()),
                onTap: () {
                  Navigator.of(context).pop();
                  _pickImage(ImageSource.gallery, context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: Text('Camera'.tr()),
                onTap: () {
                  Navigator.of(context).pop();
                  _pickImage(ImageSource.camera, context);
                },
              ),
            ],
          ),
        );
      },
    );

    isPicking.value = false;
  }

  Future<void> _pickImage(ImageSource source, BuildContext context) async {
    try {
      /*PermissionStatus status;
      if (source == ImageSource.camera) {
        status = await Permission.camera.request(); // Request CAMERA permission
      } else {
        // For gallery, request photos permission (or storage for older Android)
        if (Platform.isAndroid) {
          status = await Permission.photos.request();
        } else {
          status = await Permission.storage.request();
        }
      }*/

      // if (status.isGranted) {
      // If picking from camera, use pickImage to take a single photo
      // If picking from gallery, use pickMultiImage to allow multiple selections
      final List<XFile>? images;
      if (source == ImageSource.camera) {
        final XFile? image = await _picker.pickImage(
          source: source,
          maxWidth: 1024,
          maxHeight: 1024,
          imageQuality: 85,
        );
        images = image != null ? [image] : null;
      } else {
        images = await _picker.pickMultiImage(
          maxWidth: 1024,
          maxHeight: 1024,
          imageQuality: 85,
        );
      }

      if (images != null && images.isNotEmpty) {
        int startIndex = selectedImages.length;
        selectedImages.addAll(images);
        for (int i = startIndex; i < selectedImages.length; i++) {
          uploadingStatus[i] = 'pending';
        }
        uploadingStatus.refresh();
        await uploadImages(context);
      }
    }
    /*} else {
        if (source == ImageSource.camera) {
          status = await Permission.camera.request(); // Request CAMERA permission
        } else{
         handlePermissionDenied(status);
        }
      }
    }*/
    catch (e) {
      print("Image picker error: $e");
      Get.snackbar(
        'Error',
        'Failed to select images. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  void handlePermissionDenied(PermissionStatus status) {
    String message = 'Please grant ';
    if (status == PermissionStatus.denied ||
        status == PermissionStatus.restricted) {
      message += 'required permissions to select images.';
    } else if (status == PermissionStatus.permanentlyDenied) {
      message += 'permissions from app settings to select images.';
    }

    Get.snackbar(
      'Permission Denied',
      message,
      snackPosition: SnackPosition.BOTTOM,
      mainButton: status == PermissionStatus.permanentlyDenied
          ? TextButton(
              onPressed: () {
                openAppSettings();
              },
              child: Text('Settings'.tr()),
            )
          : null,
    );
  }

  Future<void> uploadImages(BuildContext context) async {
    if (selectedImages.isEmpty) {
      showErrorMessage(
        context: context,
        title: "error".tr(),
        content: "please_select_images_first".tr(),
      );
      return;
    }

    // final prefs = await SharedPreferences.getInstance();
    // final bookingId = prefs.getString('booking_id') ?? '';

    if (bookingId.isEmpty) {
      showErrorMessage(
        context: context,
        title: "error".tr(),
        content: "booking_id_not_found".tr(),
      );
      return;
    }

    // Determine type based on current status
    final status = requestDetail.value?.status?.toLowerCase();
    print("status for upload image" + status.toString());

    print(status);
    String type;
    if (selectValue.value == 0) {
      type = "0"; // Before images
    } else if (selectValue.value == 1) {
      type = "1"; // After images
    } else {
      type = "1";
    }

    print('📋 Uploading images for status: $status, type: $type');

    int i = 0;
    while (i < selectedImages.length) {
      if (uploadingStatus[i] == 'success') {
        i++;
        continue;
      }

      uploadingStatus[i] = 'uploading';
      uploadingStatus.refresh();

      try {
        final imageList = [selectedImages[i]];

        // print("type" + type.toString());
        await for (final event in _homeRepository.uploadImages(
          type: type, // Pass the enum directly
          bookingId: bookingId.toString(),
          images: imageList,
        )) {
          if (event is Success<UploadImageResponse>) {
            if (event.data.status) {
              uploadingStatus[i] = 'success';

              // Add to the appropriate list based on type
              if (event.data.data.isNotEmpty) {
                try {
                  final newImage = BookingImage.fromJson(event.data.data[0]);

                  print("newimage" + newImage.toString());

                  if (type == "0") {
                    // Add to before images
                    beforeImages.add(newImage);
                    beforeImages.refresh();

                    print("before images" + beforeImages.string);
                  } else if (type == "1") {
                    // Add to after images
                    afterImages.add(newImage);
                    afterImages.refresh();

                    print("after images" + afterImages.string);
                  }
                  print("before images" + beforeImages.string);

                  imageIds[i] = newImage.id;
                  print('image_success'.tr());
                } catch (e) {
                  print('❌ Error parsing uploaded image: $e');
                }
              }

              showSuccessMessage(
                context: context,
                title: "sucess".tr(),
                content: "image_success".tr(),
              );

              selectedImages.removeAt(i);
              uploadingStatus.remove(i);
              _reindexCollections(i);
            } else {
              uploadingStatus[i] = 'error';
              showErrorMessage(
                context: context,
                title: "Error".tr(),
                content: event.data.message.isNotEmpty
                    ? event.data.message
                    : "image_failed".tr(),
              );
              i++;
            }
          } else if (event is Failure) {
            uploadingStatus[i] = 'error';
            showErrorMessage(
              context: context,
              title: "Error".tr(),
              content: "image_failed".tr(),
            );
            i++;
          }
        }
      } catch (e) {
        uploadingStatus[i] = 'error';
        showErrorMessage(
          context: context,
          title: "Error".tr(),
          content: "unexpected_error".tr(),
        );
        i++;
      }

      uploadingStatus.refresh();
    }

    bool allSuccess = uploadingStatus.values.every((s) => s == 'success');
    bool anyError = uploadingStatus.values.any((s) => s == 'error');

    if (allSuccess) {
      await fetchRequestDetail(
        context,
        bookingId.value.toString(),
      ); // Sync after all uploads
      showSuccessMessage(
        context: context,
        title: "image_success".tr(),
        content: "all_images_uploaded_successfully".tr(),
      );
      imagesUploaded.value = true;

      // If uploading after images (type 2) and all successful, navigate back
      if (type == "2") {
        selectedImages.clear();
        uploadingStatus.clear();
        Get.back();
      }
    } else if (anyError) {
      showErrorMessage(
        context: context,
        title: "Error".tr(),
        content: "some_images_failed_to_upload".tr(),
      );
    }
  }

  Future<void> removeImage(int imageId, BuildContext context) async {
    // isLoading.value = true; // Start loading

    RxList<BookingImage>? targetList;
    BookingImage? removedImage;
    int indexInList = -1;

    // Check before images
    indexInList = beforeImages.indexWhere((img) => img.id == imageId);
    if (indexInList != -1) {
      targetList = beforeImages;
      removedImage = beforeImages[indexInList];
    } else {
      // Check after images
      indexInList = afterImages.indexWhere((img) => img.id == imageId);
      if (indexInList != -1) {
        targetList = afterImages;
        removedImage = afterImages[indexInList];
      }
    }

    if (targetList != null && removedImage != null) {
      // Optimistically remove from local state
      targetList.removeAt(indexInList);
      targetList.refresh();

      try {
        await for (final event in _homeRepository.removeImage(
          imageId: imageId,
        )) {
          if (event is Success) {
            showSuccessMessage(
              context: context,
              title: "sucess".tr(),
              content: "image_removed_successfully".tr(),
            );
            // Fetch updated details to ensure sync with server
            // await fetchRequestDetail(context, bookingId.value.toString());
          } else {
            // Revert local state on failure
            targetList.insert(indexInList, removedImage);
            targetList.refresh();
          }
        }
      } catch (e) {
        // Revert local state on error
        targetList.insert(indexInList, removedImage);
        targetList.refresh();
      } finally {
        isLoading.value = false; // ✅ Always stop loading
      }
    } else {
      showErrorMessage(
        context: context,
        title: "Error".tr(),
        content: "image_not_found_on_server".tr(),
      );
      // isLoading.value = false; // ✅ Stop loading if image not found
    }
  }

  void removeLocalImage(int index, BuildContext context) {
    if (index >= 0 && index < selectedImages.length) {
      selectedImages.removeAt(index);
      uploadingStatus.remove(index);
      imageIds.remove(index);
      _reindexCollections(index);
      showSuccessMessage(
        context: context,
        title: "Success".tr(),
        content: "image_removed_successfully".tr(),
      );
      selectedImages.refresh();
      uploadingStatus.refresh();
    }
  }

  void _reindexCollections(int removedIndex) {
    final newStatusMap = <int, String>{};
    uploadingStatus.forEach((key, value) {
      if (key > removedIndex) {
        newStatusMap[key - 1] = value;
      } else if (key < removedIndex) {
        newStatusMap[key] = value;
      }
    });
    uploadingStatus.value = newStatusMap;

    final newImageIds = <int, int>{};
    imageIds.forEach((key, value) {
      if (key > removedIndex) {
        newImageIds[key - 1] = value;
      } else if (key < removedIndex) {
        newImageIds[key] = value;
      }
    });
    imageIds.value = newImageIds;

    uploadingStatus.refresh();
    imageIds.refresh();
  }



  // ─────────────────────── per-pet image upload ───────────────────────
  // Images belong to a pet booking, never to the order: every upload is sent
  // with that pet's booking_id and lands back on that pet's card.

  /// Booking ids of pets whose upload is in flight.
  RxSet<int> uploadingPets = <int>{}.obs;

  bool isUploadingFor(int petBookingId) =>
      uploadingPets.contains(petBookingId);

  /// Pick and upload one or more images for a single pet.
  /// [type] is "0" for before images, "1" for after images.
  Future<void> uploadPetImage(
    BuildContext context,
    PetData pet, {
    required String type,
    required ImageSource source,
  }) async {
    if (isUploadingFor(pet.booking_id)) return;

    List<XFile> picked = [];
    try {
      if (source == ImageSource.camera) {
        final image = await _picker.pickImage(
          source: ImageSource.camera,
          maxWidth: 1024,
          maxHeight: 1024,
          imageQuality: 85,
        );
        if (image != null) picked = [image];
      } else {
        picked = await _picker.pickMultiImage(
          maxWidth: 1024,
          maxHeight: 1024,
          imageQuality: 85,
        );
      }
    } catch (e) {
      print("Image picker error: $e");
      showErrorMessage(
        context: context,
        title: "Error".tr(),
        content: "image_failed".tr(),
      );
      return;
    }

    if (picked.isEmpty) return;

    uploadingPets.add(pet.booking_id);
    uploadingPets.refresh();

    var uploadedAny = false;

    try {
      for (final image in picked) {
        await for (final event in _homeRepository.uploadImages(
          type: type,
          bookingId: pet.booking_id.toString(), // 👈 this pet, not the order
          images: [image],
        )) {
          if (event is Success<UploadImageResponse>) {
            if (event.data.status) {
              uploadedAny = true;
            } else {
              showErrorMessage(
                context: context,
                title: "Error".tr(),
                content: event.data.message.isNotEmpty
                    ? event.data.message
                    : "image_failed".tr(),
              );
            }
          } else if (event is Failure) {
            showErrorMessage(
              context: context,
              title: "Error".tr(),
              content: "image_failed".tr(),
            );
          }
        }
      }
    } catch (e) {
      showErrorMessage(
        context: context,
        title: "Error".tr(),
        content: "unexpected_error".tr(),
      );
    } finally {
      uploadingPets.remove(pet.booking_id);
      uploadingPets.refresh();
    }

    if (!uploadedAny) return;

    // The card is never patched locally — request-detail is the only source
    // of truth for what a pet's images are.
    await fetchRequestDetail(
      context,
      workBookingId,
      onLoaded: (_) => showSuccessMessage(
        context: context,
        title: "sucess".tr(),
        content: "image_success".tr(),
      ),
    );
  }

  /// Delete one image from a specific pet (used to replace a picture).
  Future<void> removePetImage(
    BuildContext context, {
    required int petBookingId,
    required int imageId,
    required String type,
  }) async {
    if (isUploadingFor(petBookingId)) return;

    uploadingPets.add(petBookingId);
    uploadingPets.refresh();

    var removed = false;

    try {
      await for (final event in _homeRepository.removeImage(imageId: imageId)) {
        if (event is Success) {
          removed = true;
        } else if (event is Failure) {
          showErrorMessage(
            context: context,
            title: "Error".tr(),
            content: "failed_to_remove_image".tr(),
          );
        }
      }
    } catch (e) {
      showErrorMessage(
        context: context,
        title: "Error".tr(),
        content: "failed_to_remove_image".tr(),
      );
    } finally {
      uploadingPets.remove(petBookingId);
      uploadingPets.refresh();
    }

    if (!removed) return;

    // Re-read instead of pruning the list by hand.
    await fetchRequestDetail(
      context,
      workBookingId,
      onLoaded: (_) => showSuccessMessage(
        context: context,
        title: "sucess".tr(),
        content: "image_removed_successfully".tr(),
      ),
    );
  }

  Future<void> startWork(BuildContext context) async {
    if (currentPosition == null) {
      await getCurrentLocation(context);
      if (currentPosition == null) {
        showErrorMessage(
          context: context,
          title: "Error".tr(),
          content: "unable_to_get_location".tr(),
        );
        return;
      }
    }

    requestDetail.refresh();
    // _updateButtonLabel("in_progress");
    // buttonLabel.value = 'finish_working'.tr();

    isLoading.value = true;

    try {
      final prefs = await SharedPreferences.getInstance();
      // final bookingId = prefs.getString('booking_id') ?? '';
      final userId = prefs.getString('user_id') ?? '';

      if (bookingId.isEmpty || userId.isEmpty) {
        showErrorMessage(
          context: context,
          title: "Error".tr(),
          content: "missing_required_data".tr(),
        );
        return;
      }

      print("current lat" + currentPosition!.latitude.toString());
      print("current lon" + currentPosition!.longitude.toString());

      print("hostId" + requestDetail.value!.host_id.toString());
      print("start_work for pet booking id: $workBookingId");

      processData(
        _homeRepository.startWork(
          hostId: requestDetail.value!.host_id.toString(),
          bookingId: workBookingId, // 👈 the CURRENT pet, not the order
          latitude: currentPosition!.latitude,
          longitude: currentPosition!.longitude,
        ),
        onSuccess: (response) async {
          if (response.status_code == 200 && response.status == true) {
            workProgress.value = response.data;

            // This pet is now in progress → the button becomes "Complete <pet>".
            _setActivePetStatus("work started");
            _refreshActionLabel();

            await fetchRequestDetail(context, workBookingId);

            status.value =
                requestDetail.value?.status ?? ""; // 👈 update reactive status

            print("status value" + status.value);
            showSuccessMessage(
              context: context,
              title: "Success".tr(),
              content: response.message.isNotEmpty
                  ? response.message
                  : "work_started_successfully".tr(),
            );
          } else {
            final error = response.error?.isNotEmpty == true
                ? response.error!
                : response.message;

            // Server already has this pet in progress — sync the UI to it
            // instead of leaving the user stuck on START WORKING.
            if (error.toLowerCase().contains("already started")) {
              _setActivePetStatus("work started");
              _refreshActionLabel();
            }

            showErrorMessage(
              context: context,
              title: "Error".tr(),
              content: error.isNotEmpty ? error : "failed_to_start_work".tr(),
            );
          }
        },
        onFailure: (exception) {
          showErrorMessage(
            context: context,
            title: "Error".tr(),
            content: exception.message ?? "failed_to_start_work".tr(),
          );
        },
      );
    } catch (e) {
      showErrorMessage(
        context: context,
        title: "Error".tr(),
        content: e.toString(),
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Complete the pet that is currently being worked on, then queue the next
  /// one. The order itself is NOT finished here — that needs Finish Work.
  Future<void> completeCurrentPet(BuildContext context) async {
    final finishedPetName = activePet?.pet_name ?? "";

    await _postEndWork(
      context,
      targetBookingId: workBookingId,
      onDone: (response) async {
        workProgress.value = response.data;

        // This pet is done — mark it, then move on to the next one.
        _setActivePetStatus("completed", completed: true);
        requestDetail.refresh();

        final hasNextPet = _advanceToNextPet();

        if (hasNextPet) {
          final nextPet = activePet!;
          await fetchRequestDetail(context, workBookingId);

          showSuccessMessage(
            context: context,
            title: "Success".tr(),
            content: "pet_completed_next".tr(
              namedArgs: {
                "completed": finishedPetName,
                "done": completedPetCount.toString(),
                "total": pets.length.toString(),
                "next": nextPet.pet_name,
              },
            ),
          );
        } else {
          // Last pet done — ask the server for the order's real state before
          // deciding between Finish Work and going straight home.
          await refreshOrderStatus(context);
        }
      },
    );
  }

  /// Leave the detail screen for Home.
  ///
  /// The loader dialog is a route on the navigator: if it is still on the
  /// stack when Get.off runs, the swap targets the DIALOG instead of this
  /// page and the spinner is left sitting on top of Home forever. So the
  /// loaders are cleared first, and the route swap waits a frame.
  ///
  /// HomeScreen.initState → selectTab → fetchRequests already reloads the
  /// lists, so no extra fetch here — a second one would open another loader
  /// against a controller whose screen is being replaced.
  Future<void> goToHome({int tab = 0}) async {
    dismissAllLoaders();
    homeController.dismissAllLoaders();

    // Let the dialog pop settle before replacing the route.
    await Future.delayed(const Duration(milliseconds: 120));

    Get.off(() => HomeScreen(initialTab: tab));
  }

  /// Re-read request-detail once every pet is completed. If the server has
  /// already closed the order, go straight back to Home; otherwise leave the
  /// Finish Work button for the host to close it.
  Future<void> refreshOrderStatus(BuildContext context) async {
    await fetchRequestDetail(
      context,
      workBookingId,
      onLoaded: (detail) {
        final completed =
            detail?.order_completed == true ||
            _normalize(detail?.order_status ?? "") == "completed";

        print("order completed after last pet: $completed");

        if (completed) {
          orderFinished.value = true;
          buttonLabel.value = "completed".tr();

          showSuccessMessage(
            context: context,
            title: "Success".tr(),
            content: "order_completed".tr(),
          );

          goToHome(tab: 0);
        } else {
          // Order still open — the host closes it with Finish Work.
          _refreshActionLabel();
          showSuccessMessage(
            context: context,
            title: "Success".tr(),
            content: "all_pets_completed_finish".tr(),
          );
        }
      },
    );
  }

  /// Finish the whole order. Only reachable once every pet is completed.
  Future<void> finishOrder(BuildContext context) async {
    if (pets.isNotEmpty && !allPetsCompleted) {
      showErrorMessage(
        context: context,
        title: "Error".tr(),
        content: "finish_blocked_pets_pending".tr(
          namedArgs: {
            "remaining": (pets.length - completedPetCount).toString(),
          },
        ),
      );
      return;
    }

    Future<void> onDone(EndWorkResponse response) async {
      workProgress.value = response.data;
      orderFinished.value = true;
      buttonLabel.value = 'completed'.tr();

      showSuccessMessage(
        context: context,
        title: "Success".tr(),
        content: response.message.isNotEmpty
            ? response.message
            : "order_completed".tr(),
      );

      goToHome(tab: 0);
    }

    final groupId = orderGroupId;

    // Single-pet / legacy bookings have no group — close them by booking id.
    if (groupId.isEmpty) {
      await _postEndWork(
        context,
        targetBookingId: workBookingId,
        onDone: onDone,
      );
      return;
    }

    await _postFinishOrder(context, bookingGroupId: groupId, onDone: onDone);
  }

  /// end_work for the order as a whole, keyed by booking_group_id.
  Future<void> _postFinishOrder(
    BuildContext context, {
    required String bookingGroupId,
    required Future<void> Function(EndWorkResponse response) onDone,
  }) async {
    if (currentPosition == null) {
      await getCurrentLocation(context);
      if (currentPosition == null) {
        showErrorMessage(
          context: context,
          title: "Error".tr(),
          content: "unable_to_get_location".tr(),
        );
        return;
      }
    }

    isLoading.value = true;

    try {
      print("finish order for booking_group_id: $bookingGroupId");

      processData(
        _homeRepository.finishOrder(
          userId: requestDetail.value?.host_id.toString() ?? "",
          bookingGroupId: bookingGroupId,
          latitude: currentPosition!.latitude,
          longitude: currentPosition!.longitude,
        ),
        onSuccess: (response) async {
          if (response.status_code == 200 && response.status == true) {
            await onDone(response);
          } else {
            showErrorMessage(
              context: context,
              title: "Error".tr(),
              content: response.error?.isNotEmpty == true
                  ? response.error!
                  : response.message.isNotEmpty
                  ? response.message
                  : "failed_to_end_work".tr(),
            );
          }
        },
        onFailure: (exception) {
          showErrorMessage(
            context: context,
            title: "Error".tr(),
            content: exception.message ?? "failed_to_end_work".tr(),
          );
        },
      );
    } catch (e) {
      showErrorMessage(
        context: context,
        title: "Error".tr(),
        content: e.toString(),
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Shared end_work plumbing for both the per-pet complete and the order
  /// level finish.
  Future<void> _postEndWork(
    BuildContext context, {
    required String targetBookingId,
    required Future<void> Function(EndWorkResponse response) onDone,
  }) async {
    if (currentPosition == null) {
      await getCurrentLocation(context);
      if (currentPosition == null) {
        showErrorMessage(
          context: context,
          title: "Error".tr(),
          content: "unable_to_get_location".tr(),
        );
        return;
      }
    }

    isLoading.value = true;

    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString('user_id') ?? '';

      if (targetBookingId.isEmpty || userId.isEmpty) {
        showErrorMessage(
          context: context,
          title: "Error".tr(),
          content: "missing_required_data".tr(),
        );
        return;
      }

      requestDetail.refresh();

      print("hostId" + requestDetail.value!.host_id.toString());
      print("end_work for booking id: $targetBookingId");

      processData(
        _homeRepository.endWork(
          userId: requestDetail.value!.host_id.toString(),
          bookingId: targetBookingId,
          latitude: currentPosition!.latitude,
          longitude: currentPosition!.longitude,
        ),
        onSuccess: (response) async {
          print("status code" + response.status_code.toString());
          print("status" + response.status.toString());
          if (response.status_code == 200 && response.status == true) {
            await onDone(response);
          } else {
            showErrorMessage(
              context: context,
              title: "Error".tr(),
              content: response.error?.isNotEmpty == true
                  ? response.error!
                  : response.message.isNotEmpty
                  ? response.message
                  : "failed_to_end_work".tr(),
            );
          }
        },
        onFailure: (exception) {
          showErrorMessage(
            context: context,
            title: "Error".tr(),
            content: exception.message ?? "failed_to_end_work".tr(),
          );
        },
      );
    } catch (e) {
      showErrorMessage(
        context: context,
        title: "Error".tr(),
        content: e.toString(),
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Kept for callers that still expect a single end-work entry point.
  Future<void> endWork(BuildContext context) => workStage == WorkStage.finishOrder
      ? finishOrder(context)
      : completeCurrentPet(context);

  Future<void> handleWorkAction(BuildContext context) async {
    print("work booking id (current pet): $workBookingId");
    print("work stage: $workStage");

    switch (workStage) {
      case WorkStage.startPet:
        await startWork(context);
        break;
      case WorkStage.completePet:
        await completeCurrentPet(context);
        break;
      case WorkStage.finishOrder:
        await finishOrder(context);
        break;
      case WorkStage.done:
        goToHome(tab: 2);
        break;
    }
  }


  void clearAllImages() {
    selectedImages.clear();
  }
}
