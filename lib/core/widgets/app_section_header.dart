import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'app_button.dart';

/// Section header matching `.sec-h` in `design/*.html`.
class AppSectionHeader extends StatelessWidget {
  const AppSectionHeader({
    super.key,
    required this.title,
    this.actionLabel,
    this.onActionTap,
    this.padding = EdgeInsets.zero,
  });

  final String title;
  final String? actionLabel;
  final VoidCallback? onActionTap;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final styles = context.textStyles;

    return Container(
      constraints: const BoxConstraints(minHeight: AppSpacing.touchTarget),
      padding: padding,
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: styles.bodyStrong,
            ),
          ),
          if (actionLabel != null && onActionTap != null)
            AppButton(
              label: actionLabel!,
              variant: AppButtonVariant.text,
              onPressed: onActionTap,
            ),
        ],
      ),
    );
  }
}
