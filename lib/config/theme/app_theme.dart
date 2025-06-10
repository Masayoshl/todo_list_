import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  // Constants
  static const Color _primaryColor = Color.fromARGB(255, 255, 255, 255);
  static const double _borderRadius = 10.0;
  static const double _focusedBorderRadius = 12.0;
  static const double _borderWidth = 1.5;

  /// Light theme
  static ThemeData get lightTheme => _buildTheme(Brightness.light);

  /// Dark theme
  static ThemeData get darkTheme => _buildTheme(Brightness.dark);

  /// Creating a custom theme with a given color
  static ThemeData scopedTheme({
    required ThemeData baseTheme,
    required Color seedColor,
  }) {
    final colorScheme = createColorScheme(
      brightness: baseTheme.brightness,
      seedColor: seedColor,
    );

    return baseTheme.copyWith(
      colorScheme: colorScheme,
      inputDecorationTheme: _InputDecorationThemeBuilder.build(colorScheme),
      filledButtonTheme: _ButtonThemeBuilder.buildFilledButton(),
      appBarTheme: _AppBarThemeBuilder.build(colorScheme),
      bottomSheetTheme: _BottomSheetThemeBuilder.build(colorScheme),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
      ),
    );
  }

  /// Base method for creating a theme
  static ThemeData _buildTheme(Brightness brightness) {
    final colorScheme = createColorScheme(brightness: brightness);

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      textTheme: _TextThemeBuilder.build(colorScheme),
      inputDecorationTheme: _InputDecorationThemeBuilder.build(colorScheme),
      textButtonTheme: _ButtonThemeBuilder.buildTextButton(),
      outlinedButtonTheme: _ButtonThemeBuilder.buildOutlinedButton(),
      elevatedButtonTheme: _ButtonThemeBuilder.buildElevatedButton(),
      filledButtonTheme: _ButtonThemeBuilder.buildFilledButton(),
      appBarTheme: _AppBarThemeBuilder.build(colorScheme),
      listTileTheme: _ListTileThemeBuilder.build(colorScheme),
      drawerTheme: _DrawerThemeBuilder.build(colorScheme),
      snackBarTheme: _SnackBarThemeBuilder.build(colorScheme),
      bottomSheetTheme: _BottomSheetThemeBuilder.build(colorScheme),
    );
  }

  /// Creating a color scheme
  static ColorScheme createColorScheme({
    required Brightness brightness,
    Color? seedColor,
  }) {
    return ColorScheme.fromSeed(
      seedColor: seedColor ?? _primaryColor,
      brightness: brightness,
      dynamicSchemeVariant: DynamicSchemeVariant.fidelity,
    );
  }
}

/// Text theme builder
class _TextThemeBuilder {
  static TextTheme build(ColorScheme colorScheme) {
    return TextTheme(
      bodyLarge: TextStyle(fontSize: 18, color: colorScheme.onSurface),
      bodyMedium: TextStyle(fontSize: 16, color: colorScheme.onSurface),
      bodySmall: TextStyle(fontSize: 14, color: colorScheme.onSurface),
    );
  }
}

/// Input decoration theme builder
class _InputDecorationThemeBuilder {
  static InputDecorationTheme build(ColorScheme colorScheme) {
    return InputDecorationTheme(
      floatingLabelStyle: TextStyle(fontSize: 18, color: colorScheme.primary),
      alignLabelWithHint: true,
      border: _createBorder(AppTheme._borderRadius),
      disabledBorder: _createBorder(
        AppTheme._borderRadius,
        color: colorScheme.onSecondaryFixedVariant,
      ),
      enabledBorder: _createBorder(
        AppTheme._borderRadius,
        color: colorScheme.onSecondaryFixedVariant,
      ),
      focusedBorder: _createBorder(
        AppTheme._focusedBorderRadius,
        color: colorScheme.primary,
      ),
      errorBorder: _createBorder(
        AppTheme._borderRadius,
        color: colorScheme.error,
      ),
      focusedErrorBorder: _createBorder(
        AppTheme._focusedBorderRadius,
        color: colorScheme.primary,
      ),
      focusColor: colorScheme.primary,
    );
  }

  static OutlineInputBorder _createBorder(double radius, {Color? color}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(radius),
      borderSide: color != null
          ? BorderSide(color: color, width: AppTheme._borderWidth)
          : BorderSide.none,
    );
  }
}

/// Button theme builder
class _ButtonThemeBuilder {
  static TextButtonThemeData buildTextButton() {
    return TextButtonThemeData(
      style: TextButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTheme._borderRadius),
        ),
      ),
    );
  }

  static OutlinedButtonThemeData buildOutlinedButton() {
    return OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTheme._borderRadius),
        ),
        textStyle: const TextStyle(fontSize: 16),
      ),
    );
  }

  static ElevatedButtonThemeData buildElevatedButton() {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTheme._borderRadius),
        ),
        textStyle: const TextStyle(fontSize: 16),
      ),
    );
  }

  static FilledButtonThemeData buildFilledButton() {
    return FilledButtonThemeData(
      style: FilledButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTheme._borderRadius),
        ),
        minimumSize: const Size.fromHeight(56),
        textStyle: const TextStyle(fontSize: 18),
      ),
    );
  }
}

/// AppBar theme builder
class _AppBarThemeBuilder {
  static AppBarTheme build(ColorScheme colorScheme) {
    return AppBarTheme(
      foregroundColor: colorScheme.onPrimary,
      backgroundColor: colorScheme.primary,
      centerTitle: true,
    );
  }
}

/// ListTile theme builder
class _ListTileThemeBuilder {
  static ListTileThemeData build(ColorScheme colorScheme) {
    return ListTileThemeData(
      titleTextStyle: TextStyle(fontSize: 18, color: colorScheme.onSurface),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTheme._borderRadius),
      ),
    );
  }
}

/// Drawer theme builder
class _DrawerThemeBuilder {
  static DrawerThemeData build(ColorScheme colorScheme) {
    return DrawerThemeData(
      surfaceTintColor: colorScheme.primary.withValues(alpha: 0.4),
    );
  }
}

/// SnackBar theme builder
class _SnackBarThemeBuilder {
  static SnackBarThemeData build(ColorScheme colorScheme) {
    return SnackBarThemeData(
      backgroundColor: colorScheme.surface,
      contentTextStyle: TextStyle(fontSize: 16, color: colorScheme.onSurface),
    );
  }
}

/// BottomSheet theme builder
class _BottomSheetThemeBuilder {
  static BottomSheetThemeData build(ColorScheme colorScheme) {
    return BottomSheetThemeData(
      backgroundColor: colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
    );
  }
}
