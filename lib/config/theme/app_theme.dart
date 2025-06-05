import 'package:flutter/material.dart';

class AppTheme {
  static const primaryColor = Color.fromARGB(255, 255, 0, 0);

  static ThemeData buildAppTheme() {
    final colorScheme = _createColorScheme(brightness: Brightness.light);

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,

      textTheme: _buildTextTheme(colorScheme),

      inputDecorationTheme: _buildInputDecorationTheme(colorScheme),

      textButtonTheme: _buildTextButtonTheme(),
      outlinedButtonTheme: _buildOutlinedButtonTheme(),
      elevatedButtonTheme: _buildElevatedButtonTheme(),
      filledButtonTheme: _buildFilledButtonTheme(),

      appBarTheme: _buildAppBarTheme(colorScheme),

      listTileTheme: _buildListTileTheme(colorScheme),
      drawerTheme: _buildDrawerTheme(colorScheme),
      snackBarTheme: _buildSnackBarTheme(colorScheme),
      bottomSheetTheme: _buildBottomSheetTheme(colorScheme),
    );
  }

  static ThemeData buildDarkAppTheme() {
    final colorScheme = _createColorScheme(brightness: Brightness.dark);

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,

      textTheme: _buildTextTheme(colorScheme),

      inputDecorationTheme: _buildInputDecorationTheme(colorScheme),

      textButtonTheme: _buildTextButtonTheme(),
      outlinedButtonTheme: _buildOutlinedButtonTheme(),
      elevatedButtonTheme: _buildElevatedButtonTheme(),
      filledButtonTheme: _buildFilledButtonTheme(),

      appBarTheme: _buildAppBarTheme(colorScheme),

      listTileTheme: _buildListTileTheme(colorScheme),
      drawerTheme: _buildDrawerTheme(colorScheme),
      snackBarTheme: _buildSnackBarTheme(colorScheme),
      bottomSheetTheme: _buildBottomSheetTheme(colorScheme),
    );
  }

  static ThemeData buildScopedTheme({
    required ThemeData base,
    required Color seedColor,
  }) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: seedColor,
      brightness: base.brightness,
      dynamicSchemeVariant: DynamicSchemeVariant.fidelity,
    );

    return base.copyWith(
      colorScheme: colorScheme,
      inputDecorationTheme: _buildInputDecorationTheme(colorScheme),

      filledButtonTheme: _buildFilledButtonTheme(),

      appBarTheme: _buildAppBarTheme(colorScheme),

      bottomSheetTheme: _buildBottomSheetTheme(colorScheme),

      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
      ),
    );
  }

  // Цветовая схема
  static ColorScheme _createColorScheme({required Brightness brightness}) {
    return ColorScheme.fromSeed(
      seedColor: primaryColor,
      brightness: brightness,
      dynamicSchemeVariant: DynamicSchemeVariant.monochrome,
    );
  }

  static TextTheme _buildTextTheme(ColorScheme colorScheme) {
    return TextTheme(
      bodyLarge: TextStyle(fontSize: 18, color: colorScheme.onSurface),
      bodyMedium: TextStyle(fontSize: 16, color: colorScheme.onSurface),

      bodySmall: TextStyle(fontSize: 14, color: colorScheme.onSurface),
    );
  }

  static InputDecorationTheme _buildInputDecorationTheme(
    ColorScheme colorScheme,
  ) {
    return InputDecorationTheme(
      floatingLabelStyle: TextStyle(fontSize: 18, color: colorScheme.primary),
      alignLabelWithHint: true,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide.none,
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(
          width: 1.5,
          color: colorScheme.onSecondaryFixedVariant,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(
          width: 1.5,
          color: colorScheme.onSecondaryFixedVariant,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: colorScheme.primary, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(width: 1.5, color: colorScheme.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: colorScheme.primary, width: 1.5),
      ),
      focusColor: colorScheme.primary,
    );
  }

  static TextButtonThemeData _buildTextButtonTheme() {
    return TextButtonThemeData(
      style: TextButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  static OutlinedButtonThemeData _buildOutlinedButtonTheme() {
    return OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        textStyle: TextStyle(fontSize: 16),
      ),
    );
  }

  static ElevatedButtonThemeData _buildElevatedButtonTheme() {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        textStyle: TextStyle(fontSize: 16),
      ),
    );
  }

  static FilledButtonThemeData _buildFilledButtonTheme() {
    return FilledButtonThemeData(
      style: FilledButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        minimumSize: Size.fromHeight(56),
        textStyle: TextStyle(fontSize: 18),
      ),
    );
  }

  static AppBarTheme _buildAppBarTheme(ColorScheme colorScheme) {
    return AppBarTheme(
      foregroundColor: colorScheme.onPrimary,
      backgroundColor: colorScheme.primary,
      centerTitle: true,
    );
  }

  static ListTileThemeData _buildListTileTheme(ColorScheme colorScheme) {
    return ListTileThemeData(
      titleTextStyle: TextStyle(fontSize: 18, color: colorScheme.onSurface),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    );
  }

  static DrawerThemeData _buildDrawerTheme(ColorScheme colorScheme) {
    return DrawerThemeData(
      surfaceTintColor: colorScheme.primary.withValues(alpha: 0.4),
    );
  }

  static SnackBarThemeData _buildSnackBarTheme(ColorScheme colorScheme) {
    return SnackBarThemeData(
      backgroundColor: colorScheme.surface,
      contentTextStyle: TextStyle(fontSize: 16, color: colorScheme.onSurface),
    );
  }

  static BottomSheetThemeData _buildBottomSheetTheme(ColorScheme colorScheme) {
    return BottomSheetThemeData(
      backgroundColor: colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
      ),
    );
  }
}
