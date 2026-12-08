import 'package:flutter/material.dart';
import 'package:get/get.dart' hide Trans;
import 'package:kissable/controller/language_controller.dart';
import 'package:easy_localization/easy_localization.dart';

class CommonLanguageBottomSheet extends StatelessWidget {
  CommonLanguageBottomSheet({super.key});
  final LanguageController controller = Get.find();
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'select_language'.tr(),
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          /*ListTile(
            leading: const Icon(Icons.language),
            title: const Text('English'),
            onTap: () async {
              await controller.changeLanguage(context, const Locale('en', 'US'));
              Get.back();
            },
          ),
          ListTile(
            leading: const Icon(Icons.language),
            title: const Text('Français'),
            onTap: () async {
              await controller.changeLanguage(context, const Locale('fr', 'FR'));
              Get.back();
            },
          ),*/

          Obx(() => ListTile(
            leading: const Icon(Icons.language),
            title: const Text('English'),
            trailing: controller.currentLocale.value.languageCode == 'en'
                ? const Icon(Icons.check, color: Colors.green)
                : null,
            onTap: () async {
              await controller.changeLanguage(context, const Locale('en', 'US'));
              if (Get.isBottomSheetOpen ?? false) {
                Get.back();
              }
              Get.back();
            },
          )),
          Obx(() => ListTile(
            leading: const Icon(Icons.language),
            title: const Text('Français'),
            trailing: controller.currentLocale.value.languageCode == 'fr'
                ? const Icon(Icons.check, color: Colors.green)
                : null,
            onTap: () async {
              await controller.changeLanguage(context, const Locale('fr', 'FR'));
              if (Get.isBottomSheetOpen ?? false) {
                Get.back();
              }
              Get.back();
            },
          )),
        ],
      ),
    );
  }
}
