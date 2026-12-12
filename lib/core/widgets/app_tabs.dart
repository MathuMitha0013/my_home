import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// Scrollable underline tabs matching `.tabs` and `.tab` in `MY HOME design system.html`.
class AppTabs extends StatelessWidget {
  const AppTabs({
    super.key,
    required this.labels,
    required this.selectedIndex,
    required this.onChanged,
  });

  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;

    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: colors.border,
            width: AppSpacing.borderWidth,
          ),
        ),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: List.generate(labels.length, (index) {
            final selected = index == selectedIndex;
            return Semantics(
              selected: selected,
              button: true,
              child: InkWell(
                onTap: () => onChanged(index),
                child: Container(
                  constraints: const BoxConstraints(
                    minHeight: AppSpacing.touchTarget,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.screenMargin,
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: AppSpacing.cardGap,
                        ),
                        child: Text(
                          labels[index],
                          style: styles.body.copyWith(
                            fontWeight: FontWeight.w500,
                            color: selected ? colors.primary : colors.textSecondary,
                          ),
                        ),
                      ),
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        child: TweenAnimationBuilder<double>(
                          tween: Tween<double>(end: selected ? 1.0 : 0.0),
                          duration: AppDurations.motion,
                          builder: (context, value, child) => Transform.scale(
                            scaleX: value,
                            scaleY: 1.0,
                            child: child,
                          ),
                          child: Container(
                            height: AppSpacing.tabIndicatorHeight,
                            color: colors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
