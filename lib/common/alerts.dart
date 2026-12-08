
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:kissable/api_message_string_file.dart';
import 'package:kissable/core/extension/context_extension.dart';
import 'package:kissable/resources/theme/AppColorTheme.dart';

import '../res/components/AlertMessage.dart';


void showSuccessMessage({required BuildContext context, required String title, required String content}) {
  ScaffoldMessenger.of(context).clearSnackBars();
  ScaffoldMessenger.of(context).showSnackBar(AlertMessage(
    // title: title,
    title: ApiMessageStringFile.getApiErrorMessage(title),
    description: ApiMessageStringFile.getApiErrorMessage(content),
    backgroundColor: context.appColor.success.withValues(alpha: 0.8),
    foregroundColor: context.colorScheme.surface,
    duration: const Duration(seconds: 2),
  ));
}

void showErrorMessage({required BuildContext context, required String title, required String content}) {
  ScaffoldMessenger.of(context).clearSnackBars();
  ScaffoldMessenger.of(context).showSnackBar(AlertMessage(
    title: ApiMessageStringFile.getApiErrorMessage(title),
    description: ApiMessageStringFile.getApiErrorMessage(content),
    backgroundColor: context.appColor.failure,
    foregroundColor: context.colorScheme.surface,
    duration: const Duration(seconds: 2),
  ));
}



// Updated utility functions for top alerts
// void showTopSuccessMessage({
//   required BuildContext context,
//   required String title,
//   required String content,
// }) {
//   TopAlertOverlay.show(
//     context: context,
//     title: title,
//     description: content,
//     backgroundColor: context.appColor.success.withValues(alpha: 0.8),
//     foregroundColor: context.colorScheme.surface,
//     duration: const Duration(seconds: 3),
//   );
// }
//
// void showTopErrorMessage({
//   required BuildContext context,
//   required String title,
//   required String content,
// }) {
//   TopAlertOverlay.show(
//     context: context,
//     title: title,
//     description: content,
//     backgroundColor: context.appColor.failure,
//     foregroundColor: context.colorScheme.surface,
//     duration: const Duration(seconds: 3),
//   );
// }
