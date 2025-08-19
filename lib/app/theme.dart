import 'package:app/app/app_text_style.dart';
import 'package:app/app/palette.dart';
import 'package:flutter/material.dart';

/// [AppTheme] - A complete app theme, used for the entire app
///
/// It can be customized by using `ThemeData` widget or `copyWith` method at anytime later for specific widgets
class AppTheme {
  ThemeData get theme {
    return ThemeData(
      scaffoldBackgroundColor: _scaffoldBackground,
      canvasColor: Palette.background,
      appBarTheme: _appBarTheme,
      bottomNavigationBarTheme: _bottomNavigationBarTheme,
      elevatedButtonTheme: _elevatedButtonTheme,
      outlinedButtonTheme: _outlinedButtonTheme,
      textTheme: _textTheme,

      cardTheme: _cardTheme,
    );
  }

  CardThemeData get _cardTheme {
    return const CardThemeData(color: Colors.white);
  }

  Color get _scaffoldBackground {
    return Palette.background;
  }


  TextTheme get _textTheme => textTheme;

  TextTheme get textTheme {
    return TextTheme(
      displayLarge: AppTextStyle().displayLarge.copyWith(
        color: Palette.fontDark,
      ),
      displayMedium: AppTextStyle().displayMedium.copyWith(
        color: Palette.fontDark,
      ),
      displaySmall: AppTextStyle().displaySmall.copyWith(
        color: Palette.fontDark,
      ),
      headlineMedium: AppTextStyle().headlineMedium.copyWith(
        color: Palette.fontDark,
      ),
      headlineSmall: AppTextStyle().headlineSmall.copyWith(
        color: Palette.fontDark,
      ),
      titleLarge: AppTextStyle().titleLarge.copyWith(color: Palette.fontDark),
      titleMedium: AppTextStyle().titleMedium.copyWith(color: Palette.fontDark),
      titleSmall: AppTextStyle().titleSmall.copyWith(color: Palette.fontDark),
      bodyLarge: AppTextStyle().bodyLarge.copyWith(color: Palette.fontDark),
      bodyMedium: AppTextStyle().bodyMedium.copyWith(color: Palette.fontDark),
      bodySmall: AppTextStyle().bodySmall.copyWith(color: Palette.fontDark),
      labelLarge: AppTextStyle().labelLarge.copyWith(color: Palette.fontDark),
      labelSmall: AppTextStyle().labelSmall.copyWith(color: Palette.fontDark),
    );
  }

  AppBarTheme get _appBarTheme {
    return AppBarTheme(
      backgroundColor: Colors.white,
      elevation: 0.0,
      centerTitle: false,
      iconTheme: const IconThemeData(color: Colors.black),
      titleTextStyle: AppTextStyle().titleMedium.copyWith(
        color: Palette.fontDark,
      ),
      // systemOverlayStyle: SystemUiOverlayStyle.dark,
    );
  }

  BottomNavigationBarThemeData get _bottomNavigationBarTheme {
    return const BottomNavigationBarThemeData(
      type: BottomNavigationBarType.fixed,
      backgroundColor: Palette.chipBg,
      selectedItemColor: Palette.fontDark,
      unselectedItemColor: Palette.grayFontDark,
      selectedIconTheme: IconThemeData(color: Palette.fontDark),
      unselectedIconTheme: IconThemeData(color: Palette.fontDark),
    );
  }


  OutlinedButtonThemeData get _outlinedButtonTheme {
    return OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        side: const BorderSide(color: Colors.white, width: 2),
        padding: const EdgeInsets.symmetric(vertical: 16),
        foregroundColor: Colors.white,
        minimumSize: const Size(208, 54),
      ),
    );
  }

  ElevatedButtonThemeData get _elevatedButtonTheme {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        backgroundColor: Colors.black,
        textStyle: AppTextStyle().labelMedium.copyWith(color: Colors.white),
      ),
    );
  }
}
