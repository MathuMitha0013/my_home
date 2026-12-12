import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'app_icon.dart';

/// Button variants matching `.btn-p`, `.btn-s`, `.btn-t`, `.btn-d` in `design/*.html`.
enum AppButtonVariant {
  primary,
  secondary,
  text,
  destructive,
}

/// Design-system button supporting wrapping 2-line labels, loading spinner, and pressed/disabled states.
class AppButton extends StatefulWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.isLoading = false,
    this.forcePressed = false,
    this.leadingIcon,
    this.expanded = false,
    this.minHeight = AppSpacing.touchTarget,
    this.underlineText = false,
    this.foregroundOverride,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final bool isLoading;
  final bool forcePressed;
  final AppIconType? leadingIcon;
  final bool expanded;
  final double minHeight;
  final bool underlineText;
  final Color? foregroundOverride;

  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton> {
  bool _isPressed = false;

  bool get _enabled => widget.onPressed != null && !widget.isLoading;
  bool get _pressed => widget.forcePressed || _isPressed;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;

    final Color bgColor;
    final Color borderColor;
    final Color fgColor;

    if (!_enabled && !widget.isLoading) {
      bgColor = widget.variant == AppButtonVariant.text
          ? Colors.transparent
          : colors.neutralTint;
      borderColor = Colors.transparent;
      fgColor = colors.disabled;
    } else {
      switch (widget.variant) {
        case AppButtonVariant.primary:
          bgColor = _pressed ? colors.primaryPressed : colors.primary;
          borderColor = Colors.transparent;
          fgColor = widget.foregroundOverride ?? colors.onPrimary;
        case AppButtonVariant.secondary:
          bgColor = _pressed ? colors.primaryTint : colors.surface;
          borderColor = _pressed ? colors.primary : colors.border;
          fgColor = widget.foregroundOverride ?? colors.primary;
        case AppButtonVariant.text:
          bgColor = _pressed ? colors.primaryTint : Colors.transparent;
          borderColor = Colors.transparent;
          fgColor = widget.foregroundOverride ?? colors.primary;
        case AppButtonVariant.destructive:
          bgColor = _pressed
              ? Color.lerp(colors.error, Colors.black, 0.12)!
              : colors.error;
          borderColor = Colors.transparent;
          fgColor = widget.foregroundOverride ?? colors.onError;
      }
    }

    final horizontalPadding = widget.variant == AppButtonVariant.text
        ? AppSpacing.unit
        : AppSpacing.screenMargin;

    final child = AnimatedContainer(
      duration: AppDurations.motion,
      constraints: BoxConstraints(
        minHeight: widget.minHeight,
        minWidth: widget.expanded ? double.infinity : 0,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: AppSpacing.cardGap,
      ),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(AppRadii.control),
        border: Border.all(color: borderColor, width: AppSpacing.borderWidth),
      ),
      child: Row(
        mainAxisSize: widget.expanded ? MainAxisSize.max : MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (widget.isLoading) ...[
            SizedBox(
              width: AppSpacing.spinnerSize,
              height: AppSpacing.spinnerSize,
              child: CircularProgressIndicator(
                strokeWidth: AppSpacing.checkboxBorderWidth,
                valueColor: AlwaysStoppedAnimation<Color>(fgColor),
              ),
            ),
            const SizedBox(width: AppSpacing.unit),
          ] else if (widget.leadingIcon != null) ...[
            AppIcon(
              widget.leadingIcon!,
              size: AppSpacing.iconSmall,
              color: fgColor,
            ),
            const SizedBox(width: AppSpacing.unit),
          ],
          Flexible(
            child: Text(
              widget.label,
              maxLines: 2,
              softWrap: true,
              textAlign: TextAlign.center,
              style: styles.button.copyWith(
                color: fgColor,
                decoration: widget.underlineText
                    ? TextDecoration.underline
                    : TextDecoration.none,
                decorationColor: fgColor,
              ),
            ),
          ),
        ],
      ),
    );

    return Semantics(
      button: true,
      enabled: _enabled,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: _enabled ? widget.onPressed : null,
          onHighlightChanged: (v) {
            if (_enabled && mounted) {
              setState(() => _isPressed = v);
            }
          },
          borderRadius: BorderRadius.circular(AppRadii.control),
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          child: child,
        ),
      ),
    );
  }
}

/// 48x48 icon button matching `.ib` in `design/*.html`.
class AppIconButton extends StatelessWidget {
  const AppIconButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.isActive = false,
    this.iconColor,
    this.fillColor,
  });

  final AppIconType icon;
  final String tooltip;
  final VoidCallback? onPressed;
  final bool isActive;
  final Color? iconColor;
  final Color? fillColor;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final resolvedColor = iconColor ??
        (isActive ? colors.primary : colors.text);

    return Semantics(
      button: true,
      label: tooltip,
      child: Tooltip(
        message: tooltip,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onPressed,
            borderRadius: BorderRadius.circular(AppRadii.control),
            hoverColor: colors.primaryTint,
            highlightColor: colors.primaryTint,
            child: SizedBox(
              width: AppSpacing.touchTarget,
              height: AppSpacing.touchTarget,
              child: Center(
                child: AppIcon(
                  icon,
                  size: AppSpacing.iconGrid,
                  color: resolvedColor,
                  fillColor: fillColor,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
