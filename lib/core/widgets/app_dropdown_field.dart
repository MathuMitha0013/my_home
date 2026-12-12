import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'app_icon.dart';

/// Select dropdown field matching `select.inp` inside `.inp-w` in `design/*.html`.
class AppDropdownField<T> extends StatelessWidget {
  const AppDropdownField({
    super.key,
    required this.value,
    required this.items,
    required this.onChanged,
    this.label,
    this.requiredField = false,
    this.hintText,
    this.helperText,
    this.errorText,
    this.enabled = true,
  });

  final T? value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?>? onChanged;
  final String? label;
  final bool requiredField;
  final String? hintText;
  final String? helperText;
  final String? errorText;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;
    final hasError = errorText != null && errorText!.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (label != null) ...[
          Text.rich(
            TextSpan(
              text: label!,
              style: styles.body.copyWith(fontWeight: FontWeight.w500),
              children: requiredField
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
        Container(
          constraints: const BoxConstraints(minHeight: AppSpacing.touchTarget),
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.cardGap),
          decoration: BoxDecoration(
            color: enabled ? colors.surface : colors.neutralTint,
            borderRadius: BorderRadius.circular(AppRadii.control),
            border: Border.all(
              color: hasError ? colors.error : colors.border,
              width: AppSpacing.borderWidth,
            ),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<T>(
              value: value,
              items: items,
              onChanged: enabled ? onChanged : null,
              isExpanded: true,
              dropdownColor: colors.surface,
              borderRadius: BorderRadius.circular(AppRadii.control),
              style: styles.bodyStrong.copyWith(
                fontWeight: FontWeight.w400,
                color: enabled ? colors.text : colors.disabled,
              ),
              hint: hintText != null
                  ? Text(
                      hintText!,
                      style: styles.bodyStrong.copyWith(
                        fontWeight: FontWeight.w400,
                        color: colors.disabled,
                      ),
                    )
                  : null,
              icon: Transform.rotate(
                angle: math.pi / 2,
                child: AppIcon(
                  AppIconType.chevronRight,
                  size: AppSpacing.iconSmall,
                  color: colors.textSecondary,
                ),
              ),
            ),
          ),
        ),
        if (hasError) ...[
          const SizedBox(height: AppSpacing.xs),
          Text(
            errorText!,
            style: styles.caption.copyWith(color: colors.error),
          ),
        ] else if (helperText != null && helperText!.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.xs),
          Text(
            helperText!,
            style: styles.caption,
          ),
        ],
      ],
    );
  }
}
