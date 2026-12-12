import 'package:material_ui/material_ui.dart';

/// Semantic colors defined in `docs/design_tokens.json` and `design/*.html`.
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.isDark,
    required this.bg,
    required this.surface,
    required this.border,
    required this.primary,
    required this.primaryPressed,
    required this.primaryTint,
    required this.onPrimary,
    required this.text,
    required this.textSecondary,
    required this.disabled,
    required this.success,
    required this.successTint,
    required this.warning,
    required this.warningTint,
    required this.error,
    required this.errorTint,
    required this.onError,
    required this.neutralTint,
    required this.soldBg,
    required this.soldFg,
    required this.placeholder,
    required this.placeholderLine,
    required this.scrim,
  });

  final bool isDark;
  final Color bg;
  final Color surface;
  final Color border;
  final Color primary;
  final Color primaryPressed;
  final Color primaryTint;
  final Color onPrimary;
  final Color text;
  final Color textSecondary;
  final Color disabled;
  final Color success;
  final Color successTint;
  final Color warning;
  final Color warningTint;
  final Color error;
  final Color errorTint;
  final Color onError;
  final Color neutralTint;
  final Color soldBg;
  final Color soldFg;
  final Color placeholder;
  final Color placeholderLine;
  final Color scrim;

  static const AppColors light = AppColors(
    isDark: false,
    bg: Color(0xFFF5F7FA),
    surface: Color(0xFFFFFFFF),
    border: Color(0xFFE3E8EF),
    primary: Color(0xFF1B4DB1),
    primaryPressed: Color(0xFF153C8C),
    primaryTint: Color(0xFFE8EFFB),
    onPrimary: Color(0xFFFFFFFF),
    text: Color(0xFF0F2342),
    textSecondary: Color(0xFF47576E),
    disabled: Color(0xFF9AA6B8),
    success: Color(0xFF1E8E5A),
    successTint: Color(0xFFE6F4EC),
    warning: Color(0xFFB7791F),
    warningTint: Color(0xFFFBF1DD),
    error: Color(0xFFC53030),
    errorTint: Color(0xFFFBE9E9),
    onError: Color(0xFFFFFFFF),
    neutralTint: Color(0xFFEDF0F5),
    soldBg: Color(0xFF0F2342),
    soldFg: Color(0xFFFFFFFF),
    placeholder: Color(0xFFE9EDF3),
    placeholderLine: Color(0xFFB8C2D1),
    scrim: Color(0x730F2342),
  );

  static const AppColors dark = AppColors(
    isDark: true,
    bg: Color(0xFF0E1013),
    surface: Color(0xFF171A1F),
    border: Color(0xFF2A2F37),
    primary: Color(0xFF5B8DEF),
    primaryPressed: Color(0xFF7BA3F5),
    primaryTint: Color(0xFF1B2740),
    onPrimary: Color(0xFF0E1013),
    text: Color(0xFFE9ECF1),
    textSecondary: Color(0xFFB0B8C4),
    disabled: Color(0xFF5E6672),
    success: Color(0xFF3DB27D),
    successTint: Color(0xFF12301F),
    warning: Color(0xFFE0A94A),
    warningTint: Color(0xFF33280F),
    error: Color(0xFFEF7B7B),
    errorTint: Color(0xFF3A1A1E),
    onError: Color(0xFF0E1013),
    neutralTint: Color(0xFF20242B),
    soldBg: Color(0xFFE9ECF1),
    soldFg: Color(0xFF0E1013),
    placeholder: Color(0xFF1D2127),
    placeholderLine: Color(0xFF3E4551),
    scrim: Color(0x99000000),
  );

  @override
  AppColors copyWith({
    bool? isDark,
    Color? bg,
    Color? surface,
    Color? border,
    Color? primary,
    Color? primaryPressed,
    Color? primaryTint,
    Color? onPrimary,
    Color? text,
    Color? textSecondary,
    Color? disabled,
    Color? success,
    Color? successTint,
    Color? warning,
    Color? warningTint,
    Color? error,
    Color? errorTint,
    Color? onError,
    Color? neutralTint,
    Color? soldBg,
    Color? soldFg,
    Color? placeholder,
    Color? placeholderLine,
    Color? scrim,
  }) {
    return AppColors(
      isDark: isDark ?? this.isDark,
      bg: bg ?? this.bg,
      surface: surface ?? this.surface,
      border: border ?? this.border,
      primary: primary ?? this.primary,
      primaryPressed: primaryPressed ?? this.primaryPressed,
      primaryTint: primaryTint ?? this.primaryTint,
      onPrimary: onPrimary ?? this.onPrimary,
      text: text ?? this.text,
      textSecondary: textSecondary ?? this.textSecondary,
      disabled: disabled ?? this.disabled,
      success: success ?? this.success,
      successTint: successTint ?? this.successTint,
      warning: warning ?? this.warning,
      warningTint: warningTint ?? this.warningTint,
      error: error ?? this.error,
      errorTint: errorTint ?? this.errorTint,
      onError: onError ?? this.onError,
      neutralTint: neutralTint ?? this.neutralTint,
      soldBg: soldBg ?? this.soldBg,
      soldFg: soldFg ?? this.soldFg,
      placeholder: placeholder ?? this.placeholder,
      placeholderLine: placeholderLine ?? this.placeholderLine,
      scrim: scrim ?? this.scrim,
    );
  }

  @override
  AppColors lerp(covariant ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      isDark: t < 0.5 ? isDark : other.isDark,
      bg: Color.lerp(bg, other.bg, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      border: Color.lerp(border, other.border, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      primaryPressed: Color.lerp(primaryPressed, other.primaryPressed, t)!,
      primaryTint: Color.lerp(primaryTint, other.primaryTint, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      text: Color.lerp(text, other.text, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      disabled: Color.lerp(disabled, other.disabled, t)!,
      success: Color.lerp(success, other.success, t)!,
      successTint: Color.lerp(successTint, other.successTint, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      warningTint: Color.lerp(warningTint, other.warningTint, t)!,
      error: Color.lerp(error, other.error, t)!,
      errorTint: Color.lerp(errorTint, other.errorTint, t)!,
      onError: Color.lerp(onError, other.onError, t)!,
      neutralTint: Color.lerp(neutralTint, other.neutralTint, t)!,
      soldBg: Color.lerp(soldBg, other.soldBg, t)!,
      soldFg: Color.lerp(soldFg, other.soldFg, t)!,
      placeholder: Color.lerp(placeholder, other.placeholder, t)!,
      placeholderLine: Color.lerp(placeholderLine, other.placeholderLine, t)!,
      scrim: Color.lerp(scrim, other.scrim, t)!,
    );
  }
}

/// Spacing, sizing, and stroke tokens from `docs/design_tokens.json` and HTML specs.
abstract final class AppSpacing {
  static const double xxs = 2;
  static const double xs = 4;
  static const double sm = 6;
  static const double unit = 8;
  static const double cardGap = 12;
  static const double screenMargin = 16;
  static const double section = 24;
  static const double touchTarget = 48;

  static const double chipMinHeight = 24;
  static const double filterChipMinHeight = 40;
  static const double segmentedItemHeight = 40;
  static const double listItemMinHeight = 56;
  static const double topBarHeight = 56;
  static const double navAddSize = 52;
  static const double listIconBoxSize = 40;
  static const double starButtonSize = 40;
  static const double checkboxSize = 24;
  static const double grabHandleWidth = 36;
  static const double grabHandleHeight = 4;
  static const double focusRingWidth = 3;
  static const double tabIndicatorHeight = 2;
  static const double borderWidth = 1;
  static const double checkboxBorderWidth = 2;

  static const double photoThumbWidth = 96;
  static const double photoThumbMinHeight = 112;
  static const double compactPhotoWidth = 88;
  static const double compactPhotoMinHeight = 104;
  static const double gridPhotoMinHeight = 96;
  static const double videoThumbWidth = 88;
  static const double videoThumbHeight = 56;
  static const double playOverlaySize = 56;
  static const double progressBarHeight = 6;
  static const double mediaAspectRatio = 16 / 9;
  static const double detailAvatarSize = 48;
  static const double matchRingSize = 52;
  static const double matchRingStroke = 4;
  static const double searchPhotoWidth = 80;
  static const double searchPhotoHeight = 104;
  static const double compareLabelColWidth = 104;
  static const double compareValueColWidth = 152;
  static const double comparePhotoHeight = 72;
  static const double filterBadgeSize = 18;
  static const double stepBarHeight = 4;
  static const double pdfPaperAspectRatio = 210 / 297;
  static const double pdfBrandDotSize = 20;
  static const double pdfRadioSize = 20;
  static const double scheduleDayWidth = 52;
  static const double scheduleDayHeight = 64;
  static const double scheduleDayDot = 5;
  static const double swipeActionWidth = 76;
  static const double reminderRowMinHeight = 64;
  static const double reminderCheckCircle = 24;
  static const double ratingStarLarge = 32;
  static const double brokerageProgressHeight = 8;
  static const double avatarSize = 48;
  static const double switchWidth = 48;
  static const double switchHeight = 28;
  static const double switchThumbSize = 20;
  static const double storageBarHeight = 12;
  static const double legendDotSize = 10;
  static const double pinDotSize = 16;
  static const double pinDotGap = 16;
  static const double pinPadKeyMinHeight = 56;
  static const double brandPreviewLineWidth = 2;

  static const double iconInline = 14;
  static const double iconAuto = 16;
  static const double iconSmall = 20;
  static const double iconGrid = 24;
  static const double iconEmpty = 32;
  static const double iconPlaceholder = 40;
  static const double iconMediaLarge = 48;
  static const double iconViewerSlide = 96;
  static const double iconStroke = 1.75;
  static const double checkboxStroke = 2.5;
  static const double placeholderStroke = 1.5;
  static const double spinnerSize = 16;
}

/// Dark-surface color tokens for the Batch 4 full-screen photo viewer and video player.
abstract final class AppMediaColors {
  static const Color bg = Color(0xFF0B0F16);
  static const Color fg = Color(0xFFFFFFFF);
  static const Color line = Color(0x47FFFFFF);
  static const Color errorText = Color(0xFFF5A3A3);
  static const Color placeholder = Color(0xFF1C2430);
  static const Color icon = Color(0xFF4A5668);
  static const Color overlayBg = Color(0x990B0F16);
  static const Color hoverBg = Color(0x1AFFFFFF);
}

/// Fixed white-paper color tokens for Batch 7 A4 PDF previews in both themes.
abstract final class AppPdfPaperColors {
  static const Color paper = Color(0xFFFFFFFF);
  static const Color ink = Color(0xFF0F2342);
  static const Color inkSecondary = Color(0xFF5B6B82);
  static const Color line = Color(0xFFE3E8EF);
  static const Color brandBand = Color(0xFF1B4DB1);
  static const Color placeholder = Color(0xFFE9EDF3);
  static const Color placeholderLine = Color(0xFFB8C2D1);
  static const Color warningBand = Color(0xFFC53030);
}

/// Border radius tokens from `docs/design_tokens.json`.
abstract final class AppRadii {
  static const double grabHandle = 2;
  static const double checkbox = 6;
  static const double skeleton = 6;
  static const double chip = 8;
  static const double control = 10;
  static const double card = 12;
  static const double sheet = 16;
  static const double logo = 16;
}

/// Motion duration tokens from `docs/design_tokens.json` and CSS specs.
abstract final class AppDurations {
  static const Duration motion = Duration(milliseconds: 180);
  static const Duration spinner = Duration(milliseconds: 800);
  static const Duration shimmer = Duration(milliseconds: 1400);
  static const Duration snackbar = Duration(milliseconds: 2600);
}

/// Shadow tokens from `docs/design_tokens.json`.
abstract final class AppShadows {
  static const List<BoxShadow> cardLight = <BoxShadow>[
    BoxShadow(
      color: Color(0x0F0F2342),
      offset: Offset(0, 1),
      blurRadius: 2,
    ),
  ];

  static const List<BoxShadow> none = <BoxShadow>[];

  static List<BoxShadow> forCard(AppColors colors) =>
      colors.isDark ? none : cardLight;
}
