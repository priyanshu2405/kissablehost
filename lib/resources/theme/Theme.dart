import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'AppColorTheme.dart';

abstract class AppTheme {
  static const kFontFamily = "Poppins";
  static const AppColorTheme _appColorTheme = AppColorTheme(
    failure: Color(0xFFFF3B30),
    success: Color(0xFF33A64C),
    link: Color(0xFF47A0F2),
  );

  static ThemeData getLightTheme() {
    ColorScheme colorScheme = ColorScheme(
        primary: Color(0xFF0D47A1),
        onPrimary: Colors.redAccent[400] ?? Colors.transparent,
        secondary: Color(0xFF555555),
        onSecondary: Color(0xFFBA68C8),
        brightness: Brightness.light,
        error: Color(0xFFEC1E1E),
        onError: Color(0xFFFFFFFF),
        surface: Color(0xFFFFFFFF),
        onSurface: Color(0xFF000000),
        outlineVariant: Color(0xFF989797),
        onTertiaryFixedVariant: Color(0xFFAEAEAE),
        onTertiaryFixed: Color(0xFF1E1E1E),
        onTertiaryContainer: Color(0xFFD9D9D9),
        onSurfaceVariant: Color(0xFF555555)
    );
    return ThemeData(
        useMaterial3: true,
        brightness: colorScheme.brightness,
        primaryColor: colorScheme.primary,
        primaryColorDark: colorScheme.primary,
        primaryColorLight: colorScheme.primary,
        disabledColor: colorScheme.onSurface,
        shadowColor: colorScheme.shadow,
        fontFamily: kFontFamily,
        colorScheme: colorScheme,
        scaffoldBackgroundColor: colorScheme.surface,
        extensions: [_appColorTheme],
        iconTheme: IconThemeData(
          color: colorScheme.surface,
        ),
        dividerColor: colorScheme.onTertiaryContainer.withValues(alpha: 0.5),
/*      dividerTheme: DividerThemeData(

      ),*/
        appBarTheme: appBarTheme(colorScheme),
        inputDecorationTheme: inputDecorationTheme(colorScheme),
        elevatedButtonTheme: elevatedButtonTheme(colorScheme),
        datePickerTheme: DatePickerThemeData(
            headerBackgroundColor: colorScheme.primary,
            rangeSelectionOverlayColor: WidgetStatePropertyAll(colorScheme.surface),
            // dayForegroundColor: WidgetStatePropertyAll(colorScheme.surface),

            rangePickerHeaderForegroundColor: colorScheme.surface,
            backgroundColor: colorScheme.surface,
            todayBorder  : BorderSide.none,
            surfaceTintColor: colorScheme.surface,
            headerForegroundColor: colorScheme.surface,
            headerHeadlineStyle: TextStyle(
              color: colorScheme.surface,
            ),
            headerHelpStyle: TextStyle(
              color: colorScheme.surface,
            )
        ),
        drawerTheme: DrawerThemeData(
          scrimColor: colorScheme.onSurface,
          backgroundColor: colorScheme.primary,
        )
    );
  }
  static InputDecorationTheme inputDecorationTheme(ColorScheme colorScheme) {
    var textStyle = TextStyle(
      fontWeight: FontWeight.w400,
      fontFamily: kFontFamily,
      color: colorScheme.onSurface,
    );

    return InputDecorationTheme(
      hintStyle: textStyle.copyWith(
        color: colorScheme.inverseSurface,
        fontSize: 10,
        height: 1.0,
        fontWeight: FontWeight.w400,
      ),
      errorStyle: textStyle.copyWith(
        color: colorScheme.error,
        fontSize: 12,
        fontWeight: FontWeight.w400,
      ),

      errorMaxLines: 3,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: BorderSide(color: colorScheme.secondary, width: 0.5),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: BorderSide(color: colorScheme.secondary,  width: 0.5),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: BorderSide(color: colorScheme.secondary,  width: 0.5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: BorderSide(color: colorScheme.secondary,  width: 0.5),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: BorderSide(color: colorScheme.secondary,  width: 0.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: BorderSide(color: colorScheme.error,  width: 0.5),
      ),
      contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      fillColor: colorScheme.surface,
      filled: true,
    );
  }

  static ElevatedButtonThemeData elevatedButtonTheme(ColorScheme colorScheme) {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: colorScheme.onPrimary,
        //  foregroundColor: colorScheme.onPrimary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        padding: const EdgeInsets.all(16),
        textStyle: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          fontFamily: kFontFamily,
          color: colorScheme.surface,
        ),
      ),
    );
  }

  static AppBarTheme appBarTheme(ColorScheme colorScheme) {
    return AppBarTheme(
      backgroundColor: colorScheme.primary,
      foregroundColor: colorScheme.surface,
      centerTitle: false,
      titleSpacing: 0,
      elevation: 0,
      iconTheme: IconThemeData(),
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarBrightness:
        ThemeData.estimateBrightnessForColor(colorScheme.surface),
        statusBarIconBrightness:
        ThemeData.estimateBrightnessForColor(colorScheme.onSurface),
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      surfaceTintColor: colorScheme.surface,
      scrolledUnderElevation: 8,
      //shadowColor: colorScheme.shadow,
      titleTextStyle: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: colorScheme.surface,
        fontFamily: kFontFamily,
      ),
    );
  }
}