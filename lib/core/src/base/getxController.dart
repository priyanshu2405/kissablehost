import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/Services/app_pref.dart';
import '../../../data/network/event.dart';
import '../../../data/network/exception.dart';
import '../../../helpers/connectivity_helpers.dart';
import '../../../main.dart';

/*typedef OnSuccess<T> = void Function(T data);
typedef OnFailure = void Function(String message);
typedef OnLoading = void Function(bool isLoading);*/

/// Get the one shared instance of a controller, creating it only if it does
/// not exist yet.
///
/// `Get.put(X())` builds a NEW instance on every call and replaces the
/// registered one WITHOUT disposing it. Screens that captured the old instance
/// keep rendering its state while new calls mutate the replacement — lists
/// refresh into an object nobody is watching, and the orphan's in-flight
/// requests can never clean up after themselves.
T sharedController<T>(T Function() create) =>
    Get.isRegistered<T>() ? Get.find<T>() : Get.put<T>(create());

abstract class BaseController extends GetxController {
  final RxBool isLoading = false.obs;

  // The loader is a single app-wide dialog, so its bookkeeping is static.
  // Per-instance counters strand the spinner whenever one controller is
  // replaced (Get.put overwrites without disposing) or a request is
  // cancelled — the replacement can never dismiss what it didn't open.
  static int _loaderCount = 0;

  /// The live loader, tracked by identity. NOT Get.isDialogOpen: that flag is
  /// true for ANY dialog (assign-technician, delete-confirm…), which made the
  /// loader skip showing while still counting, and made a dismiss close the
  /// user's dialog instead of the spinner.
  static OverlayEntry? _loaderEntry;
  static Timer? _loaderWatchdog;

  final ConnectivityHelper _connectivityHelper = ConnectivityHelper();
  StreamSubscription? _subscription;

  /// True while the in-flight request owns a shown-but-not-yet-dismissed
  /// loader. Needed so a cancelled request doesn't leave the count stuck.
  bool _subscriptionLoaderShown = false;

  /// Force every loader dialog closed. Call before navigating away while a
  /// request may still be running.
  void dismissAllLoaders() => _dismissAllLoaders();

  @override
  void onClose() {
    _subscription?.cancel();
    _dismissAllLoaders();

    super.onClose();
  }

  void processData<T>(
    Stream<DataEvent<T>> stream, {
    bool handleLoading = true,
    required void Function(T data)? onSuccess,
    void Function()? onLoading,
    void Function(ApiException message)? onFailure,
  }) {
    // Cancelling a subscription kills its pending Success/Failure event, so
    // its loader would never be dismissed — balance the count here.
    if (_subscription != null) {
      _subscription!.cancel();
      _subscription = null;
      if (_subscriptionLoaderShown) {
        _subscriptionLoaderShown = false;
        _dismissLoader();
      }
    }

    if (!_connectivityHelper.hasInternet) {
      //final message = "No internet connection.";
      //  _showError(InternetConnectionException(message:"No internet connection." ));
      onFailure?.call(
        InternetConnectionException(message: "No internet connection."),
      );
      return;
    }

    _subscription = stream.listen(
      (event) {
        if (event is Loading<T>) {
          if (handleLoading) {
            _showLoader();
            _subscriptionLoaderShown = true;
          }
          onLoading?.call();
        } else if (event is Success<T>) {
          if (handleLoading) {
            _subscriptionLoaderShown = false;
            _dismissLoader();
          }
          onSuccess?.call(event.data);
        } else if (event is Failure<T>) {
          if (handleLoading) {
            _subscriptionLoaderShown = false;
            _dismissLoader();
          }
          if (event.exception is UnauthorizedException) {
            onUnauthorized();
          }
          if (onFailure != null) {
            onFailure(event.exception);
          } /* else {
          _showError(event.exception);
        }*/
        }
      },
      onError: (error) {
        if (handleLoading) {
          _subscriptionLoaderShown = false;
          _dismissLoader();
        }
        final message = error;
        print("message:: ${message}");
        if (onFailure != null) {
          print("abcd: ${message}");
          onFailure(error);
          // _showError(message);
        } /*else {
        _showError(message);
      }*/
      },
    );
  }

