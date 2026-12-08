import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kissable/resources/images.dart';
import 'package:kissable/view/HomeScreen/HomeView.dart';
import '../../data/Services/app_pref.dart';
import '../auth/loginPage/LoginPage.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    // Navigate after 3 seconds (you can adjust the duration)
    /* if(AppPref.instance.isLogin == true) {

    }*/
    print("islOgin" + AppPref.instance.isLogin.toString());
    Future.delayed(Duration(seconds: 5), () {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) =>
        AppPref.instance.isLogin == true
            ? HomeScreen(initialTab: 0)
            : LoginView()),
            (route) => false,
      );
    });
  }

  // void initState() {
  //   super.initState();
  //
  //   Future.delayed(const Duration(seconds: 5), () {
  //     Navigator.pushAndRemoveUntil(
  //       context,
  //       MaterialPageRoute(builder: (_) =>  LoginView()),
  //           (route) => false,
  //     );
  //   });
  // }



    Widget build(BuildContext context) {
      return Scaffold(
        body: Container(
          height: double.infinity,
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFFFF5BA1), // top pink
                Color(0xFFFF3E87), // bottom pink
              ],
            ),
          ),
          child: Center(
            child: Image.asset(
              AppImages.splashImg, // replace with your splash logo
              height: 390.h,
              width: 390.w,
            ),
          ),
        ),
      );
    }
  }
