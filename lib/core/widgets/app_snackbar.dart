import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'app_button.dart';

/// Displays a design-system snackbar matching `.snack` in `design/*.html`.
void showAppSnackBar({
  required BuildContext context,
  required String message,
  String? actionLabel,
  VoidCallback? onAction,
}) {
  final colors = context.colors;
  final styles = context.textStyles;
  final messenger = ScaffoldMessenger.of(context);

  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        duration: AppDurations.snackbar,
        backgroundColor: colors.soldBg,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(AppSpacing.screenMargin),
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.screenMargin,
          AppSpacing.xs,
          AppSpacing.xs,
          AppSpacing.xs,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.control),
        ),
        content: Row(
          children: [
            Expanded(
              child: Text(
                message,
                style: styles.body.copyWith(color: colors.soldFg),
              ),
            ),
            if (actionLabel != null)
              AppButton(
                label: actionLabel,
                variant: AppButtonVariant.text,
                underlineText: true,
                foregroundOverride: colors.soldFg,
                onPressed: () {
                  messenger.hideCurrentSnackBar();
                  onAction?.call();
                },
              ),
          ],
        ),
      ),
    );
}
