import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'app_icon.dart';

/// Option item for [AppSegmentedControl].
@immutable
class AppSegmentOption<T> {
  const AppSegmentOption({
    required this.value,
    required this.label,
    this.icon,
  });

  final T value;
  final String label;
  final AppIconType? icon;
}

/// Segmented control matching `.seg` in `MY HOME design system.html`.
class AppSegmentedControl<T> extends StatelessWidget {
  const AppSegmentedControl({
    super.key,
    required this.options,
    required this.selectedValue,
    required this.onChanged,
  });

  final List<AppSegmentOption<T>> options;
  final T selectedValue;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.xxs),
      decoration: BoxDecoration(
        color: colors.neutralTint,
        borderRadius: BorderRadius.circular(AppRadii.control),
        border: Border.all(
          color: colors.border,
          width: AppSpacing.borderWidth,
        ),
      ),
      child: Wrap(
        spacing: AppSpacing.xxs,
        runSpacing: AppSpacing.xxs,
        children: options.map((option) {
          final selected = option.value == selectedValue;
          final fg = selected ? colors.text : colors.textSecondary;

          return Semantics(
            button: true,
            selected: selected,
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => onChanged(option.value),
                borderRadius: BorderRadius.circular(AppRadii.chip),
                child: AnimatedContainer(
                  duration: AppDurations.motion,
                  constraints: const BoxConstraints(
                    minHeight: AppSpacing.segmentedItemHeight,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.cardGap + AppSpacing.xxs,
                    vertical: AppSpacing.unit,
                  ),
                  decoration: BoxDecoration(
                    color: selected ? colors.surface : Colors.transparent,
                    borderRadius: BorderRadius.circular(AppRadii.chip),
                    boxShadow: selected ? AppShadows.forCard(colors) : AppShadows.none,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (option.icon != null) ...[
                        AppIcon(
                          option.icon!,
                          size: AppSpacing.iconSmall,
                          color: fg,
                        ),
                        const SizedBox(width: AppSpacing.sm),
                      ],
                      Text(
                        option.label,
                        style: styles.body.copyWith(
                          color: fg,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
