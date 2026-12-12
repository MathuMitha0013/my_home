import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/l10n.dart';
import '../../core/router/app_routes.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/money_formatter.dart';
import '../../core/widgets/widgets.dart';
import '../../domain/entities/property.dart';
import '../../domain/services/property_search_service.dart';
import '../media/providers/media_providers.dart';
import '../media/widgets/media_sheets.dart';
import '../properties/utils/property_formatters.dart';
import '../search/providers/search_providers.dart';

/// Side-by-side 2–5 property comparison screen matching `#v-c` in Batch 6 HTML.
class CompareScreen extends ConsumerStatefulWidget {
  const CompareScreen({super.key});

  @override
  ConsumerState<CompareScreen> createState() => _CompareScreenState();
}

class _CompareScreenState extends ConsumerState<CompareScreen> {
  final ScrollController _headerHorizCtrl = ScrollController();
  final ScrollController _bodyHorizCtrl = ScrollController();
  final ScrollController _labelsVertCtrl = ScrollController();
  final ScrollController _bodyVertCtrl = ScrollController();

  bool _syncingHoriz = false;
  bool _syncingVert = false;
  bool _differencesOnly = false;

  @override
  void initState() {
    super.initState();
    _headerHorizCtrl.addListener(() {
      if (_syncingHoriz) return;
      _syncingHoriz = true;
      if (_bodyHorizCtrl.hasClients) {
        _bodyHorizCtrl.jumpTo(_headerHorizCtrl.offset);
      }
      _syncingHoriz = false;
    });
    _bodyHorizCtrl.addListener(() {
      if (_syncingHoriz) return;
      _syncingHoriz = true;
      if (_headerHorizCtrl.hasClients) {
        _headerHorizCtrl.jumpTo(_bodyHorizCtrl.offset);
      }
      _syncingHoriz = false;
    });
    _labelsVertCtrl.addListener(() {
      if (_syncingVert) return;
      _syncingVert = true;
      if (_bodyVertCtrl.hasClients) {
        _bodyVertCtrl.jumpTo(_labelsVertCtrl.offset);
      }
      _syncingVert = false;
    });
    _bodyVertCtrl.addListener(() {
      if (_syncingVert) return;
      _syncingVert = true;
      if (_labelsVertCtrl.hasClients) {
        _labelsVertCtrl.jumpTo(_bodyVertCtrl.offset);
      }
      _syncingVert = false;
    });
  }

  @override
  void dispose() {
    _headerHorizCtrl.dispose();
    _bodyHorizCtrl.dispose();
    _labelsVertCtrl.dispose();
    _bodyVertCtrl.dispose();
    super.dispose();
  }

