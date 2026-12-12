import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../theme/app_theme.dart';
import 'app_button.dart';
import 'app_icon.dart';

/// Masked private field with lock icon and Show/Hide toggle matching `MY HOME design system.html`.
class AppPrivateField extends StatefulWidget {
  const AppPrivateField({
    super.key,
    this.label,
    required this.maskedValue,
    required this.fullValue,
    this.helperText,
    this.initiallyVisible = false,
  });

  final String? label;
  final String maskedValue;
  final String fullValue;
  final String? helperText;
  final bool initiallyVisible;

  @override
  State<AppPrivateField> createState() => _AppPrivateFieldState();
}

class _AppPrivateFieldState extends State<AppPrivateField> {
  late bool _visible = widget.initiallyVisible;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.label != null) ...[
          Text(
            widget.label!,
            style: styles.body.copyWith(fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: AppSpacing.xs),
        ],
        Container(
          constraints: const BoxConstraints(minHeight: AppSpacing.touchTarget),
          padding: const EdgeInsets.only(
            left: AppSpacing.cardGap,
            right: AppSpacing.xs,
          ),
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(AppRadii.control),
            border: Border.all(
              color: colors.border,
              width: AppSpacing.borderWidth,
            ),
          ),
          child: Row(
            children: [
              AppIcon(
                AppIconType.lock,
                size: AppSpacing.iconSmall,
                color: colors.textSecondary,
              ),
              const SizedBox(width: AppSpacing.unit),
              Expanded(
                child: Text(
                  _visible ? widget.fullValue : widget.maskedValue,
                  style: styles.bodyStrong.copyWith(fontWeight: FontWeight.w400),
                ),
              ),
              AppButton(
                label: _visible ? l10n.actionHide : l10n.actionShow,
                variant: AppButtonVariant.text,
                minHeight: AppSpacing.filterChipMinHeight,
                onPressed: () => setState(() => _visible = !_visible),
              ),
            ],
          ),
        ),
        if (widget.helperText != null && widget.helperText!.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.xs),
          Text(widget.helperText!, style: styles.caption),
        ],
      ],
    );
  }
}
