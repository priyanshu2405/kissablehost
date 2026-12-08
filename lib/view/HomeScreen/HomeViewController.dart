import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kissable/common/alerts.dart';
import 'package:kissable/data/Services/homepageRepository/homeServices.dart';
import 'package:kissable/res/components/CommonTextField.dart';
import 'package:kissable/res/components/common_dropdown_field.dart';
import 'package:kissable/resources/AppColors.dart';
import '../../../core/src/base/getxController.dart';
import '../../helpers/status_labels.dart';
import '../../model/assign_model/assign_user_model.dart';
import '../../model/request_model/request_model.dart';

enum RequestType { newRequests, completedRequests, onGoing }

extension RequestTypeExtension on RequestType {
  String get apiValue {
    switch (this) {
      case RequestType.newRequests:
        return "1";
      case RequestType.completedRequests:
        return "2";
      case RequestType.onGoing:
        return "3"; // ✅ Added
    }
  }
}

class HomeController extends BaseController
    with GetSingleTickerProviderStateMixin {
  late TabController tabController;
  var selectedIndex = 0.obs;

  final HomeRepository _homeRepository = HomeRepository();
  var newRequests = <RequestData>[].obs;
  var completedRequests = <RequestData>[].obs;
  var onGoingRequests = <RequestData>[].obs;
  var technicianList = <RequestData>[].obs;
  var selectedRequestId = RxnInt();

  // @override
  // void onInit() {
  //   super.onInit();
  //   tabController = TabController(length: 3, vsync: this);
  //
  //   // Listen for tab index changes
  //   tabController.addListener(() {
  //     selectedIndex.value = tabController.index;
  //   });
  //
  //   // Fetch requests when controller initializes
  //   // fetchRequests();
  // }
  @override
  void onInit() {
    super.onInit();

    // ✅ FIXED → length 3
    tabController = TabController(length: 3, vsync: this);
  }

  // void selectTab(int index) {
  //   selectedIndex.value = index;
  //
  //   fetchRequests(
  //     type: index == 0
  //         ? RequestType.newRequests
  //         : RequestType.completedRequests,
  //   );
  // }

  void selectTab(int index) {
    selectedIndex.value = index;

    RequestType type;

    if (index == 0) {
      type = RequestType.newRequests;
    } else if (index == 1) {
      type = RequestType.onGoing;
    } else {
      type = RequestType.completedRequests;
    }

    fetchRequests(type: type);
  }

  // void acceptRequest1(int requestId) {
  //   processData(
  //     _homeRepository.assignUser(id: requestId),
  //     onSuccess: (data) {
  //       if (data.success) {
  //         Get.snackbar("Success", data.message);
  //
  //         // Refresh New + OnGoing
  //         fetchRequests(type: RequestType.newRequests);
  //         fetchRequests(type: RequestType.onGoing);
  //
  //         // Auto switch to OnGoing
  //         selectedIndex.value = 1;
  //       }
  //     },
  //     onFailure: (error) {
  //       Get.snackbar("Error", error.message ?? "");
  //     },
  //   );
  // }
  // void acceptRequest(int requestId)  {
  //   processData(
  //     _homeRepository.assignUser(id: requestId),
  //     onSuccess: (data) async {
  //       if (data.success) {
  //         Get.snackbar("Success", data.message);
  //
  //         // ✅ Wait for APIs (NO loader issue now)
  //         await fetchRequests(type: RequestType.newRequests);
  //         await fetchRequests(type: RequestType.onGoing);
  //
  //         // ✅ Switch tab properly
  //         selectedIndex.value = 1;
  //         tabController.animateTo(1);
  //       }
  //     },
  //     onFailure: (error) {
  //       Get.snackbar("Error", error.message ?? "");
  //     },
  //   );
  // }

  /// Result of the last accept — the API answers with the whole order
  /// (order booking id, assigned count and every pet it touched).
  final lastAssignResult = Rxn<AssignUserData>();

  /// Guards against a second Accept while one is still in flight.
  final isAccepting = false.obs;

  /// Accept a whole order. Only one id is sent: the backend resolves it to the
  /// order and assigns every pet belonging to it.
  void acceptOrder(RequestData order) {
    if (isAccepting.value) return; // no duplicate calls on double tap
    isAccepting.value = true;

    processData(
      _homeRepository.assignUser(id: order.id),
      onSuccess: (data) {
        if (!data.success) {
          isAccepting.value = false;
          Get.snackbar("Error", data.message);
          return;
        }

        lastAssignResult.value = data.data;

        final assigned = data.data;
        if (assigned != null) {
          debugPrint(
            "assigned order ${assigned.booking_id} — "
            "${assigned.assigned_count}/${assigned.pet_count} pets "
            "(${assigned.pet_names})",
          );
        }

        // "Assistant assigned to 3 pets successfully!"
        Get.snackbar("Success", data.message);

        // Refresh ONCE, and only after this stream event has been delivered.
        // Calling processData from inside its own callback cancels the live
        // subscription and races the loader dialog's pop — that is what left
        // the spinner running forever.
        _refreshAfterAccept();
      },
      onFailure: (error) {
        isAccepting.value = false;
        Get.snackbar("Error", error.message ?? "");
      },
    );
  }

  /// Land on the On Going tab and reload just that list. New Requests reloads
  /// on its own when the tab is selected, so a second call here would only be
  /// a duplicate request with a second loader.
  Future<void> _refreshAfterAccept() async {
    // Let the accept loader finish popping before the next one opens.
    await Future.delayed(const Duration(milliseconds: 150));

    selectedIndex.value = 1;
    tabController.animateTo(1);

    try {
      await fetchRequests(type: RequestType.onGoing);
    } finally {
      isAccepting.value = false;
    }
  }

  /// "1 / 3" completed-pets label for an order.
  String completedPetsLabel(RequestData order) {
    final total = order.pet_count > 0 ? order.pet_count : order.pets.length;
    return "${order.pets_completed} / $total";
  }

  /// Comma separated pet names, falling back to the pets array.
  String petNamesLabel(RequestData order) {
    if (order.pet_names.trim().isNotEmpty) return order.pet_names;
    if (order.pets.isNotEmpty) {
      return order.pets.map((pet) => pet.pet_name).join(", ");
    }
    return order.pet_name;
  }

  /// Translated order status.
  String orderStatusLabel(RequestData order) {
    if (order.order_status.trim().isEmpty && !order.order_completed) return "";
    return statusLabel(
      order.order_status,
      isCompleted: order.order_completed,
    );
  }

  /// Fetch requests and update the observable list
  void fetchRequests1({RequestType type = RequestType.newRequests}) {
    print("api value = " + type.apiValue);
    processData(
      _homeRepository.getRequests(type: type.apiValue), // 1 = New Requests
      // onSuccess: (data) async {
      //   // Clear old data and add new
      //   if (type == RequestType.newRequests) {
      //     newRequests.assignAll(data.data);
      //   } else {
      //     completedRequests.assignAll(data.data);
      //   }
      //
      //   if (data.data.isNotEmpty) {
      //     selectedRequestId.value = data.data.first.id;
      //     print("Selected Request ID: ${selectedRequestId.value}");
      //   }
      //
      //   // AppPref.instance.bookingId = "${data.data.first.id}";
      //
      //
      //   // print("booking_id" + booking_id);
      //   // for (var request in data.data) {
      //   //   print("Request ID: ${request.id}, Order No: ${request.order_no}");
      //   // }
      //   // Optional: show success message
      //   // showSuccessMessage(context: context, title: "Success", content: data.message);
      // },
      onSuccess: (data) async {
        if (type == RequestType.newRequests) {
          newRequests.assignAll(data.data);
        } else if (type == RequestType.onGoing) {
          onGoingRequests.assignAll(data.data);
        } else {
          completedRequests.assignAll(data.data);
        }

        if (data.data.isNotEmpty) {
          selectedRequestId.value = data.data.first.id;
        }
      },

      onFailure: (exception) {
        // Optional: show error message
        print("Error fetching requests: ${exception.message}");
      },
    );
  }

  Future<void> fetchRequests({RequestType type = RequestType.newRequests}) async {
    final completer = Completer<void>();

    // processData cancels any in-flight subscription, which kills its pending
    // events — so guard every completion path and never complete twice.
    void finish() {
      if (!completer.isCompleted) completer.complete();
    }

    processData(
      _homeRepository.getRequests(type: type.apiValue),
      onSuccess: (data) {
        if (type == RequestType.newRequests) {
          newRequests.assignAll(data.data);
        } else if (type == RequestType.onGoing) {
          onGoingRequests.assignAll(data.data);
        } else {
          completedRequests.assignAll(data.data);
        }

        if (data.data.isNotEmpty) {
          selectedRequestId.value = data.data.first.id;
        }

        finish(); // ✅ complete future
      },
      onFailure: (exception) {
        print("Error fetching requests: ${exception.message}");
        finish(); // ✅ avoid hanging
      },
    );

    // Backstop: if this request was cancelled by a newer one, neither callback
    // fires. Release the awaiter rather than hanging the caller forever.
    return completer.future.timeout(
      const Duration(seconds: 30),
      onTimeout: () {
        dismissAllLoaders();
        finish();
      },
    );
  }

  Future<void> fetchTechnician({int? bookingId}) async {
    processData(
      _homeRepository.getTechnician(bookingId: bookingId ?? 0),

      onSuccess: (data) async {
        technicianList.value = data.data;
        showTechnicianDialog(
          Get.context!,
          technicians: technicianList,
          bookingId: bookingId ?? 0,
        );
      },

      onFailure: (exception) {
        print("Error fetching requests: ${exception.message}");
      },
    );
  }

  Future<void> showTechnicianDialog(
    BuildContext context, {
    required List<RequestData> technicians,
    required int bookingId,
  }) {
    final noteController = TextEditingController();
    RequestData? selectedTech;
    final formKey = GlobalKey<FormState>();

    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              title: Text(tr("assign_technician")),
              content: Form(
                key: formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    /// NOTE FIELD
                    CommonTextField(
                      controller: noteController,
                      maxLines: 3,
                      hintText: tr("note"),
                      // decoration: const InputDecoration(
                      //   labelText: "Note",
                      //  // border: OutlineInputBorder(),
                      // ),
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) {
                          return tr("please_enter_note");
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 16),

                    /// DROPDOWN
                    CommonDropdownField<RequestData>(
                      //labelText: "Select Technician",
                      hintText: tr('select_technician'),
                      isRequired: true,
                      value: selectedTech,
                      items: technicians.map((tech) {
                        return DropdownMenuItem(
                          value: tech,
                          child: Text(tech.name),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() => selectedTech = value);
                      },
                      validator: (v) =>
                          v == null ? tr("please_select_technician") : null,
                    ),
                  ],
                ),
              ),

              /// ACTION BUTTONS
              actions: [
                OutlinedButton(
                  onPressed: () {
                    Get.back();
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.pink,
                    side: BorderSide(color: Colors.pink),
                    minimumSize: Size(120, 36),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  child: Text(tr("cancel")),
                ),

                ElevatedButton(
                  onPressed: () async {
                    if (formKey.currentState!.validate()) {
                      assignTechnician(
                        bookingId: bookingId,
                        technicianId: selectedTech?.id,
                        note: noteController.text,
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.pink,
                    // minimumSize: Size(120, 36),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  child: Text(
                    tr("submit"),
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Future<void> assignTechnician({
    int? bookingId,
    int? technicianId,
    String? note,
  }) async {
    processData(
      _homeRepository.assignTechnician(
        bookingId: bookingId ?? 0,
        technicianId: technicianId ?? 0,
        note: note ?? "",
      ),

      onSuccess: (data) {
        Get.back(); // close the assign dialog
        debugPrint("message : ${data.message}");
        showSuccessMessage(
          context: Get.context!,
          content: data.message,
          title: "Success",
        );

        // Same rule as accept: refresh outside this stream callback so the
        // loader dialog isn't re-opened while it is still popping.
        Future.delayed(const Duration(milliseconds: 150), () {
          selectTab(selectedIndex.value);
        });
      },

      onFailure: (exception) {
        print("Error fetching requests: ${exception.message}");
      },
    );
  }

  // void fetchRequests({String type = "1"}) {
  //   processData(
  //     _homeRepository.getRequests(type: type),
  //     onSuccess: (NewRequestResponse data) {
  //       requests.value = data.data;
  //       print("Requests fetched: ${data.data}");
  //     },
  //     onFailure: (exception) {
  //       print("Error fetching requests: ${exception.message}");
  //     },
  //   );
  // }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }
}
