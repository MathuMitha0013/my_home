import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// Base card matching `.card` in `MY HOME design system.html`.
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding,
    this.onTap,
    this.selected = false,
    this.withShadow = true,
    this.clipBehavior = Clip.antiAlias,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;
  final bool selected;
  final bool withShadow;
  final Clip clipBehavior;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final shadows = selected
        ? <BoxShadow>[
            BoxShadow(
              color: colors.primary,
              spreadRadius: AppSpacing.borderWidth,
            ),
          ]
        : (withShadow ? AppShadows.forCard(colors) : AppShadows.none);

    final content = padding != null
        ? Padding(padding: padding!, child: child)
        : child;

    return AnimatedContainer(
      duration: AppDurations.motion,
      clipBehavior: clipBehavior,
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppRadii.card),
        border: Border.all(
          color: selected ? colors.primary : colors.border,
          width: AppSpacing.borderWidth,
        ),
        boxShadow: shadows,
      ),
      child: onTap != null
          ? Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: onTap,
                borderRadius: BorderRadius.circular(AppRadii.card),
                highlightColor: colors.primaryTint.withValues(alpha: 0.4),
                child: content,
              ),
            )
          : content,
    );
  }
}
