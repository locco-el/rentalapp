import 'package:flutter/material.dart';

/// Rentwise's shared visual identity -- one seed color drives the entire
/// Material 3 palette (primary, secondary, surface, error, etc. all derive
/// from this), so both apps look like the same product without hand-tuning
/// dozens of individual colors. Light-only for v1 -- see the note in
/// UI_CONVENTIONS.md.
class AppTheme {
  AppTheme._();

  static const seedColor = Color(0xFF0D6E7D); // trustworthy teal-blue

  static ThemeData light() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: seedColor,
      brightness: Brightness.light,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
    );
  }
}