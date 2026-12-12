import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/money_formatter.dart';
import '../../../core/widgets/widgets.dart';
import '../../../domain/entities/media.dart';
import '../../../domain/entities/pdf_report.dart';
import '../../../domain/entities/property.dart';
import '../../../domain/services/pdf_privacy_policy.dart';
import '../../media/widgets/media_sheets.dart';
import '../../properties/utils/property_formatters.dart';

/// White-paper A4 preview widget matching `.a4` in `MY HOME batch 7_ PDF wizard.html`.
class PdfA4Preview extends StatelessWidget {
  const PdfA4Preview({
    super.key,
    required this.config,
    required this.properties,
    required this.propertyPhotos,
    required this.pageIndex,
    this.agentName = 'Karthik',
    this.agentPhone = '98400 12345',
  });

  final PdfReportConfig config;
  final List<PropertyEntity> properties;
  final List<PropertyMediaItem> propertyPhotos;
  final int pageIndex;
  final String agentName;
  final String agentPhone;

  static int pageCountFor(PdfReportType type) {
    return switch (type) {
      PdfReportType.single || PdfReportType.internal => 2,
      PdfReportType.brochure || PdfReportType.compare => 1,
    };
  }

  @override
  Widget build(BuildContext context) {
    const policy = PdfPrivacyPolicy();
    final safe = policy.sanitizeConfig(config);
    final allowed = safe.selectedFields;
    final isInternal = safe.type == PdfReportType.internal;
    final l10n = context.l10n;
    final dateStr = PropertyFormatters.formatDate(DateTime.now().toUtc());
    final totalPages = pageCountFor(safe.type);
    final safePage = pageIndex.clamp(0, totalPages - 1);

    return AspectRatio(
      aspectRatio: AppSpacing.pdfPaperAspectRatio,
      child: Container(
        decoration: BoxDecoration(
          color: AppPdfPaperColors.paper,
          border: Border.all(
            color: AppPdfPaperColors.line,
            width: AppSpacing.borderWidth,
          ),
        ),
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
        child: switch (safe.type) {
          PdfReportType.compare => _buildComparePage(
              context,
              l10n: l10n,
              allowed: allowed,
              dateStr: dateStr,
            ),
          PdfReportType.brochure => _buildBrochurePage(
              context,
              l10n: l10n,
              allowed: allowed,
              selectedPhotos: safe.selectedPhotoIndices,
              dateStr: dateStr,
            ),
          PdfReportType.single || PdfReportType.internal => safePage == 0
              ? _buildCoverPage(
                  context,
                  l10n: l10n,
                  allowed: allowed,
                  isInternal: isInternal,
                  selectedPhotos: safe.selectedPhotoIndices,
                  dateStr: dateStr,
                  totalPages: totalPages,
                )
              : _buildDetailsPage(
                  context,
                  l10n: l10n,
                  allowed: allowed,
                  isInternal: isInternal,
                  dateStr: dateStr,
                  totalPages: totalPages,
                ),
        },
      ),
    );
  }

