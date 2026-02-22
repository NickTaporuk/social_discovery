import 'package:flutter/material.dart';

class FlutterFlowTheme {
  const FlutterFlowTheme();

  static FlutterFlowTheme of(BuildContext context) => const FlutterFlowTheme();

  // COLORS
  Color get primary => const Color(0xFF3366FF);
  Color get secondary => const Color(0xFF7C5CFF);

  Color get primaryBackground => const Color(0xFFFFFFFF);
  Color get secondaryBackground => const Color(0xFFF6F7FB);

  Color get primaryText => const Color(0xFF0B0B0E);
  Color get secondaryText => const Color(0xFF8A8A99);

  Color get error => const Color(0xFFFF4E4E);

  Color get neutral100 => const Color(0xFFE8EAF1);
  Color get neutral500 => const Color(0xFF9AA0B2);
  Color get neutral900 => const Color(0xFF10131A);

  Color get brand200 => const Color(0xFFB6C4FF);

  // TEXT STYLES
  TextStyle get displaySmall => const TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w700,
    color: Color(0xFF0B0B0E),
  );

  TextStyle get displayMedium => const TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.w800,
    color: Color(0xFF0B0B0E),
  );

  TextStyle get titleLarge => const TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w700,
    color: Colors.white,
  );

  TextStyle get titleMedium => const TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: Color(0xFF0B0B0E),
  );

  TextStyle get bodyLarge => const TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: Color(0xFF0B0B0E),
  );

  TextStyle get bodyMedium => const TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: Color(0xFF0B0B0E),
  );

  TextStyle get bodySmall => const TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: Color(0xFF0B0B0E),
  );

  TextStyle get labelLarge => const TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: Color(0xFF0B0B0E),
  );

  TextStyle get labelMedium => const TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: Color(0xFF0B0B0E),
  );

  static ThemeData get theme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: const Color(0xFFFFFFFF),
    colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF3366FF)),
  );
}
