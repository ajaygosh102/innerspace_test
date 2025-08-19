import 'package:app/app/palette.dart';
import 'package:app/app/theme.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';

/// Text Style Definitions
class AppTextStyle {
  final _baseTextStyle = GoogleFonts.poppins(
    color: Palette.fontDark,
    fontWeight: FontWeight.normal,
  );

  /// Headline 1 Text Style
  TextStyle get displayLarge {
    return _baseTextStyle.copyWith(fontSize: 64, fontWeight: FontWeight.bold);
  }

  /// Headline 2 Text Style
  TextStyle get displayMedium {
    return _baseTextStyle.copyWith(fontSize: 32, fontWeight: FontWeight.bold);
  }

  /// Headline 3 Text Style
  TextStyle get displaySmall {
    return _baseTextStyle.copyWith(fontSize: 24, fontWeight: FontWeight.bold);
  }

  /// Headline 4 Text Style
  TextStyle get headlineMedium {
    return _baseTextStyle.copyWith(fontSize: 14, fontWeight: FontWeight.bold);
  }

  /// Headline 5 Text Style
  TextStyle get headlineSmall {
    return _baseTextStyle.copyWith(fontSize: 24, fontWeight: FontWeight.w500);
  }

  /// Headline 6 Text Style
  TextStyle get titleLarge {
    return _baseTextStyle.copyWith(
      fontSize: 20,
      letterSpacing: 0.15,
      fontWeight: FontWeight.w600,
    );
  }

  /// Subtitle 1 Text Style
  TextStyle get titleMedium {
    return _baseTextStyle.copyWith(
      fontSize: 16,
      letterSpacing: 0.15,
      fontWeight: FontWeight.bold,
    );
  }

  /// Subtitle 2 Text Style
  TextStyle get titleSmall {
    return _baseTextStyle.copyWith(
      fontSize: 11,
      letterSpacing: 0.1,
      fontWeight: FontWeight.normal,
    );
  }

  /// Body Text 1 Text Style
  TextStyle get bodyLarge {
    return _baseTextStyle.copyWith(
      fontSize: 18,
      letterSpacing: 0.5,
      fontWeight: FontWeight.normal,
    );
  }

  /// Body Text 2 Text Style (the default)
  TextStyle get bodyMedium {
    return _baseTextStyle.copyWith(
      fontSize: 14,
      letterSpacing: 0.25,
      fontWeight: FontWeight.normal,
    );
  }

  /// Caption Text Style
  TextStyle get bodySmall {
    return _baseTextStyle.copyWith(
      fontSize: 12,
      letterSpacing: 0.4,
      fontWeight: FontWeight.normal,
    );
  }

  /// Button Text Style
  TextStyle get labelLarge {
    return _baseTextStyle.copyWith(
      fontSize: 13,
      fontWeight: FontWeight.normal,
      letterSpacing: 1.1,
    );
  }

  TextStyle get labelMedium {
    return _baseTextStyle.copyWith(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      // letterSpacing: 1.25,
    );
  }

  /// Overline Text Style
  TextStyle get labelSmall {
    return _baseTextStyle.copyWith(
      fontSize: 13,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.5,
    );
  }
}