  Widget _buildPaperHeader(BuildContext context, String label, bool isInternal) {
    final styles = context.textStyles;
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (isInternal)
          Container(
            color: AppPdfPaperColors.warningBand,
            padding: const EdgeInsets.symmetric(vertical: 3),
            margin: const EdgeInsets.only(bottom: 8),
            alignment: Alignment.center,
            child: Text(
              l10n.pdfConfidentialBanner,
              style: styles.caption.copyWith(
                fontSize: 10,
                color: AppPdfPaperColors.paper,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.8,
              ),
            ),
          ),
        Container(
          padding: const EdgeInsets.only(bottom: 8),
          decoration: const BoxDecoration(
            border: Border(
              bottom: BorderSide(color: AppPdfPaperColors.brandBand, width: 2),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: AppSpacing.pdfBrandDotSize,
                    height: AppSpacing.pdfBrandDotSize,
                    decoration: BoxDecoration(
                      color: AppPdfPaperColors.brandBand,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    l10n.appName,
                    style: styles.caption.copyWith(
                      fontSize: 12,
                      color: AppPdfPaperColors.ink,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              Flexible(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: styles.caption.copyWith(
                    fontSize: 10,
                    color: AppPdfPaperColors.inkSecondary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPaperFooter(
    BuildContext context,
    int pageNum,
    int totalPages,
    String dateStr,
  ) {
    final l10n = context.l10n;
    final styles = context.textStyles;
    final footStyle = styles.caption.copyWith(
      fontSize: 9,
      color: AppPdfPaperColors.inkSecondary,
    );

    return Container(
      padding: const EdgeInsets.only(top: 6),
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(color: AppPdfPaperColors.line, width: 1),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              '${l10n.appName} · ${l10n.appTagline}',
              overflow: TextOverflow.ellipsis,
              style: footStyle,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '${l10n.pdfPageOf(pageNum, totalPages)} · ${l10n.pdfGeneratedOn(dateStr)}',
            style: footStyle,
          ),
        ],
      ),
    );
  }

  Widget _buildPhotoBox(List<int> selectedIndices, double height) {
    final fallback = Container(
      height: height,
      decoration: BoxDecoration(
        color: AppPdfPaperColors.placeholder,
        borderRadius: BorderRadius.circular(4),
      ),
      alignment: Alignment.center,
      child: const AppIcon(
        AppIconType.photoPlaceholder,
        size: 36,
        color: AppPdfPaperColors.placeholderLine,
        strokeWidth: 1.5,
      ),
    );

    if (selectedIndices.isEmpty) return const SizedBox.shrink();
    final idx = selectedIndices.first;
    if (idx >= 0 &&
        idx < propertyPhotos.length &&
        propertyPhotos[idx].relativePath.isNotEmpty) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: SizedBox(
          height: height,
          width: double.infinity,
          child: MediaLocalFileImage(
            relativePath: propertyPhotos[idx].relativePath,
            fallback: fallback,
          ),
        ),
      );
    }
    return fallback;
  }

  Widget _buildCoverPage(
    BuildContext context, {
    required AppLocalizations l10n,
    required Set<PdfFieldKey> allowed,
    required bool isInternal,
    required List<int> selectedPhotos,
    required String dateStr,
    required int totalPages,
  }) {
    if (properties.isEmpty) return const SizedBox.shrink();
    final p = properties.first;
    final styles = context.textStyles;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildPaperHeader(
          context,
          isInternal ? l10n.pdfHeaderInternal : l10n.pdfHeaderSingle,
          isInternal,
        ),
        const SizedBox(height: 12),
        Text(
          p.name,
          style: styles.heading.copyWith(
            fontSize: 18,
            color: AppPdfPaperColors.ink,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          allowed.contains(PdfFieldKey.location)
              ? '${p.locationDisplay} · ${p.code}'
              : p.code,
          style: styles.caption.copyWith(
            fontSize: 10,
            color: AppPdfPaperColors.inkSecondary,
          ),
        ),
        if (selectedPhotos.isNotEmpty) ...[
          const SizedBox(height: 10),
          _buildPhotoBox(selectedPhotos, 145),
        ],
        if (allowed.contains(PdfFieldKey.askingPrice)) ...[
          const SizedBox(height: 10),
          Text(
            l10n.detailAskingPrice,
            style: styles.caption.copyWith(
              fontSize: 10,
              color: AppPdfPaperColors.inkSecondary,
            ),
          ),
          Text(
            MoneyFormatter.formatPaise(p.askingPricePaise),
            style: styles.title.copyWith(
              fontSize: 20,
              color: AppPdfPaperColors.ink,
            ),
          ),
        ],
        if (allowed.contains(PdfFieldKey.unitPrice))
          Text(
            PropertyFormatters.unitPriceSummary(l10n, p),
            style: styles.caption.copyWith(
              fontSize: 10,
              color: AppPdfPaperColors.inkSecondary,
            ),
          ),
        if (allowed.contains(PdfFieldKey.area)) ...[
          const SizedBox(height: 8),
          Text(
            l10n.detailArea,
            style: styles.bodyStrong.copyWith(
              fontSize: 12,
              color: AppPdfPaperColors.ink,
            ),
          ),
          Text(
            PropertyFormatters.areaSummary(l10n, p),
            style: styles.caption.copyWith(
              fontSize: 10,
              color: AppPdfPaperColors.ink,
            ),
          ),
        ],
        const Spacer(),
        _buildPaperFooter(context, 1, totalPages, dateStr),
      ],
    );
  }

  Widget _buildDetailsPage(
    BuildContext context, {
    required AppLocalizations l10n,
    required Set<PdfFieldKey> allowed,
    required bool isInternal,
    required String dateStr,
    required int totalPages,
  }) {
    if (properties.isEmpty) return const SizedBox.shrink();
    final p = properties.first;
    final styles = context.textStyles;

    final rows = <(String, String)>[
      if (allowed.contains(PdfFieldKey.location))
        (l10n.pdfFieldLocation, p.locationDisplay),
      if (allowed.contains(PdfFieldKey.area))
        (l10n.detailArea, PropertyFormatters.areaSummary(l10n, p)),
      if (allowed.contains(PdfFieldKey.askingPrice))
        (l10n.detailAskingPrice, MoneyFormatter.formatPaise(p.askingPricePaise)),
      if (allowed.contains(PdfFieldKey.unitPrice))
        (l10n.pdfFieldPricePerUnit, PropertyFormatters.unitPriceSummary(l10n, p)),
      if (allowed.contains(PdfFieldKey.guidelineValue) &&
          p.guidelineValuePaise > 0)
        (
          l10n.pdfFieldGuidelineValue,
          MoneyFormatter.formatPaise(p.guidelineValuePaise),
        ),
      if (allowed.contains(PdfFieldKey.marketValue) && p.marketValuePaise > 0)
        (
          l10n.pdfFieldMarketValue,
          MoneyFormatter.formatPaise(p.marketValuePaise),
        ),
      if (allowed.contains(PdfFieldKey.bankLoan))
        (
          l10n.pdfFieldBankLoan,
          p.bankLoanAvailable ? l10n.formYes : l10n.formNo,
        ),
      if (allowed.contains(PdfFieldKey.facilities) && p.facilities.isNotEmpty)
        (l10n.formSectionFacilities, p.facilities.join(', ')),
      if (allowed.contains(PdfFieldKey.documents) && p.documents.isNotEmpty)
        (
          l10n.formSectionDocuments,
          p.documents.keys.take(3).join(' · '),
        ),
      if (allowed.contains(PdfFieldKey.mapLink) && p.mapLink.trim().isNotEmpty)
        (l10n.pdfFieldMapLink, p.mapLink.trim()),
      if (allowed.contains(PdfFieldKey.videoThumbnail))
        (l10n.pdfFieldVideoThumb, l10n.pdfVideoSeparateNote),
      if (allowed.contains(PdfFieldKey.description))
        (
          l10n.pdfFieldDescription,
          '${PropertyFormatters.categoryLabel(l10n, p.category)} · ${PropertyFormatters.facingLabel(l10n, p.facing)}',
        ),
    ];

    final privateRows = <(String, String)>[
      if (isInternal && allowed.contains(PdfFieldKey.ownerContact))
        (l10n.detailOwner, '${p.ownerName} · ${p.ownerPhone}'),
      if (isInternal &&
          allowed.contains(PdfFieldKey.negotiationPrice) &&
          p.negotiationPricePaise != null)
        (
          l10n.detailNegotiationPrice,
          MoneyFormatter.formatPaise(p.negotiationPricePaise!),
        ),
      if (isInternal && allowed.contains(PdfFieldKey.brokerage))
        (
          l10n.detailTabBrokerage,
          '${p.brokeragePercent}% · ${MoneyFormatter.formatPaise(p.expectedBrokeragePaise)}',
        ),
      if (isInternal && allowed.contains(PdfFieldKey.remarks))
        (
          l10n.formFieldRemarks,
          p.internalRemarks.isEmpty ? '—' : p.internalRemarks,
        ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildPaperHeader(context, p.code, isInternal),
        const SizedBox(height: 10),
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.formSectionDetails,
                  style: styles.bodyStrong.copyWith(
                    fontSize: 12,
                    color: AppPdfPaperColors.ink,
                  ),
                ),
                const SizedBox(height: 4),
                ...rows.map(
                  (r) => Container(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: AppPdfPaperColors.line, width: 1),
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 96,
                          child: Text(
                            r.$1,
                            style: styles.caption.copyWith(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: AppPdfPaperColors.inkSecondary,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            r.$2,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: styles.caption.copyWith(
                              fontSize: 10,
                              color: AppPdfPaperColors.ink,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (isInternal && privateRows.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AppPdfPaperColors.warningBand,
                        width: 1,
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.pdfInternalBoxTitle,
                          style: styles.caption.copyWith(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: AppPdfPaperColors.ink,
                          ),
                        ),
                        const SizedBox(height: 4),
                        ...privateRows.map(
                          (r) => Padding(
                            padding: const EdgeInsets.only(bottom: 2),
                            child: Text(
                              '${r.$1}: ${r.$2}',
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: styles.caption.copyWith(
                                fontSize: 10,
                                color: AppPdfPaperColors.ink,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        _buildPaperFooter(context, 2, totalPages, dateStr),
      ],
    );
  }

  Widget _buildBrochurePage(
    BuildContext context, {
    required AppLocalizations l10n,
    required Set<PdfFieldKey> allowed,
    required List<int> selectedPhotos,
    required String dateStr,
  }) {
    if (properties.isEmpty) return const SizedBox.shrink();
    final p = properties.first;
    final styles = context.textStyles;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildPaperHeader(context, l10n.pdfHeaderBrochure, false),
        if (selectedPhotos.isNotEmpty) ...[
          const SizedBox(height: 10),
          _buildPhotoBox(selectedPhotos, 130),
        ],
        const SizedBox(height: 8),
        Text(
          p.name,
          style: styles.heading.copyWith(
            fontSize: 18,
            color: AppPdfPaperColors.ink,
          ),
        ),
        if (allowed.contains(PdfFieldKey.location))
          Text(
            p.locationDisplay,
            style: styles.caption.copyWith(
              fontSize: 10,
              color: AppPdfPaperColors.inkSecondary,
            ),
          ),
        if (allowed.contains(PdfFieldKey.askingPrice)) ...[
          const SizedBox(height: 6),
          Text(
            MoneyFormatter.formatPaise(p.askingPricePaise),
            style: styles.title.copyWith(
              fontSize: 20,
              color: AppPdfPaperColors.ink,
            ),
          ),
        ],
        if (allowed.contains(PdfFieldKey.unitPrice))
          Text(
            PropertyFormatters.unitPriceSummary(l10n, p),
            style: styles.caption.copyWith(
              fontSize: 10,
              color: AppPdfPaperColors.inkSecondary,
            ),
          ),
        if (allowed.contains(PdfFieldKey.area)) ...[
          const SizedBox(height: 6),
          Text(
            '${l10n.detailArea}: ${PropertyFormatters.areaSummary(l10n, p)}',
            style: styles.caption.copyWith(
              fontSize: 10,
              color: AppPdfPaperColors.ink,
            ),
          ),
        ],
        if (allowed.contains(PdfFieldKey.facilities) && p.facilities.isNotEmpty) ...[
          const SizedBox(height: 6),
          Wrap(
            spacing: 4,
            runSpacing: 4,
            children: p.facilities
                .map(
                  (f) => Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 5,
                      vertical: 1,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: AppPdfPaperColors.line),
                      borderRadius: BorderRadius.circular(3),
                    ),
                    child: Text(
                      f,
                      style: styles.caption.copyWith(
                        fontSize: 9,
                        color: AppPdfPaperColors.ink,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
        const Spacer(),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            border: Border.all(color: AppPdfPaperColors.brandBand, width: 1),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.pdfEnquiriesTitle,
                style: styles.caption.copyWith(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: AppPdfPaperColors.ink,
                ),
              ),
              Text(
                '$agentName · ${l10n.appName} · $agentPhone',
                style: styles.caption.copyWith(
                  fontSize: 10,
                  color: AppPdfPaperColors.ink,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        _buildPaperFooter(context, 1, 1, dateStr),
      ],
    );
  }

  Widget _buildComparePage(
    BuildContext context, {
    required AppLocalizations l10n,
    required Set<PdfFieldKey> allowed,
    required String dateStr,
  }) {
    final styles = context.textStyles;
    final visible = properties.take(3).toList();

    Widget row(String label, String Function(PropertyEntity) cell) {
      return Container(
        padding: const EdgeInsets.symmetric(vertical: 4),
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(color: AppPdfPaperColors.line, width: 1),
          ),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 72,
              child: Text(
                label,
                style: styles.caption.copyWith(
                  fontSize: 9,
                  fontWeight: FontWeight.w600,
                  color: AppPdfPaperColors.inkSecondary,
                ),
              ),
            ),
            ...visible.map(
              (p) => Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(left: 4),
                  child: Text(
                    cell(p),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: styles.caption.copyWith(
                      fontSize: 9,
                      color: AppPdfPaperColors.ink,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildPaperHeader(context, l10n.pdfHeaderCompare, false),
        const SizedBox(height: 10),
        Text(
          l10n.pdfComparisonOfCount(properties.length),
          style: styles.bodyStrong.copyWith(
            fontSize: 12,
            color: AppPdfPaperColors.ink,
          ),
        ),
        const SizedBox(height: 6),
        row('', (p) => '${p.code}\n${p.name}'),
        if (allowed.contains(PdfFieldKey.location))
          row(l10n.pdfFieldLocation, (p) => p.locationDisplay),
        if (allowed.contains(PdfFieldKey.area))
          row(l10n.detailArea, (p) => PropertyFormatters.areaSummary(l10n, p)),
        if (allowed.contains(PdfFieldKey.askingPrice))
          row(
            l10n.detailAskingPrice,
            (p) => MoneyFormatter.formatPaise(p.askingPricePaise),
          ),
        if (allowed.contains(PdfFieldKey.unitPrice))
          row(
            l10n.pdfFieldPricePerUnit,
            (p) => PropertyFormatters.unitPriceSummary(l10n, p),
          ),
        const Spacer(),
        _buildPaperFooter(context, 1, 1, dateStr),
      ],
    );
  }
}
