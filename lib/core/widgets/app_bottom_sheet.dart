import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// Modal bottom sheet container matching `.sheet` and `.grab` in `design/*.html`.
class AppBottomSheetContainer extends StatelessWidget {
  const AppBottomSheetContainer({
    super.key,
    required this.child,
    this.title,
  });

  final Widget child;
  final String? title;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;

    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppRadii.sheet),
        ),
        border: Border(
          top: BorderSide(color: colors.border, width: AppSpacing.borderWidth),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.screenMargin,
            AppSpacing.unit,
            AppSpacing.screenMargin,
            AppSpacing.screenMargin,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: AppSpacing.grabHandleWidth,
                  height: AppSpacing.grabHandleHeight,
                  decoration: BoxDecoration(
                    color: colors.border,
                    borderRadius: BorderRadius.circular(AppRadii.grabHandle),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.cardGap),
              if (title != null) ...[
                Text(title!, style: styles.bodyStrong),
                const SizedBox(height: AppSpacing.unit),
              ],
              Flexible(
                child: SingleChildScrollView(
                  child: child,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Displays a design-system modal bottom sheet with drag handle and scrim.
Future<T?> showAppBottomSheet<T>({
  required BuildContext context,
  String? title,
  required WidgetBuilder builder,
}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: context.colors.scrim,
    builder: (ctx) => AppBottomSheetContainer(
      title: title,
      child: builder(ctx),
    ),
  );
}
