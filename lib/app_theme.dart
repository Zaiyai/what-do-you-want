import 'package:material_ui/material_ui.dart';

abstract final class AppColors {
  static const background = Color(0xFF0A0F1E);
  static const surface = Color(0xFF131B33);
  static const primary = Color(0xFF2D5BFF);
  static const secondary = Color(0xFF5C8DFF);
  static const text = Color(0xFFE8ECF8);
}

ThemeData buildAppTheme() {
  const colorScheme = ColorScheme.dark(
    brightness: Brightness.dark,
    primary: AppColors.primary,
    onPrimary: AppColors.text,
    secondary: AppColors.secondary,
    onSecondary: AppColors.background,
    surface: AppColors.surface,
    onSurface: AppColors.text,
    error: Color(0xFFFF6B78),
    onError: AppColors.text,
  );

  final textTheme = const TextTheme(
    bodyLarge: TextStyle(color: AppColors.text),
    bodyMedium: TextStyle(color: AppColors.text),
    bodySmall: TextStyle(color: AppColors.text),
    titleLarge: TextStyle(color: AppColors.text, fontWeight: FontWeight.w700),
  );

  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.background,
    canvasColor: AppColors.background,
    cardColor: AppColors.surface,
    dividerColor: AppColors.surface,
    colorScheme: colorScheme,
    textTheme: textTheme,
    iconTheme: const IconThemeData(color: AppColors.text),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.text,
        elevation: 0,
      ),
    ),
    textSelectionTheme: const TextSelectionThemeData(
      cursorColor: AppColors.secondary,
      selectionColor: Color(0x665C8DFF),
      selectionHandleColor: AppColors.secondary,
    ),
  );
}
