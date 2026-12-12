import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../../domain/entities/contact.dart';
import '../providers/contact_providers.dart';

/// Shows the adjustable matching weights, mandatory criteria, and tolerance sheet.
Future<void> showMatchingWeightsSheet(
  BuildContext context,
  WidgetRef ref,
  MatchingWeights initial, {
  String? customerId,
}) {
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
            padding: const EdgeInsets.only(top: AppSpacing.xs),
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

        return ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(ctx).height * 0.72,
          ),
          child: SingleChildScrollView(
            child: Column(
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
                sliderRow(
                  label: l10n.weightsLabelFacing,
                  rawValue: draft.facing,
                  onChanged: (v) => draft = draft.copyWith(facing: v),
                ),
                sliderRow(
                  label: l10n.weightsLabelBankLoan,
                  rawValue: draft.bankLoan,
                  onChanged: (v) => draft = draft.copyWith(bankLoan: v),
                ),
                sliderRow(
                  label: l10n.weightsLabelAdditional,
                  rawValue: draft.additionalRequirements,
                  onChanged: (v) =>
                      draft = draft.copyWith(additionalRequirements: v),
                ),
                const SizedBox(height: AppSpacing.unit),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(l10n.weightsBudgetTolerance, style: styles.body),
                    Text(
                      '+${draft.budgetTolerancePercent}%',
                      style: styles.bodyStrong,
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
                    value: draft.budgetTolerancePercent.toDouble().clamp(0, 30),
                    min: 0,
                    max: 30,
                    divisions: 6,
                    onChanged: (v) => setSheetState(
                      () => draft = draft.copyWith(
                        budgetTolerancePercent: v.round(),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(l10n.weightsMandatoryTitle, style: styles.caption),
                const SizedBox(height: AppSpacing.xs),
                Wrap(
                  spacing: AppSpacing.xs,
                  runSpacing: AppSpacing.xs,
                  children: [
                    FilterChip(
                      label: Text(l10n.weightsLabelCategory),
                      selected: draft.mandatoryCategory,
                      onSelected: (v) => setSheetState(
                        () => draft = draft.copyWith(mandatoryCategory: v),
                      ),
                    ),
                    FilterChip(
                      label: Text(l10n.contactFieldMaxBudget),
                      selected: draft.mandatoryBudgetMax,
                      onSelected: (v) => setSheetState(
                        () => draft = draft.copyWith(mandatoryBudgetMax: v),
                      ),
                    ),
                    FilterChip(
                      label: Text(l10n.formFieldDistrict),
                      selected: draft.mandatoryDistrict,
                      onSelected: (v) => setSheetState(
                        () => draft = draft.copyWith(mandatoryDistrict: v),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.cardGap),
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
                        if (customerId != null) {
                          await ref.read(
                            saveCustomerMatchingWeightsUseCaseProvider,
                          )(customerId, draft);
                        } else {
                          await ref.read(saveMatchingWeightsUseCaseProvider)(
                            draft,
                          );
                        }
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
                    if (customerId != null)
                      AppButton(
                        label: l10n.weightsUseGlobalDefault,
                        variant: AppButtonVariant.text,
                        onPressed: () async {
                          await ref.read(
                            saveCustomerMatchingWeightsUseCaseProvider,
                          )(customerId, null);
                          if (ctx.mounted) Navigator.of(ctx).pop();
                          if (context.mounted) {
                            showAppSnackBar(
                              context: context,
                              message: l10n.weightsSaved,
                              actionLabel: l10n.actionDismiss,
                            );
                          }
                        },
                      )
                    else
                      AppButton(
                        label: l10n.weightsReset,
                        variant: AppButtonVariant.text,
                        onPressed: () => setSheetState(
                          () => draft = MatchingWeights.defaults,
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    ),
  );
}
