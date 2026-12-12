import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../theme/app_theme.dart';
import 'app_card.dart';
import 'app_chip.dart';
import 'app_icon.dart';

/// Collapsible accordion section card matching `.sect` in `batch 3`.
class AppCollapsibleSection extends StatelessWidget {
  const AppCollapsibleSection({
    super.key,
    required this.title,
    required this.expanded,
    required this.onToggle,
    required this.child,
    this.errorCount = 0,
  });

  final String title;
  final bool expanded;
  final VoidCallback onToggle;
  final Widget child;
  final int errorCount;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;
    final l10n = context.l10n;

    return AppCard(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          InkWell(
            onTap: onToggle,
            child: Container(
              constraints: const BoxConstraints(
                minHeight: AppSpacing.listItemMinHeight,
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.screenMargin,
                vertical: AppSpacing.unit,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: styles.bodyStrong.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  if (errorCount > 0) ...[
                    AppStatusChip(
                      label: l10n.galleryErrorBadge(errorCount),
                      tone: AppChipTone.error,
                    ),
                    const SizedBox(width: AppSpacing.unit),
                  ],
                  AnimatedRotation(
                    turns: expanded ? -0.25 : 0.25,
                    duration: AppDurations.motion,
                    child: AppIcon(
                      AppIconType.chevronRight,
                      size: AppSpacing.iconGrid,
                      color: colors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (expanded) ...[
            Divider(height: AppSpacing.borderWidth, color: colors.border),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenMargin,
                AppSpacing.screenMargin,
                AppSpacing.screenMargin,
                AppSpacing.unit,
              ),
              child: child,
            ),
          ],
        ],
      ),
    );
  }
}
