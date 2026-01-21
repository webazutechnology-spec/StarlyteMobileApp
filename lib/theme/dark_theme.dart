import 'package:flutter/material.dart';

Color _primaryColor = Colors.orange;
Color _secondaryColor = const Color.fromARGB(255, 13, 13, 14);

ThemeData dark = ThemeData(
  fontFamily: 'TitilliumWeb',
  primaryColor: _primaryColor,
  brightness: Brightness.dark,
  highlightColor: const Color(0xFF252525),
  hintColor: const Color(0xFFc7c7c7),
  cardColor: const Color(0xFF242424),
  scaffoldBackgroundColor: const Color(0xFF000000),
  splashColor: Colors.transparent,
  textTheme: const TextTheme(
    bodyLarge: TextStyle(color: Color(0xFFE9EEF4)), // Text color primary
    bodyMedium: TextStyle(color: Color(0xFFE9EEF4)), // Text color Secondary
    bodySmall: TextStyle(color: Color(0xFFE9EEF4)), // Text color Light grey
  ),
  colorScheme: ColorScheme.dark(
    primary: _primaryColor,
    onPrimary: Colors.white, // White text on orange primary (high contrast)

    // Secondary (from seed or your _secondaryColor)
    secondary: _secondaryColor,
    onSecondary: Colors.white, // White on secondary

    // Your custom overrides (keep these if you want fixed colors for warnings/errors)
    tertiary: const Color(0xFFFFBB38), // Yellow warning (unchanged)
    onTertiary: Colors.black87, // Dark text on yellow (better contrast)
    tertiaryContainer: const Color(0xFF6C7A8E), // Unchanged (grayish)
    onTertiaryContainer: const Color(0xFF04BB7B), // Green success (unchanged)

    // Surfaces (generated from seed, but you can override)
    surface: const Color(0xFF2D2D2D), // Dark gray surface (your original)
    surfaceContainer:
        const Color(0xFFFB6C4C), // Orange-ish container (matches primary)

    // Error/Danger (keep red as per your original)
    error: const Color(0xFFFF4040),
    onError: Colors.white, // White on red

    // Other elements (generated, but override if needed)
    outline: Colors.orange[300]!, // Light orange outline (derived from primary)
    shadow: Colors.black.withValues(alpha :0.5), // Subtle shadow for dark mode
    // primaryContainer and secondaryContainer are auto-generated from seed
    // (e.g., darker/lighter orange variants)
  ),
  pageTransitionsTheme: const PageTransitionsTheme(builders: {
    TargetPlatform.android: ZoomPageTransitionsBuilder(),
    TargetPlatform.iOS: ZoomPageTransitionsBuilder(),
    TargetPlatform.fuchsia: ZoomPageTransitionsBuilder(),
  }),
);
