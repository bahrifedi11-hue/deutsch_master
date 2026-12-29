import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_tokens.dart';

abstract final class AppTheme {
  static const fontFamily = 'Tajawal';

  /// كل ألوان الـ ColorScheme مكتوبة باليد: الافتراضية في Material فيها
  /// بنفسجي وفيروزي.
  static const colorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: AppColors.red,
    onPrimary: AppColors.white,
    primaryContainer: AppColors.redSoft,
    onPrimaryContainer: AppColors.black,
    secondary: AppColors.gold,
    onSecondary: AppColors.black,
    secondaryContainer: AppColors.goldSoft,
    onSecondaryContainer: AppColors.black,
    tertiary: AppColors.black,
    onTertiary: AppColors.white,
    tertiaryContainer: AppColors.lightGray,
    onTertiaryContainer: AppColors.black,
    error: AppColors.red,
    onError: AppColors.white,
    errorContainer: AppColors.redSoft,
    onErrorContainer: AppColors.black,
    surface: AppColors.white,
    onSurface: AppColors.black,
    onSurfaceVariant: AppColors.textGray,
    surfaceDim: AppColors.lightGray,
    surfaceBright: AppColors.white,
    surfaceContainerLowest: AppColors.white,
    surfaceContainerLow: AppColors.white,
    surfaceContainer: AppColors.white,
    surfaceContainerHigh: AppColors.white,
    surfaceContainerHighest: AppColors.lightGray,
    outline: AppColors.neutralGray,
    outlineVariant: AppColors.neutralGray,
    shadow: AppColors.shadowStrong,
    scrim: AppColors.shadowStrong,
    inverseSurface: AppColors.black,
    onInverseSurface: AppColors.white,
    inversePrimary: AppColors.gold,
    surfaceTint: AppColors.transparent,
  );

  static const _buttonText = TextStyle(
    fontFamily: fontFamily,
    fontSize: AppFontSize.button,
    fontWeight: FontWeight.w700,
  );

  static final _buttonShape = RoundedRectangleBorder(
    borderRadius: AppRadius.buttonAll,
  );

  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      fontFamily: fontFamily,
      scaffoldBackgroundColor: AppColors.background,
      canvasColor: AppColors.background,
      dividerColor: AppColors.divider,
      dividerTheme: const DividerThemeData(color: AppColors.divider),
      splashColor: AppColors.redSoft,
      highlightColor: AppColors.transparent,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.textPrimary,
        surfaceTintColor: AppColors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontFamily: fontFamily,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.surface,
        surfaceTintColor: AppColors.transparent,
        shadowColor: AppColors.shadow,
        elevation: 2,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: AppRadius.cardAll),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.red,
          foregroundColor: AppColors.white,
          disabledBackgroundColor: AppColors.neutralGray,
          disabledForegroundColor: AppColors.textGray,
          minimumSize: const Size(64, 48),
          shape: _buttonShape,
          textStyle: _buttonText,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.red,
          foregroundColor: AppColors.white,
          shape: _buttonShape,
          textStyle: _buttonText,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.black,
          side: const BorderSide(color: AppColors.black, width: 1.2),
          minimumSize: const Size(64, 46),
          shape: _buttonShape,
          textStyle: _buttonText,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.red,
          textStyle: _buttonText,
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(foregroundColor: AppColors.black),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected)
              ? AppColors.white
              : AppColors.textGray,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected)
              ? AppColors.red
              : AppColors.neutralGray,
        ),
        trackOutlineColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected)
              ? AppColors.red
              : AppColors.textGray,
        ),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? AppColors.red : null,
        ),
        checkColor: const WidgetStatePropertyAll(AppColors.white),
      ),
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected)
              ? AppColors.red
              : AppColors.textGray,
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.white,
        selectedColor: AppColors.red,
        disabledColor: AppColors.lightGray,
        side: const BorderSide(color: AppColors.neutralGray),
        checkmarkColor: AppColors.white,
        labelStyle: const TextStyle(
          fontFamily: fontFamily,
          color: AppColors.black,
          fontWeight: FontWeight.w500,
        ),
        secondaryLabelStyle: const TextStyle(
          fontFamily: fontFamily,
          color: AppColors.white,
          fontWeight: FontWeight.w700,
        ),
        shape: const StadiumBorder(),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: SegmentedButton.styleFrom(
          backgroundColor: AppColors.white,
          foregroundColor: AppColors.black,
          selectedBackgroundColor: AppColors.red,
          selectedForegroundColor: AppColors.white,
          side: const BorderSide(color: AppColors.black, width: 1.2),
          textStyle: _buttonText,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.white,
        border: OutlineInputBorder(
          borderRadius: AppRadius.tileAll,
          borderSide: const BorderSide(color: AppColors.neutralGray),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppRadius.tileAll,
          borderSide: const BorderSide(color: AppColors.neutralGray),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppRadius.tileAll,
          borderSide: const BorderSide(color: AppColors.black, width: 1.5),
        ),
      ),
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: AppColors.black,
        selectionColor: AppColors.goldSoft,
        selectionHandleColor: AppColors.red,
      ),
      snackBarTheme: const SnackBarThemeData(
        backgroundColor: AppColors.black,
        contentTextStyle: TextStyle(
          fontFamily: fontFamily,
          color: AppColors.white,
        ),
        actionTextColor: AppColors.gold,
        behavior: SnackBarBehavior.floating,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.white,
        surfaceTintColor: AppColors.transparent,
        shape: RoundedRectangleBorder(borderRadius: AppRadius.cardAll),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColors.white,
        surfaceTintColor: AppColors.transparent,
        modalBackgroundColor: AppColors.white,
      ),
      listTileTheme: const ListTileThemeData(
        iconColor: AppColors.black,
        textColor: AppColors.black,
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: AppColors.black,
          borderRadius: AppRadius.tileAll,
        ),
        textStyle: const TextStyle(
          fontFamily: fontFamily,
          color: AppColors.white,
        ),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.red,
        linearTrackColor: AppColors.neutralGray,
        circularTrackColor: AppColors.neutralGray,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.white,
        surfaceTintColor: AppColors.transparent,
        indicatorColor: AppColors.red,
        elevation: 0,
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => TextStyle(
            fontFamily: fontFamily,
            fontSize: 12,
            fontWeight: states.contains(WidgetState.selected)
                ? FontWeight.w700
                : FontWeight.w500,
            color: states.contains(WidgetState.selected)
                ? AppColors.red
                : AppColors.black,
          ),
        ),
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            color: states.contains(WidgetState.selected)
                ? AppColors.white
                : AppColors.black,
          ),
        ),
      ),
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          fontSize: AppFontSize.headline,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
        ),
        headlineSmall: TextStyle(
          fontSize: AppFontSize.headlineSmall,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
        ),
        titleLarge: TextStyle(
          fontSize: AppFontSize.title,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
        ),
        titleMedium: TextStyle(
          fontSize: AppFontSize.subtitle,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
        ),
        titleSmall: TextStyle(
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
        ),
        bodyLarge: TextStyle(color: AppColors.textPrimary, height: 1.4),
        bodyMedium: TextStyle(color: AppColors.textPrimary, height: 1.4),
        bodySmall: TextStyle(color: AppColors.textSecondary, height: 1.4),
      ),
    );
  }
}
