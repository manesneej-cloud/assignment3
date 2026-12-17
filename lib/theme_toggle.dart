import 'package:flutter/material.dart';
import 'app_theme.dart';

/// Icon button that switches between light and dark mode manually.
class ThemeToggleButton extends StatelessWidget {
  const ThemeToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return IconButton(
      tooltip: isDark ? 'Switch to light mode' : 'Switch to dark mode',
      icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
      onPressed: () => themeMode.value = isDark ? ThemeMode.light : ThemeMode.dark,
    );
  }
}