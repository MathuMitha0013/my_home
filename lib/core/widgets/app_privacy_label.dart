import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'app_icon.dart';

/// Privacy indicator matching `.priv` / `.prv` in `design/*.html`.
class AppPrivacyLabel extends StatelessWidget {
  const AppPrivacyLabel({
    super.key,
    required this.text,
    this.title,
    this.compact = false,
  });

  final String text;
  final String? title;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;

    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: compact ? AppSpacing.xs : AppSpacing.unit,
      runSpacing: AppSpacing.xs,
      children: [
        AppIcon(
          AppIconType.lock,
          size: compact ? AppSpacing.iconInline : AppSpacing.iconSmall,
          color: colors.textSecondary,
        ),
        if (title != null)
          Text(
            title!,
            style: styles.body.copyWith(color: colors.text),
          ),
        Text(
          text,
          style: styles.caption,
        ),
      ],
    );
  }
}
