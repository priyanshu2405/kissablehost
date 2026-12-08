import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:kissable/firebase_api/2_firebase_api.dart';
import 'package:kissable/firebase_options.dart';
import 'package:kissable/res/routes/routes.dart';
import 'package:kissable/resources/theme/AppColorTheme.dart';
import 'package:kissable/view/DrawerScreen/DrawerController.dart';

import 'controller/language_controller.dart';
import 'data/Services/app_pref.dart';
import 'data/Services/auth/authServices.dart';
import 'data/network/api_client.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

String currentRoute = "";

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
 // await Firebase.initializeApp();
  print(Platform.isIOS == true);

  await Firebase.initializeApp(
     options: DefaultFirebaseOptions.currentPlatform,
  );

  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.white,
      statusBarBrightness: Brightness.dark,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.transparent,
      systemNavigationBarDividerColor: Colors.transparent,
      systemNavigationBarIconBrightness: Brightness.dark,
      systemNavigationBarContrastEnforced: false,
      systemStatusBarContrastEnforced: false,
    ),
  );

  await GetStorage.init();
  await AppPref.init();

  // final notificationService = NotificationService();
  // await notificationService.initialize();

  Get.put(LanguageController());
  final languageController = Get.put(LanguageController(), permanent: true);

  // Initialize EasyLocalization
  await EasyLocalization.ensureInitialized();

  await ApiClient().init(
    // baseUrl: 'https://morexaindustry.com/kissable/api/',
    // baseUrl: 'https://kissablek9care.com/api/',
    baseUrl: 'https://kissablek9care.com/private/api/',
    //'https://morexaindustry.com/https://39a914c8699a.ngrok-free.app/api/africxl/public/api/',
    pref: AppPref.instance,
    enableLogging: kDebugMode,
  );

  Get.put(AuthRepository());
  Get.put(DrawerControllerX(), permanent: true);

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en', 'US'), Locale('fr', 'FR')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en', 'US'),
      startLocale: languageController.currentLocale.value,
      // Use saved locale
      child: const MyApp(),
    ),
  );

  // runApp(const MyApp());

  // SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  // SystemChrome.setPreferredOrientations([
  //   DeviceOrientation.portraitUp,
  //   DeviceOrientation.portraitDown,
  // ]);
  // SystemChrome.setSystemUIOverlayStyle(
  //   const SystemUiOverlayStyle(
  //     statusBarColor: Colors.white,
  //     statusBarBrightness: Brightness.dark,
  //     statusBarIconBrightness: Brightness.dark,
  //     systemNavigationBarColor: Colors.transparent,
  //     systemNavigationBarDividerColor: Colors.transparent,
  //     systemNavigationBarIconBrightness: Brightness.dark,
  //     systemNavigationBarContrastEnforced: false,
  //     systemStatusBarContrastEnforced: false,
  //   ),
  // );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final LanguageController controller = Get.find();

    return LayoutBuilder(
      builder: (context, constraints) {
        final designSize = constraints.maxWidth >= 768
            ? const Size(768, 1024) // iPad base size
            : const Size(375, 812); // iPhone X base size

        return ScreenUtilInit(
          designSize: designSize, // iPhone X size (base for phones)
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (context, child) {
            return Obx(() {
              return GetMaterialApp(
                locale: controller.currentLocale.value,
                supportedLocales: context.supportedLocales,
                localizationsDelegates: context.localizationDelegates,

                initialRoute: AppPages.INITIAL,
                getPages: AppPages.routes,
                debugShowCheckedModeBanner: false,
                theme:
                    // In your main.dart or theme file
                    ThemeData(
                      fontFamily: "Poppins",
                      extensions: <ThemeExtension<dynamic>>[
                        AppColorTheme(
                          failure: Colors.red,
                          success: Colors.green,
                          link: Colors.blue,
                        ),
                      ],
                    ),
                title: 'Kissable Host',
                builder: (context, widget) {
                  return MediaQuery(
                    data: MediaQuery.of(
                      context,
                    ).copyWith(textScaler: TextScaler.linear(1.0)),
                    child: widget!,
                  );
                },
              );
            });
          },
        );
      },
    );
  }
}
