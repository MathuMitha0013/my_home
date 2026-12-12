import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../../domain/entities/pdf_report.dart';
import '../../../domain/services/pdf_privacy_policy.dart';
import '../../properties/utils/property_formatters.dart';
import 'pdf_a4_preview.dart';

/// Shows the Batch 7 pre-share privacy & confirmation bottom sheet.
Future<bool?> showPdfShareSheet(
  BuildContext context, {
  required PdfReportConfig config,
  required String fileName,
  required List<String> includedFieldLabels,
  required List<String> excludedPrivateLabels,
}) {
  final l10n = context.l10n;
  const policy = PdfPrivacyPolicy();
  final safeConfig = policy.sanitizeConfig(config);
  final isInternal = safeConfig.type == PdfReportType.internal;
  final photoLimit = PdfReportConfig.photoLimitFor(safeConfig.type);
  final photoCount = safeConfig.selectedPhotoIndices.length;
  final pages = PdfA4Preview.pageCountFor(safeConfig.type);
  final dateStr = PropertyFormatters.formatDate(DateTime.now().toUtc());

  final summaryParts = <String>[
    includedFieldLabels.join(', '),
    if (photoLimit > 0) '$photoCount ${photoCount == 1 ? 'photo' : 'photos'}',
  ];

  var acknowledged = !isInternal;

  return showAppBottomSheet<bool>(
    context: context,
    title: l10n.actionShareReport,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setSheetState) {
        final colors = ctx.colors;
        final styles = ctx.textStyles;

        return SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
            AppListItem(
              leadingIcon: AppIconType.document,
              title: fileName,
              subtitle:
                  '${l10n.pdfPagesCount(pages)} · ${l10n.pdfGeneratedOn(dateStr)}',
              showChevron: false,
              showBottomBorder: false,
            ),
            const SizedBox(height: AppSpacing.unit),
            Text(l10n.pdfShareThisIncludes, style: styles.bodyStrong),
            const SizedBox(height: AppSpacing.xs),
            Text(
              '${summaryParts.join('. ')}.',
              style: styles.body.copyWith(color: colors.textSecondary),
            ),
            const SizedBox(height: AppSpacing.cardGap),
            if (isInternal) ...[
              Container(
                padding: const EdgeInsets.all(AppSpacing.cardGap),
                decoration: BoxDecoration(
                  color: colors.warningTint,
                  borderRadius: BorderRadius.circular(AppRadii.card),
                  border: Border.all(
                    color: colors.warning,
                    width: AppSpacing.borderWidth,
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppIcon(
                      AppIconType.alertCircle,
                      size: AppSpacing.iconGrid,
                      color: colors.warning,
                    ),
                    const SizedBox(width: AppSpacing.cardGap),
                    Expanded(
                      child: Text(
                        l10n.pdfShareInternalWarn,
                        style: styles.body,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.unit),
              InkWell(
                onTap: () => setSheetState(() => acknowledged = !acknowledged),
                borderRadius: BorderRadius.circular(AppRadii.chip),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.unit),
                  child: Row(
                    children: [
                      AnimatedContainer(
                        duration: AppDurations.motion,
                        width: AppSpacing.checkboxSize,
                        height: AppSpacing.checkboxSize,
                        decoration: BoxDecoration(
                          color: acknowledged ? colors.primary : colors.surface,
                          borderRadius:
                              BorderRadius.circular(AppRadii.checkbox),
                          border: Border.all(
                            color:
                                acknowledged ? colors.primary : colors.border,
                            width: AppSpacing.checkboxBorderWidth,
                          ),
                        ),
                        child: acknowledged
                            ? Center(
                                child: AppIcon(
                                  AppIconType.check,
                                  size: AppSpacing.iconAuto,
                                  color: colors.onPrimary,
                                  strokeWidth: AppSpacing.checkboxStroke,
                                ),
                              )
                            : null,
                      ),
                      const SizedBox(width: AppSpacing.cardGap),
                      Expanded(
                        child: Text(
                          l10n.pdfShareInternalAck,
                          style: styles.body,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ] else ...[
              Text(l10n.pdfShareNotIncluded, style: styles.bodyStrong),
              const SizedBox(height: AppSpacing.xs),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppIcon(
                    AppIconType.lock,
                    size: AppSpacing.iconSmall,
                    color: colors.textSecondary,
                  ),
                  const SizedBox(width: AppSpacing.unit),
                  Expanded(
                    child: Text(
                      l10n.pdfSharePrivateExcluded(
                        excludedPrivateLabels.join(', '),
                      ),
                      style: styles.body.copyWith(color: colors.textSecondary),
                    ),
                  ),
                ],
              ),
            ],
            const SizedBox(height: AppSpacing.cardGap),
            Text(l10n.pdfShareDisclaimer, style: styles.caption),
            const SizedBox(height: AppSpacing.screenMargin),
            Row(
              children: [
                Expanded(
                  child: AppButton(
                    label: l10n.actionCancel,
                    variant: AppButtonVariant.secondary,
                    onPressed: () => Navigator.of(ctx).pop(false),
                  ),
                ),
                const SizedBox(width: AppSpacing.unit),
                Expanded(
                  flex: 2,
                  child: AppButton(
                    label: l10n.pdfShareChooseApp,
                    onPressed: acknowledged
                        ? () => Navigator.of(ctx).pop(true)
                        : null,
                  ),
                ),
              ],
            ),
          ],
        ),
        );
      },
    ),
  );
}
