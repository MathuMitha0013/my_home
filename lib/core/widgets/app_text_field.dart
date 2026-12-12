import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../theme/app_theme.dart';
import 'app_icon.dart';

/// Text input field matching `.field` and `.inp-w` in `MY HOME design system.html`.
class AppTextField extends StatefulWidget {
  const AppTextField({
    super.key,
    this.controller,
    this.initialValue,
    this.label,
    this.requiredField = false,
    this.hintText,
    this.helperText,
    this.errorText,
    this.prefixText,
    this.suffixText,
    this.prefixIcon,
    this.suffixWidget,
    this.enabled = true,
    this.readOnly = false,
    this.obscureText = false,
    this.forceFocused = false,
    this.maxLines = 1,
    this.maxLength,
    this.keyboardType,
    this.inputFormatters,
    this.textInputAction,
    this.onChanged,
    this.onTap,
  });

  final TextEditingController? controller;
  final String? initialValue;
  final String? label;
  final bool requiredField;
  final String? hintText;
  final String? helperText;
  final String? errorText;
  final String? prefixText;
  final String? suffixText;
  final AppIconType? prefixIcon;
  final Widget? suffixWidget;
  final bool enabled;
  final bool readOnly;
  final bool obscureText;
  final bool forceFocused;
  final int maxLines;
  final int? maxLength;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  late final FocusNode _focusNode;
  TextEditingController? _internalController;
  bool _hasFocus = false;

  TextEditingController get _effectiveController =>
      widget.controller ?? (_internalController ??= TextEditingController(text: widget.initialValue));

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode()..addListener(_handleFocusChange);
    if (widget.controller == null) {
      _internalController = TextEditingController(text: widget.initialValue);
    }
  }

  @override
  void didUpdateWidget(covariant AppTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller == null &&
        widget.initialValue != oldWidget.initialValue &&
        _internalController != null &&
        _internalController!.text != widget.initialValue) {
      _internalController!.text = widget.initialValue ?? '';
    }
  }

  void _handleFocusChange() {
    if (mounted) {
      setState(() => _hasFocus = _focusNode.hasFocus);
    }
  }

  @override
  void dispose() {
    _focusNode
      ..removeListener(_handleFocusChange)
      ..dispose();
    _internalController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;
    final hasError = widget.errorText != null && widget.errorText!.isNotEmpty;
    final isFocused = widget.enabled && (widget.forceFocused || _hasFocus);

    final Color borderColor;
    if (hasError) {
      borderColor = colors.error;
    } else if (isFocused) {
      borderColor = colors.primary;
    } else {
      borderColor = colors.border;
    }

    final Color bgColor = widget.enabled ? colors.surface : colors.neutralTint;
    final Color textColor = widget.enabled ? colors.text : colors.disabled;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.label != null) ...[
          Text.rich(
            TextSpan(
              text: widget.label!,
              style: styles.body.copyWith(fontWeight: FontWeight.w500),
              children: widget.requiredField
                  ? [
                      TextSpan(
                        text: ' *',
                        style: styles.body.copyWith(
                          fontWeight: FontWeight.w500,
                          color: colors.error,
                        ),
                      ),
                    ]
                  : null,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
        ],
        AnimatedContainer(
          duration: AppDurations.motion,
          constraints: const BoxConstraints(minHeight: AppSpacing.touchTarget),
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.cardGap,
            vertical: widget.maxLines > 1 ? AppSpacing.unit : 0,
          ),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(AppRadii.control),
            border: Border.all(
              color: borderColor,
              width: AppSpacing.borderWidth,
            ),
            boxShadow: isFocused
                ? <BoxShadow>[
                    BoxShadow(
                      color: colors.primaryTint,
                      spreadRadius: AppSpacing.focusRingWidth,
                    ),
                  ]
                : AppShadows.none,
          ),
          child: Row(
            crossAxisAlignment: widget.maxLines > 1
                ? CrossAxisAlignment.start
                : CrossAxisAlignment.center,
            children: [
              if (widget.prefixIcon != null) ...[
                AppIcon(
                  widget.prefixIcon!,
                  size: AppSpacing.iconSmall,
                  color: colors.textSecondary,
                ),
                const SizedBox(width: AppSpacing.unit),
              ],
              if (widget.prefixText != null) ...[
                Text(
                  widget.prefixText!,
                  style: styles.bodyStrong.copyWith(
                    fontWeight: FontWeight.w400,
                    color: colors.textSecondary,
                  ),
                ),
                const SizedBox(width: AppSpacing.unit),
              ],
              Expanded(
                child: TextField(
                  controller: _effectiveController,
                  focusNode: _focusNode,
                  enabled: widget.enabled,
                  readOnly: widget.readOnly,
                  obscureText: widget.obscureText,
                  maxLines: widget.obscureText ? 1 : widget.maxLines,
                  maxLength: widget.maxLength,
                  keyboardType: widget.keyboardType,
                  inputFormatters: widget.inputFormatters,
                  textInputAction: widget.textInputAction,
                  onChanged: widget.onChanged,
                  onTap: widget.onTap,
                  style: styles.bodyStrong.copyWith(
                    fontWeight: FontWeight.w400,
                    color: textColor,
                  ),
                  decoration: InputDecoration(
                    isDense: true,
                    counterText: '',
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    disabledBorder: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      vertical: widget.maxLines > 1 ? AppSpacing.xs : AppSpacing.cardGap,
                    ),
                    hintText: widget.hintText,
                    hintStyle: styles.bodyStrong.copyWith(
                      fontWeight: FontWeight.w400,
                      color: colors.disabled,
                    ),
                  ),
                ),
              ),
              if (widget.suffixText != null) ...[
                const SizedBox(width: AppSpacing.unit),
                Text(
                  widget.suffixText!,
                  style: styles.body.copyWith(color: colors.textSecondary),
                ),
              ],
              if (widget.suffixWidget != null) ...[
                const SizedBox(width: AppSpacing.unit),
                widget.suffixWidget!,
              ],
            ],
          ),
        ),
        if (hasError) ...[
          const SizedBox(height: AppSpacing.xs),
          Text(
            widget.errorText!,
            style: styles.caption.copyWith(color: colors.error),
          ),
        ] else if (widget.helperText != null && widget.helperText!.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.xs),
          Text(
            widget.helperText!,
            style: styles.caption,
          ),
        ],
      ],
    );
  }
}
