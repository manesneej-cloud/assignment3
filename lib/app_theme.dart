import 'package:flutter/material.dart';

/// Current theme mode. Starts by following the phone/PC system setting.
/// The toggle button changes this value and MaterialApp rebuilds.
final ValueNotifier<ThemeMode> themeMode = ValueNotifier(ThemeMode.system);

/// Builds the light or dark theme from one seed color.
/// Fixed colors are allowed here (inside the theme definition only).
ThemeData buildTheme(Brightness brightness) {
  final scheme = ColorScheme.fromSeed(
    seedColor: Colors.teal,
    brightness: brightness,
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,

    // Custom font (declared in pubspec.yaml). ThemeData applies it to the
    // whole textTheme, so we never repeat the font on each Text widget.
    fontFamily: 'FiraSans',

    appBarTheme: AppBarTheme(
      backgroundColor: scheme.primaryContainer,
      foregroundColor: scheme.onPrimaryContainer,
      centerTitle: true,
    ),

    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    ),

    // Buttons are styled once here with styleFrom.
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
  );
}
