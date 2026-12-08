import 'package:flutter/material.dart';

class ResponsiveUtils {
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 600;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= 600;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= 1200;

  static double getResponsiveWidth(BuildContext context, {
    double mobile = 375,
    double tablet = 768,
  }) {
    if (isTablet(context)) {
      return tablet;
    }
    return mobile;
  }

  static double responsiveSize(BuildContext context, {
    required double mobile,
    required double tablet,
  }) {
    if (isTablet(context)) {
      return tablet;
    }
    return mobile;
  }

  static EdgeInsets responsivePadding(BuildContext context, {
    required EdgeInsets mobile,
    required EdgeInsets tablet,
  }) {
    if (isTablet(context)) {
      return tablet;
    }
    return mobile;
  }
}