  void _showLoader() {
    _loaderCount++;

    if (_loaderEntry != null) return;

    // An OverlayEntry, not a dialog route. A route-based loader is fragile:
    // Get.off replaces it instead of the page, Get.back closes whatever is on
    // top (possibly the user's dialog), and popUntil can't reach it when a
    // snackbar sits above. An overlay entry is removed by identity, always.
    final overlay = Get.key.currentState?.overlay;
    if (overlay == null) return;

    _loaderEntry = OverlayEntry(
      builder: (_) => const _AppLoader(),
    );
    overlay.insert(_loaderEntry!);

    // Nothing may outlive its request: if a response is lost (cancelled
    // subscription, dropped connection) this closes the spinner anyway.
    _loaderWatchdog?.cancel();
    _loaderWatchdog = Timer(const Duration(seconds: 30), _dismissAllLoaders);
  }

  void _dismissLoader() {
    _loaderCount = (_loaderCount - 1).clamp(0, 1000);
    if (_loaderCount == 0) _removeLoaderOverlay();
  }

  void _dismissAllLoaders() {
    _loaderCount = 0;
    _subscriptionLoaderShown = false;
    _removeLoaderOverlay();
  }

  static void _removeLoaderOverlay() {
    _loaderWatchdog?.cancel();
    _loaderWatchdog = null;

    _loaderEntry?.remove();
    _loaderEntry = null;
  }

  /*void _showError(ApiException message) {
    _dismissAllLoaders();


    Get.snackbar(
      "Error",
      message.message ?? "",
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.red.shade100,
      colorText: Colors.red.shade900,
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.all(12),
      borderRadius: 8,
    );
  }*/

  void onUnauthorized() {
    //AuthRepository.instance.logout();
    _dismissAllLoaders();
    if (currentRoute != "Login") {
      // Get.offAll(() => LoginView());
    }
    AppPref.instance.clear();
    /* showErrorMessage(
      content: "Session Expired",
      title: "Error",
      context: context,
    );*/
    /*  Get.snackbar(
      "Session Expired",
      "Please log in again.",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Color(0xFFFF3B30),
      colorText: Colors.white,
      duration: const Duration(seconds: 3),
      margin: const EdgeInsets.all(12),
      borderRadius: 8,
    );*/
  }
}

/*  String _handleException(ApiException exception) {
    if (exception is ApiResponseException) {
      switch (exception.statusCode) {
        case 400:
        case 403:
        case 404:
        case 422:
        case 500:
          return exception.message ?? "Please Check Your InterNet Connection";
        case 401:
          return "Unauthorized access.";
        default:
          return "Unexpected error occurred.";
      }
    } else if (exception is InternetConnectionException) {
      return "No internet connection.";
    }
    return exception.toString();
  }*/
/* final RxBool isLoading = false.obs;

  void processData<T>(
    Stream<DataEvent<T>> stream, {
    Function()? onLoading,
    Function(String message)? onFailure,
    Function(T data)? onSuccess,
  }) {
    stream.listen((event) {
      if (event is Loading<T>) {
        onLoading?.call();
      } else if (event is Success<T>) {
        onSuccess?.call(event.data);
      } else if (event is Failure<T>) {
        onFailure?.call(event.message);
      }
    });
  }*/

/// The app-wide loading overlay: a dimmed barrier that swallows input while a
/// request is in flight.
class _AppLoader extends StatelessWidget {
  const _AppLoader();

  @override
  Widget build(BuildContext context) {
    return AbsorbPointer(
      child: ColoredBox(
        color: Colors.black.withValues(alpha: 0.25),
        child: const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
