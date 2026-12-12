import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// Semantic tone for status and badge chips matching `.c-av`, `.c-rs`, `.c-sd`, `.c-rt`, `.c-hd`, and error badges.
enum AppChipTone {
  success,
  warning,
  sold,
  primary,
  neutral,
  error,
}

/// Non-interactive status/counter badge matching `.chip` in `design/*.html`.
class AppStatusChip extends StatelessWidget {
  const AppStatusChip({
    super.key,
    required this.label,
    required this.tone,
    this.minHeight = AppSpacing.chipMinHeight,
  });

  final String label;
  final AppChipTone tone;
  final double minHeight;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;

    final (Color bg, Color fg) = switch (tone) {
      AppChipTone.success => (colors.successTint, colors.success),
      AppChipTone.warning => (colors.warningTint, colors.warning),
      AppChipTone.sold => (colors.soldBg, colors.soldFg),
      AppChipTone.primary => (colors.primaryTint, colors.primary),
      AppChipTone.neutral => (colors.neutralTint, colors.textSecondary),
      AppChipTone.error => (colors.errorTint, colors.error),
    };

    return Container(
      constraints: BoxConstraints(minHeight: minHeight),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.unit,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppRadii.chip),
      ),
      child: Text(
        label,
        style: styles.caption.copyWith(
          color: fg,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

/// Interactive filter/facility chip matching `.chip-f` in `design/*.html`.
class AppFilterChip extends StatelessWidget {
  const AppFilterChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;

    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadii.chip),
          child: AnimatedContainer(
            duration: AppDurations.motion,
            constraints: const BoxConstraints(
              minHeight: AppSpacing.filterChipMinHeight,
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.cardGap,
              vertical: AppSpacing.unit,
            ),
            decoration: BoxDecoration(
              color: selected ? colors.primaryTint : colors.surface,
              borderRadius: BorderRadius.circular(AppRadii.chip),
              border: Border.all(
                color: selected ? colors.primary : colors.border,
                width: AppSpacing.borderWidth,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: styles.body.copyWith(
                    color: selected ? colors.primary : colors.text,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
