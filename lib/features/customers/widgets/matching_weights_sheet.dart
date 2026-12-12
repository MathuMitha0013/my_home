import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../../domain/entities/contact.dart';
import '../providers/contact_providers.dart';

/// Shows the adjustable matching weights sheet (`wsheet` in Batch 5 HTML).
Future<void> showMatchingWeightsSheet(
  BuildContext context,
  WidgetRef ref,
  MatchingWeights initial,
) {
  final l10n = context.l10n;
  var draft = initial;

  return showAppBottomSheet<void>(
    context: context,
    title: l10n.weightsSheetTitle,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setSheetState) {
        final colors = ctx.colors;
        final styles = ctx.textStyles;

        Widget sliderRow({
          required String label,
          required int rawValue,
          required ValueChanged<int> onChanged,
        }) {
          final pct = draft.total <= 0 ? 0 : draft.normalizedPercent(rawValue);
          return Padding(
            padding: const EdgeInsets.only(top: AppSpacing.unit),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(label, style: styles.body),
                    Text(
                      '$pct%',
                      style: styles.body.copyWith(fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
                SliderTheme(
                  data: SliderTheme.of(ctx).copyWith(
                    activeTrackColor: colors.primary,
                    inactiveTrackColor: colors.neutralTint,
                    thumbColor: colors.primary,
                  ),
                  child: Slider(
                    value: rawValue.toDouble().clamp(0, 100),
                    min: 0,
                    max: 100,
                    divisions: 20,
                    onChanged: (v) =>
                        setSheetState(() => onChanged(v.round())),
                  ),
                ),
              ],
            ),
          );
        }

        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.weightsSheetSubtitle, style: styles.caption),
            sliderRow(
              label: l10n.weightsLabelCategory,
              rawValue: draft.category,
              onChanged: (v) => draft = draft.copyWith(category: v),
            ),
            sliderRow(
              label: l10n.weightsLabelBudget,
              rawValue: draft.budget,
              onChanged: (v) => draft = draft.copyWith(budget: v),
            ),
            sliderRow(
              label: l10n.weightsLabelLocation,
              rawValue: draft.location,
              onChanged: (v) => draft = draft.copyWith(location: v),
            ),
            sliderRow(
              label: l10n.weightsLabelSize,
              rawValue: draft.size,
              onChanged: (v) => draft = draft.copyWith(size: v),
            ),
            const SizedBox(height: AppSpacing.unit),
            Wrap(
              spacing: AppSpacing.unit,
              runSpacing: AppSpacing.unit,
              children: [
                AppButton(
                  label: l10n.weightsSave,
                  onPressed: () async {
                    if (!draft.isValid) {
                      showAppSnackBar(
                        context: context,
                        message: l10n.weightsErrorZero,
                        actionLabel: l10n.actionDismiss,
                      );
                      return;
                    }
                    await ref.read(saveMatchingWeightsUseCaseProvider)(draft);
                    if (ctx.mounted) Navigator.of(ctx).pop();
                    if (context.mounted) {
                      showAppSnackBar(
                        context: context,
                        message: l10n.weightsSaved,
                        actionLabel: l10n.actionDismiss,
                      );
                    }
                  },
                ),
                AppButton(
                  label: l10n.weightsReset,
                  variant: AppButtonVariant.text,
                  onPressed: () =>
                      setSheetState(() => draft = MatchingWeights.defaults),
                ),
              ],
            ),
          ],
        );
      },
    ),
  );
}
