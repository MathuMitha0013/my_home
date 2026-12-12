import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'app_button.dart';
import 'app_card.dart';
import 'app_icon.dart';

/// Shimmer placeholder block matching `.sk` in `MY HOME design system.html`.
class AppSkeletonBox extends StatefulWidget {
  const AppSkeletonBox({
    super.key,
    required this.height,
    this.width,
    this.borderRadius = AppRadii.skeleton,
  });

  final double height;
  final double? width;
  final double borderRadius;

  @override
  State<AppSkeletonBox> createState() => _AppSkeletonBoxState();
}

class _AppSkeletonBoxState extends State<AppSkeletonBox>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: AppDurations.shimmer,
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    if (reduceMotion) {
      return Container(
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          color: colors.neutralTint,
          borderRadius: BorderRadius.circular(widget.borderRadius),
        ),
      );
    }

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final offset = -1.0 + (_controller.value * 2.0);
        return Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.borderRadius),
            gradient: LinearGradient(
              begin: Alignment(offset - 1.0, 0),
              end: Alignment(offset + 1.0, 0),
              colors: [
                colors.neutralTint,
                colors.border,
                colors.neutralTint,
              ],
            ),
          ),
        );
      },
    );
  }
}

/// Skeleton row matching the list loading state in `MY HOME design system.html`.
class AppListItemSkeleton extends StatelessWidget {
  const AppListItemSkeleton({
    super.key,
    this.showBottomBorder = true,
  });

  final bool showBottomBorder;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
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
      child: const Row(
        children: [
          AppSkeletonBox(
            width: AppSpacing.listIconBoxSize,
            height: AppSpacing.listIconBoxSize,
          ),
          SizedBox(width: AppSpacing.cardGap),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                FractionallySizedBox(
                  widthFactor: 0.7,
                  child: AppSkeletonBox(height: 14),
                ),
                SizedBox(height: AppSpacing.sm),
                FractionallySizedBox(
                  widthFactor: 0.45,
                  child: AppSkeletonBox(height: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Skeleton property card matching the card loading state in `batch 1` & `batch 2`.
class AppPropertyCardSkeleton extends StatelessWidget {
  const AppPropertyCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppCard(
      padding: EdgeInsets.all(AppSpacing.cardGap),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppSkeletonBox(
            width: AppSpacing.compactPhotoWidth,
            height: AppSpacing.compactPhotoMinHeight,
            borderRadius: AppRadii.chip,
          ),
          SizedBox(width: AppSpacing.cardGap),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FractionallySizedBox(
                  widthFactor: 0.4,
                  child: AppSkeletonBox(height: 12),
                ),
                SizedBox(height: AppSpacing.unit),
                FractionallySizedBox(
                  widthFactor: 0.8,
                  child: AppSkeletonBox(height: 16),
                ),
                SizedBox(height: AppSpacing.unit),
                FractionallySizedBox(
                  widthFactor: 0.6,
                  child: AppSkeletonBox(height: 24),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Empty state block matching `.empty` in `design/*.html`.
class AppEmptyState extends StatelessWidget {
  const AppEmptyState({
    super.key,
    required this.icon,
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  final AppIconType icon;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;

    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: AppSpacing.section,
        horizontal: AppSpacing.screenMargin,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          AppIcon(
            icon,
            size: AppSpacing.iconEmpty,
            color: colors.disabled,
          ),
          const SizedBox(height: AppSpacing.cardGap),
          Text(
            message,
            style: styles.body.copyWith(color: colors.textSecondary),
          ),
          if (actionLabel != null && onAction != null) ...[
            const SizedBox(height: AppSpacing.cardGap),
            AppButton(
              label: actionLabel!,
              variant: AppButtonVariant.primary,
              onPressed: onAction,
            ),
          ],
        ],
      ),
    );
  }
}

/// Error state block matching the error state in `design/*.html`.
class AppErrorState extends StatelessWidget {
  const AppErrorState({
    super.key,
    required this.message,
    this.retryLabel,
    this.onRetry,
  });

  final String message;
  final String? retryLabel;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;

    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: AppSpacing.section,
        horizontal: AppSpacing.screenMargin,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          AppIcon(
            AppIconType.alertCircle,
            size: AppSpacing.iconEmpty,
            color: colors.error,
          ),
          const SizedBox(height: AppSpacing.cardGap),
          Text(
            message,
            style: styles.body.copyWith(color: colors.textSecondary),
          ),
          if (retryLabel != null && onRetry != null) ...[
            const SizedBox(height: AppSpacing.cardGap),
            AppButton(
              label: retryLabel!,
              variant: AppButtonVariant.secondary,
              leadingIcon: AppIconType.refresh,
              onPressed: onRetry,
            ),
          ],
        ],
      ),
    );
  }
}
