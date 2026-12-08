import 'package:get/get.dart';

import 'package:get/get.dart';
import '../../../data/Services/homepageRepository/homeServices.dart';
import '../../../model/request_model/request_model.dart';

enum RequestType { newRequests, completedRequests }

extension RequestTypeExtension on RequestType {
  String get apiValue {
    switch (this) {
      case RequestType.newRequests:
        return "1"; // API expects "1" for new
      case RequestType.completedRequests:
        return "2"; // API expects "2" for completed
    }
  }
}

class RequestViewController extends GetxController {
  final _homeRepository = HomeRepository();
  final requests = <RequestData>[].obs;

  // Future<bool> fetchRequests({RequestType type = RequestType.newRequests}) async {
  //   try {
  //     final data = await _homeRepository.getRequests(type: type.apiValue);
  //
  //     requests.clear();
  //     if (data.data.isNotEmpty) {
  //       requests.addAll(data.data);
  //       return true; // ✅ success
  //     }
  //     return false; // no data
  //   } catch (e) {
  //     print("Error fetching requests: $e");
  //     return false; // error
  //   }
  // }
}
