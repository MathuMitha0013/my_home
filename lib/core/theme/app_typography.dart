import 'package:material_ui/material_ui.dart';

import 'app_tokens.dart';

/// Typography scale defined in `docs/design_tokens.json`.
///
/// Uses native Android system sans-serif (`Roboto` / `Noto Sans` / `Noto Sans Tamil`)
/// with tabular figures across all numbers for crisp rendering at mobile DPI.
@immutable
class AppTextStyles extends ThemeExtension<AppTextStyles> {
  const AppTextStyles({
    required this.title,
    required this.heading,
    required this.bodyStrong,
    required this.body,
    required this.caption,
    required this.button,
    required this.price,
  });

  final TextStyle title;
  final TextStyle heading;
  final TextStyle bodyStrong;
  final TextStyle body;
  final TextStyle caption;
  final TextStyle button;
  final TextStyle price;

  static const List<String> fontFamilyFallback = <String>[
    'Noto Sans',
    'Noto Sans Tamil',
    'sans-serif',
  ];

  static const List<FontFeature> tabularFeatures = <FontFeature>[
    FontFeature.tabularFigures(),
  ];

  factory AppTextStyles.fromColors(AppColors colors) {
    return AppTextStyles(
      title: TextStyle(
        fontFamilyFallback: fontFamilyFallback,
        fontSize: 26,
        height: 34 / 26,
        fontWeight: FontWeight.w600,
        color: colors.text,
        fontFeatures: tabularFeatures,
      ),
      heading: TextStyle(
        fontFamilyFallback: fontFamilyFallback,
        fontSize: 22,
        height: 30 / 22,
        fontWeight: FontWeight.w600,
        color: colors.text,
        fontFeatures: tabularFeatures,
      ),
      bodyStrong: TextStyle(
        fontFamilyFallback: fontFamilyFallback,
        fontSize: 17,
        height: 24 / 17,
        fontWeight: FontWeight.w600,
        color: colors.text,
        fontFeatures: tabularFeatures,
      ),
      body: TextStyle(
        fontFamilyFallback: fontFamilyFallback,
        fontSize: 15,
        height: 22 / 15,
        fontWeight: FontWeight.w400,
        color: colors.text,
        fontFeatures: tabularFeatures,
      ),
      caption: TextStyle(
        fontFamilyFallback: fontFamilyFallback,
        fontSize: 13,
        height: 18 / 13,
        fontWeight: FontWeight.w500,
        color: colors.textSecondary,
        fontFeatures: tabularFeatures,
      ),
      button: TextStyle(
        fontFamilyFallback: fontFamilyFallback,
        fontSize: 15,
        height: 22 / 15,
        fontWeight: FontWeight.w600,
        color: colors.text,
        fontFeatures: tabularFeatures,
      ),
      price: TextStyle(
        fontFamilyFallback: fontFamilyFallback,
        fontSize: 21,
        height: 28 / 21,
        fontWeight: FontWeight.w600,
        color: colors.text,
        fontFeatures: tabularFeatures,
      ),
    );
  }

  @override
  AppTextStyles copyWith({
    TextStyle? title,
    TextStyle? heading,
    TextStyle? bodyStrong,
    TextStyle? body,
    TextStyle? caption,
    TextStyle? button,
    TextStyle? price,
  }) {
    return AppTextStyles(
      title: title ?? this.title,
      heading: heading ?? this.heading,
      bodyStrong: bodyStrong ?? this.bodyStrong,
      body: body ?? this.body,
      caption: caption ?? this.caption,
      button: button ?? this.button,
      price: price ?? this.price,
    );
  }

  @override
  AppTextStyles lerp(covariant ThemeExtension<AppTextStyles>? other, double t) {
    if (other is! AppTextStyles) return this;
    return AppTextStyles(
      title: TextStyle.lerp(title, other.title, t)!,
      heading: TextStyle.lerp(heading, other.heading, t)!,
      bodyStrong: TextStyle.lerp(bodyStrong, other.bodyStrong, t)!,
      body: TextStyle.lerp(body, other.body, t)!,
      caption: TextStyle.lerp(caption, other.caption, t)!,
      button: TextStyle.lerp(button, other.button, t)!,
      price: TextStyle.lerp(price, other.price, t)!,
    );
  }
}
