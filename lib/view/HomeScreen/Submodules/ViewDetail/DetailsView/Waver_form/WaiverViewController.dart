import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:kissable/core/src/base/getxController.dart';
import 'package:kissable/view/HomeScreen/HomeViewController.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../../../../common/alerts.dart';
import '../../../../../../data/Services/homepageRepository/homeServices.dart';
import '../../../../../../model/waiverForm/waiverFormModel.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:get/get.dart' hide Trans;

class WaiverViewController extends BaseController {
  var waiverForm = Rx<WaiverFormData?>(null);
  final HomeRepository _homeRepository = HomeRepository();
  final HomeController controller = sharedController(() => HomeController());
  var bookingId = "".obs; // reactive variable to store bookingId
  WebViewController ?  webViewController;

  Future<void> fetchWaiverForm(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    // var bookingId = prefs.getString('booking_id') ?? '';

    processData(
      _homeRepository.getWaiverForm(bookingId: bookingId.value.toString()),
      onSuccess: (data) {
        waiverForm.value = data.data;

        webViewController = WebViewController()
          ..setJavaScriptMode(JavaScriptMode.unrestricted)
          ..setNavigationDelegate(
            NavigationDelegate(
              onPageStarted: (_) {

              },
              onPageFinished: (_) {
                //setState(() => isLoading = false);
              },
              onWebResourceError: (_) {
               // setState(() => isLoading = false);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Failed to load page")),
                );
              },
            ),
          )
          ..loadRequest(Uri.parse(data.data?.url ?? ""));
        log("Waiver Form Detail: ${data.data?.toJson()}");
        update();
      },
      onFailure: (exception) {
        print("Error fetching waiver form: ${exception.message}");
      },
    );
  }

  // In your DetailsController class
}