  void _removeProperty(PropertyEntity item, int currentCount) {
    if (currentCount <= PropertySearchService.minCompareCount) {
      showAppSnackBar(
        context: context,
        message: context.l10n.searchCompareMinMsg,
        actionLabel: context.l10n.actionDismiss,
      );
      return;
    }
    ref.read(compareSelectionProvider.notifier).remove(item.id);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = context.l10n;
    final items = ref.watch(comparedPropertiesProvider);
    final metrics = PropertyComparisonMetrics.compute(items);

    return Scaffold(
      backgroundColor: colors.bg,
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              title: l10n.compareTitleCount(items.length),
              subtitle: l10n.compareBestSubtitle,
              leadingIcon: AppIconType.back,
              leadingTooltip: l10n.actionBack,
              onLeadingPressed: () => context.pop(),
            ),
            if (items.length >= 2)
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  0,
                  AppSpacing.screenMargin,
                  AppSpacing.unit,
                ),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: AppFilterChip(
                    label: l10n.compareDifferencesOnly,
                    selected: _differencesOnly,
                    onTap: () =>
                        setState(() => _differencesOnly = !_differencesOnly),
                  ),
                ),
              ),
            Expanded(
              child: items.isEmpty
                  ? Padding(
                      padding: const EdgeInsets.all(AppSpacing.screenMargin),
                      child: AppCard(
                        child: AppEmptyState(
                          icon: AppIconType.building,
                          message: l10n.searchCompareMinMsg,
                        ),
                      ),
                    )
                  : _buildTable(context, metrics),
            ),
            Container(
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
                  if (items.length < PropertySearchService.maxCompareCount) ...[
                    AppButton(
                      label: l10n.compareAddAnother,
                      variant: AppButtonVariant.secondary,
                      onPressed: () => context.pop(),
                    ),
                    const SizedBox(width: AppSpacing.unit),
                  ],
                  Expanded(
                    child: AppButton(
                      label: l10n.compareExportPdf,
                      leadingIcon: AppIconType.document,
                      expanded: true,
                      onPressed: () => context.push(
                        AppRoutes.pdfWizard(type: 'compare'),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTable(BuildContext context, PropertyComparisonMetrics metrics) {
    final colors = context.colors;
    final styles = context.textStyles;
    final l10n = context.l10n;
    final items = metrics.items;
    final canRemove = items.length > PropertySearchService.minCompareCount;

    String roadSummary(PropertyEntity p) {
      final width = p.roadWidthFt.trim();
      final access = p.roadAccess.trim();
      final parts = <String>[
        if (width.isNotEmpty) '$width ${l10n.unitFtShort}',
        if (access.isNotEmpty) access,
      ];
      return parts.isEmpty ? '—' : parts.join(' · ');
    }

    String loanSummary(PropertyEntity p) {
      if (!p.bankLoanAvailable) return l10n.formNo;
      final bank = p.bankName.trim();
      return bank.isEmpty ? l10n.formYes : '${l10n.formYes} ($bank)';
    }

    final allRowDefs = <({
      String label,
      double height,
      bool isPhoto,
      String Function(int colIndex) valueKey,
      Widget Function(int colIndex) cellBuilder,
    })>[
      (
        label: l10n.compareRowPhoto,
        height: 98,
        isPhoto: true,
        valueKey: (i) => items[i].id,
        cellBuilder: (i) {
          final p = items[i];
          final bundle =
              ref.watch(propertyMediaBundleProvider(p.id)).asData?.value;
          final photos = bundle?.photos ?? const [];
          final cover = photos.isNotEmpty ? photos.first : null;
          final thumbPath = cover != null && !cover.isMissing
              ? (cover.thumbnailRelativePath.isNotEmpty
                  ? cover.thumbnailRelativePath
                  : cover.relativePath)
              : '';
          final placeholder = Container(
            height: AppSpacing.comparePhotoHeight,
            decoration: BoxDecoration(
              color: colors.placeholder,
              borderRadius: BorderRadius.circular(AppRadii.chip),
            ),
            child: Center(
              child: AppIcon(
                AppIconType.photoPlaceholder,
                size: AppSpacing.iconEmpty,
                color: colors.placeholderLine,
                strokeWidth: AppSpacing.placeholderStroke,
              ),
            ),
          );
          if (thumbPath.isEmpty) return placeholder;
          return ClipRRect(
            borderRadius: BorderRadius.circular(AppRadii.chip),
            child: SizedBox(
              height: AppSpacing.comparePhotoHeight,
              width: double.infinity,
              child: MediaLocalFileImage(
                relativePath: thumbPath,
                fallback: placeholder,
              ),
            ),
          );
        },
      ),
      (
        label: l10n.compareRowAskingPrice,
        height: 98,
        isPhoto: false,
        valueKey: (i) => items[i].askingPricePaise.toString(),
        cellBuilder: (i) {
          final p = items[i];
          final isBest = p.askingPricePaise == metrics.minPricePaise;
          return _BestAwareCell(
            text: MoneyFormatter.formatPaise(p.askingPricePaise),
            bold: true,
            isBest: isBest,
            bestTag: l10n.compareBestTag,
          );
        },
      ),
      (
        label: l10n.compareRowPricePerSqft,
        height: 98,
        isPhoto: false,
        valueKey: (i) => metrics.pricePerSqFtPaise[i].toString(),
        cellBuilder: (i) {
          final ps = metrics.pricePerSqFtPaise[i];
          final isBest = ps == metrics.minPricePerSqFtPaise;
          return _BestAwareCell(
            text: MoneyFormatter.formatFullPaise(ps),
            bold: true,
            isBest: isBest,
            bestTag: l10n.compareBestTag,
          );
        },
      ),
      (
        label: l10n.compareRowArea,
        height: 98,
        isPhoto: false,
        valueKey: (i) => items[i].effectiveAreaSqFtX100.toString(),
        cellBuilder: (i) {
          final p = items[i];
          final isBest = p.effectiveAreaSqFtX100 == metrics.maxAreaSqFtX100;
          return _BestAwareCell(
            text: PropertyFormatters.areaSummary(l10n, p),
            bold: true,
            isBest: isBest,
            bestTag: l10n.compareBestTag,
          );
        },
      ),
      (
        label: l10n.compareRowCategory,
        height: 74,
        isPhoto: false,
        valueKey: (i) => PropertyFormatters.categoryLabel(l10n, items[i].category),
        cellBuilder: (i) => Text(
          PropertyFormatters.categoryLabel(l10n, items[i].category),
          style: styles.body,
        ),
      ),
      (
        label: l10n.compareRowLocation,
        height: 80,
        isPhoto: false,
        valueKey: (i) => items[i].locationDisplay,
        cellBuilder: (i) => Text(
          items[i].locationDisplay,
          style: styles.body,
        ),
      ),
      (
        label: l10n.compareRowStatus,
        height: 58,
        isPhoto: false,
        valueKey: (i) => items[i].status.name,
        cellBuilder: (i) => Align(
          alignment: Alignment.centerLeft,
          child: AppStatusChip(
            label: PropertyFormatters.statusLabel(l10n, items[i].status),
            tone: PropertyFormatters.statusTone(items[i].status),
          ),
        ),
      ),
      (
        label: l10n.compareRowVerifiedDocs,
        height: 98,
        isPhoto: false,
        valueKey: (i) => metrics.verifiedDocsCount[i].toString(),
        cellBuilder: (i) {
          final count = metrics.verifiedDocsCount[i];
          final isBest = count == metrics.maxVerifiedDocs && count > 0;
          return _BestAwareCell(
            text: l10n.compareDocsOfEight(count),
            bold: true,
            isBest: isBest,
            bestTag: l10n.compareBestTag,
          );
        },
      ),
      (
        label: l10n.compareRowFacing,
        height: 56,
        isPhoto: false,
        valueKey: (i) => items[i].facing.name,
        cellBuilder: (i) => Text(
          PropertyFormatters.facingLabel(l10n, items[i].facing),
          style: styles.body,
        ),
      ),
      (
        label: l10n.compareRowRoadWidth,
        height: 64,
        isPhoto: false,
        valueKey: (i) => roadSummary(items[i]),
        cellBuilder: (i) => Text(
          roadSummary(items[i]),
          style: styles.body,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      (
        label: l10n.compareRowWater,
        height: 56,
        isPhoto: false,
        valueKey: (i) => metrics.waterAvailable[i].toString(),
        cellBuilder: (i) => Text(
          metrics.waterAvailable[i] ? l10n.formYes : l10n.formNo,
          style: styles.body,
        ),
      ),
      (
        label: l10n.compareRowElectricity,
        height: 56,
        isPhoto: false,
        valueKey: (i) => metrics.electricityAvailable[i].toString(),
        cellBuilder: (i) => Text(
          metrics.electricityAvailable[i] ? l10n.formYes : l10n.formNo,
          style: styles.body,
        ),
      ),
      (
        label: l10n.compareRowBankLoan,
        height: 64,
        isPhoto: false,
        valueKey: (i) => loanSummary(items[i]),
        cellBuilder: (i) => Text(
          loanSummary(items[i]),
          style: styles.body,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    ];

    final rowDefs = _differencesOnly
        ? allRowDefs.where((r) {
            if (r.isPhoto) return true;
            final vals = List.generate(items.length, r.valueKey);
            return PropertyComparisonMetrics.valuesDiffer(vals);
          }).toList(growable: false)
        : allRowDefs;

    const double headerHeight = 96;

    return Column(
      children: [
        Container(
          height: AppSpacing.borderWidth,
          color: colors.border,
        ),
        SizedBox(
          height: headerHeight,
          child: Row(
            children: [
              Container(
                width: AppSpacing.compareLabelColWidth,
                height: headerHeight,
                decoration: BoxDecoration(
                  color: colors.bg,
                  border: Border(
                    right: BorderSide(color: colors.border),
                    bottom: BorderSide(color: colors.border),
                  ),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  controller: _headerHorizCtrl,
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: items.map((p) {
                      return Container(
                        width: AppSpacing.compareValueColWidth,
                        height: headerHeight,
                        padding: const EdgeInsets.all(AppSpacing.cardGap),
                        decoration: BoxDecoration(
                          color: colors.surface,
                          border: Border(
                            right: BorderSide(color: colors.border),
                            bottom: BorderSide(color: colors.border),
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(p.code, style: styles.caption),
                                  const SizedBox(height: AppSpacing.xxs),
                                  Expanded(
                                    child: Text(
                                      p.name,
                                      style: styles.bodyStrong,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            InkWell(
                              onTap: () => _removeProperty(p, items.length),
                              borderRadius:
                                  BorderRadius.circular(AppRadii.chip),
                              child: Padding(
                                padding: const EdgeInsets.all(AppSpacing.xs),
                                child: AppIcon(
                                  AppIconType.close,
                                  size: AppSpacing.iconSmall,
                                  color: canRemove
                                      ? colors.textSecondary
                                      : colors.disabled,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: AppSpacing.compareLabelColWidth,
                child: SingleChildScrollView(
                  controller: _labelsVertCtrl,
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: Column(
                    children: rowDefs.map((row) {
                      return Container(
                        width: AppSpacing.compareLabelColWidth,
                        height: row.height,
                        padding: const EdgeInsets.all(AppSpacing.cardGap),
                        decoration: BoxDecoration(
                          color: colors.bg,
                          border: Border(
                            right: BorderSide(color: colors.border),
                            bottom: BorderSide(color: colors.border),
                          ),
                        ),
                        child: Text(
                          row.label,
                          style: styles.caption.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  controller: _bodyVertCtrl,
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: SingleChildScrollView(
                    controller: _bodyHorizCtrl,
                    scrollDirection: Axis.horizontal,
                    child: Column(
                      children: rowDefs.map((row) {
                        final rowDiffers = !row.isPhoto &&
                            PropertyComparisonMetrics.valuesDiffer(
                              List.generate(items.length, row.valueKey),
                            );
                        return Row(
                          children: List.generate(items.length, (colIndex) {
                            final p = items[colIndex];
                            final isBestAsking =
                                row.label == l10n.compareRowAskingPrice &&
                                p.askingPricePaise == metrics.minPricePaise;
                            final isBestPerSqFt =
                                row.label == l10n.compareRowPricePerSqft &&
                                metrics.pricePerSqFtPaise[colIndex] ==
                                    metrics.minPricePerSqFtPaise;
                            final isBestArea =
                                row.label == l10n.compareRowArea &&
                                p.effectiveAreaSqFtX100 ==
                                    metrics.maxAreaSqFtX100;
                            final isBestDocs =
                                row.label == l10n.compareRowVerifiedDocs &&
                                metrics.verifiedDocsCount[colIndex] ==
                                    metrics.maxVerifiedDocs &&
                                metrics.verifiedDocsCount[colIndex] > 0;
                            final isBest = isBestAsking ||
                                isBestPerSqFt ||
                                isBestArea ||
                                isBestDocs;

                            return Container(
                              width: AppSpacing.compareValueColWidth,
                              height: row.height,
                              padding: const EdgeInsets.all(AppSpacing.cardGap),
                              decoration: BoxDecoration(
                                color: isBest
                                    ? colors.successTint
                                    : (rowDiffers
                                        ? colors.warningTint
                                            .withValues(alpha: 0.35)
                                        : colors.surface),
                                border: Border(
                                  right: BorderSide(color: colors.border),
                                  bottom: BorderSide(color: colors.border),
                                ),
                              ),
                              child: row.cellBuilder(colIndex),
                            );
                          }),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _BestAwareCell extends StatelessWidget {
  const _BestAwareCell({
    required this.text,
    required this.bold,
    required this.isBest,
    required this.bestTag,
  });

  final String text;
  final bool bold;
  final bool isBest;
  final String bestTag;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          text,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: (bold ? styles.bodyStrong : styles.body).copyWith(
            color: isBest ? colors.success : colors.text,
          ),
        ),
        if (isBest) ...[
          const SizedBox(height: AppSpacing.xxs),
          Text(
            bestTag,
            style: styles.caption.copyWith(
              color: colors.success,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ],
    );
  }
}
