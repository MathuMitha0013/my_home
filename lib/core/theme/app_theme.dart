import 'package:material_ui/material_ui.dart';

import 'app_tokens.dart';
import 'app_typography.dart';

export 'app_tokens.dart';
export 'app_typography.dart';

/// Builds Light and Dark [ThemeData] strictly from `docs/design_tokens.json`.
abstract final class AppTheme {
  static ThemeData get light => _build(AppColors.light, Brightness.light);
  static ThemeData get dark => _build(AppColors.dark, Brightness.dark);

  static ThemeData _build(AppColors colors, Brightness brightness) {
    final styles = AppTextStyles.fromColors(colors);

    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: colors.primary,
      onPrimary: colors.onPrimary,
      primaryContainer: colors.primaryTint,
      onPrimaryContainer: colors.primary,
      secondary: colors.primary,
      onSecondary: colors.onPrimary,
      secondaryContainer: colors.neutralTint,
      onSecondaryContainer: colors.text,
      error: colors.error,
      onError: colors.onError,
      errorContainer: colors.errorTint,
      onErrorContainer: colors.error,
      surface: colors.surface,
      onSurface: colors.text,
      surfaceContainerHighest: colors.neutralTint,
      onSurfaceVariant: colors.textSecondary,
      outline: colors.border,
      outlineVariant: colors.border,
      scrim: colors.scrim,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colors.bg,
      fontFamilyFallback: AppTextStyles.fontFamilyFallback,
      extensions: <ThemeExtension<dynamic>>[colors, styles],
      textTheme: TextTheme(
        headlineMedium: styles.title,
        headlineSmall: styles.heading,
        titleMedium: styles.bodyStrong,
        bodyLarge: styles.bodyStrong,
        bodyMedium: styles.body,
        bodySmall: styles.caption,
        labelLarge: styles.button,
      ),
      dividerTheme: DividerThemeData(
        color: colors.border,
        thickness: AppSpacing.borderWidth,
        space: 0,
      ),
      cardTheme: CardThemeData(
        color: colors.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.card),
          side: BorderSide(color: colors.border, width: AppSpacing.borderWidth),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: colors.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.card),
          side: BorderSide(color: colors.border, width: AppSpacing.borderWidth),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colors.surface,
        elevation: 0,
        modalBarrierColor: colors.scrim,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppRadii.sheet),
          ),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: colors.soldBg,
        contentTextStyle: styles.body.copyWith(color: colors.soldFg),
        actionTextColor: colors.soldFg,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.control),
        ),
      ),
    );
  }
}

/// Convenience theme getters on [BuildContext].
extension AppThemeContext on BuildContext {
  AppColors get colors =>
      Theme.of(this).extension<AppColors>() ?? AppColors.light;

  AppTextStyles get textStyles =>
      Theme.of(this).extension<AppTextStyles>() ??
      AppTextStyles.fromColors(colors);
}
