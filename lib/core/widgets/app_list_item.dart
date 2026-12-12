import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'app_icon.dart';

/// List row matching `.li` in `MY HOME design system.html`.
class AppListItem extends StatelessWidget {
  const AppListItem({
    super.key,
    required this.title,
    this.subtitle,
    this.leadingIcon,
    this.leadingWidget,
    this.trailing,
    this.showChevron = true,
    this.showBottomBorder = true,
    this.onTap,
    this.titleColor,
  });

  final String title;
  final String? subtitle;
  final AppIconType? leadingIcon;
  final Widget? leadingWidget;
  final Widget? trailing;
  final bool showChevron;
  final bool showBottomBorder;
  final VoidCallback? onTap;
  final Color? titleColor;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;

    final row = Container(
      constraints: const BoxConstraints(minHeight: AppSpacing.listItemMinHeight),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.cardGap,
        vertical: AppSpacing.unit,
      ),
      decoration: showBottomBorder
          ? BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: colors.border,
                  width: AppSpacing.borderWidth,
                ),
              ),
            )
          : null,
      child: Row(
        children: [
          if (leadingWidget != null) ...[
            leadingWidget!,
            const SizedBox(width: AppSpacing.cardGap),
          ] else if (leadingIcon != null) ...[
            Container(
              width: AppSpacing.listIconBoxSize,
              height: AppSpacing.listIconBoxSize,
              decoration: BoxDecoration(
                color: colors.neutralTint,
                borderRadius: BorderRadius.circular(AppRadii.control),
              ),
              child: Center(
                child: AppIcon(
                  leadingIcon!,
                  size: AppSpacing.iconGrid,
                  color: colors.textSecondary,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.cardGap),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: styles.bodyStrong.copyWith(
                    color: titleColor ?? colors.text,
                  ),
                ),
                if (subtitle != null && subtitle!.isNotEmpty)
                  Text(subtitle!, style: styles.caption),
              ],
            ),
          ),
          if (trailing != null) ...[
            const SizedBox(width: AppSpacing.cardGap),
            trailing!,
          ] else if (showChevron) ...[
            const SizedBox(width: AppSpacing.cardGap),
            AppIcon(
              AppIconType.chevronRight,
              size: AppSpacing.iconSmall,
              color: colors.textSecondary,
            ),
          ],
        ],
      ),
    );

    if (onTap == null) return row;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        hoverColor: colors.primaryTint,
        highlightColor: colors.primaryTint,
        child: row,
      ),
    );
  }
}
