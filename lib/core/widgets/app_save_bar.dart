import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'app_button.dart';
import 'app_icon.dart';

/// Sticky bottom save bar with auto-saved indicator matching `.savebar` in `design/*.html`.
class AppSaveBar extends StatelessWidget {
  const AppSaveBar({
    super.key,
    required this.statusText,
    required this.saveLabel,
    required this.onSave,
    this.isSaving = false,
  });

  final String statusText;
  final String saveLabel;
  final VoidCallback? onSave;
  final bool isSaving;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.screenMargin,
        vertical: AppSpacing.cardGap,
      ),
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border(
          top: BorderSide(
            color: colors.border,
            width: AppSpacing.borderWidth,
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppIcon(
                  AppIconType.check,
                  size: AppSpacing.iconAuto,
                  color: colors.success,
                ),
                const SizedBox(width: AppSpacing.xs),
                Flexible(
                  child: Text(
                    statusText,
                    style: styles.caption.copyWith(color: colors.success),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.cardGap),
          AppButton(
            label: saveLabel,
            variant: AppButtonVariant.primary,
            isLoading: isSaving,
            onPressed: onSave,
          ),
        ],
      ),
    );
  }
}
