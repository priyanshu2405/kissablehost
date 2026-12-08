import 'package:flutter/material.dart';
import '../size_config.dart';

class AppTheme {
  AppTheme._();

  // Helper method to handle null textMultiplier
  static double _getFontSize(double multiplier) {
    return multiplier * (SizeConfig.textMultiplier ?? 1.0);
  }

  // Colors
  static const Color appBackgroundColor = Color(0xFFFFF7EC);
  static const Color topBarBackgroundColor = Color(0xFFFFD974);
  static const Color selectedTabBackgroundColor = Color(0xFFFFC442);
  static const Color unSelectedTabBackgroundColor = Color(0xFFFFFFFC);
  static const Color subTitleTextColor = Color(0xFF9F988F);

  // Light Theme
  static final ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: AppTheme.appBackgroundColor,
    brightness: Brightness.light,
    textTheme: lightTextTheme,
  );
  //
  // Dark Theme
  static final ThemeData darkTheme = ThemeData(
    scaffoldBackgroundColor: Colors.black,
    brightness: Brightness.dark,
    textTheme: darkTextTheme,
  );

  // Light TextTheme
  static final TextTheme lightTextTheme = TextTheme(
    titleLarge: _titleLight,
    titleMedium: _subTitleLight,
    labelLarge: _buttonLight,
    headlineMedium: _greetingLight,
    headlineSmall: _searchLight,
    bodyLarge: _selectedTabLight,
    bodyMedium: _unSelectedTabLight,
  );

  // Dark TextTheme
  static final TextTheme darkTextTheme = TextTheme(
    titleLarge: _titleDark,
    titleMedium: _subTitleDark,
    labelLarge: _buttonDark,
    headlineMedium: _greetingDark,
    headlineSmall: _searchDark,
    bodyLarge: _selectedTabDark,
    bodyMedium: _unSelectedTabDark,
  );

  // Light TextStyles
  static final TextStyle _titleLight = TextStyle(
    color: Colors.black,
    fontSize: _getFontSize(3),
  );

  static final TextStyle _subTitleLight = TextStyle(
    color: subTitleTextColor,
    fontSize: _getFontSize(2),
    height: 1.5,
  );

  static final TextStyle _buttonLight = TextStyle(
    color: Colors.black,
    fontSize: _getFontSize(2.5),
  );

  static final TextStyle _greetingLight = TextStyle(
    color: Colors.black,
    fontSize: _getFontSize(2.0),
  );

  static final TextStyle _searchLight = TextStyle(
    color: Colors.black,
    fontSize: _getFontSize(2.3),
  );

  static final TextStyle _selectedTabLight = TextStyle(
    color: Colors.black,
    fontWeight: FontWeight.bold,
    fontSize: _getFontSize(2),
  );

  static final TextStyle _unSelectedTabLight = TextStyle(
    color: Colors.grey,
    fontSize: _getFontSize(2),
  );

  // Dark TextStyles
  static final TextStyle _titleDark = _titleLight.copyWith(color: Colors.white);
  static final TextStyle _subTitleDark = _subTitleLight.copyWith(color: Colors.white70);
  static final TextStyle _buttonDark = _buttonLight.copyWith(color: Colors.white);
  static final TextStyle _greetingDark = _greetingLight.copyWith(color: Colors.white);
  static final TextStyle _searchDark = _searchLight.copyWith(color: Colors.white);
  static final TextStyle _selectedTabDark = _selectedTabLight.copyWith(color: Colors.white);
  static final TextStyle _unSelectedTabDark = _unSelectedTabLight.copyWith(color: Colors.white70);
}