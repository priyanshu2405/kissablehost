import 'package:get/get.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:get/get_navigation/src/routes/transitions_type.dart';
import 'package:kissable/res/routes/routes_name.dart';
import 'package:kissable/view/Equipment_Request/AddEquipment/AddEquipment.dart';
import 'package:kissable/view/Equipment_Request/equipment_request.dart';
import 'package:kissable/view/HomeScreen/HomeView.dart';
import 'package:kissable/view/HomeScreen/Submodules/ViewDetail/DetailsView/DetailsView.dart';
import 'package:kissable/view/NotificationView/NotificationView.dart';

import '../../view/Auth/loginPage/LoginPage.dart';
import '../../view/ContactUs/ContactUsView.dart';
import '../../view/HomeScreen/Submodules/ViewDetail/DetailsView/Waver_form/WaiverForm.dart';
import '../../view/splashScreen/SplashScreen.dart';

const Transition transition = Transition.native;

class AppPages {
  static const INITIAL = RouteName.splashScreen;

  static final routes = [
    GetPage(
      name: RouteName.splashScreen,
      page: () => SplashScreen(),
      // binding: SplashBinding(),
      transition: Transition.fadeIn,
    ),

    GetPage(
      name: RouteName.homeScreen,
      page: () => HomeScreen(initialTab: 0,),
      // binding: SplashBinding(),
      transition: Transition.fadeIn,
    ),

    GetPage(
      name: RouteName.loginScreen,
      page: () => LoginView(),
      // binding: SplashBinding(),
      transition: Transition.fadeIn,
    ),

    GetPage(
      name: RouteName.viewDetails,
      page: () => DetailsView(bookingId: '',), // ✅
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: RouteName.waiverForm,
      page: () => WaiverformView(booking_Id: '',),
      transition: Transition.fadeIn,
    ),

    GetPage(
      name: RouteName.contact_us,
      page: () => Contactus(),
      transition: Transition.fadeIn,
    ),

    GetPage(
      name: RouteName.notification,
      page: () => Notification(),
      transition: Transition.fadeIn,
    ),

    GetPage(
      name: RouteName.equipment_request,
      page: () => EquipmentRequest(),
      transition: Transition.fadeIn,
    ),

    GetPage(
      name: RouteName.add_equipment_request,
      page: () => Addequipment(),
      transition: Transition.fadeIn,
    ),

  ];
}
