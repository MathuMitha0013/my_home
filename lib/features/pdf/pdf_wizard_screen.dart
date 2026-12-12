import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/l10n/l10n.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/widgets.dart';
import '../../data/services/pdf_generator_service.dart';
import '../../domain/entities/media.dart';
import '../../domain/entities/pdf_report.dart';
import '../../domain/entities/property.dart';
import '../../domain/services/pdf_privacy_policy.dart';
import '../media/providers/media_providers.dart';
import '../media/widgets/media_sheets.dart';
import '../properties/providers/property_providers.dart';
import '../search/providers/search_providers.dart';
import '../settings/providers/settings_providers.dart';
import 'widgets/pdf_a4_preview.dart';
import 'widgets/pdf_share_sheet.dart';

final pdfGeneratorServiceProvider = Provider<PdfGeneratorService>(
  (ref) {
    final isWidgetTestBinding = WidgetsBinding.instance.runtimeType
        .toString()
        .contains('TestWidgetsFlutterBinding');
    return PdfGeneratorService(
      mediaStorageService: ref.watch(mediaStorageServiceProvider),
      useBackgroundIsolate: !isWidgetTestBinding,
    );
  },
);

/// 4-step PDF report wizard matching `MY HOME batch 7_ PDF wizard.html`.
class PdfWizardScreen extends ConsumerStatefulWidget {
  const PdfWizardScreen({
    super.key,
    this.propertyId,
    this.initialType = PdfReportType.single,
  });

  final String? propertyId;
  final PdfReportType initialType;

  @override
  ConsumerState<PdfWizardScreen> createState() => _PdfWizardScreenState();
}

class _PdfWizardScreenState extends ConsumerState<PdfWizardScreen> {
  static const PdfPrivacyPolicy _policy = PdfPrivacyPolicy();

  late PdfReportConfig _config;
  int _step = 0;
  int _pageIndex = 0;
  bool _generating = false;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _config = PdfReportConfig.forType(widget.initialType);
  }

  void _setType(PdfReportType type) {
    setState(() {
      _config = PdfReportConfig.forType(type);
      _pageIndex = 0;
      _hasError = false;
    });
  }

  void _toggleField(PdfFieldKey key) {
    if (PdfPrivacyPolicy.mandatoryFields.contains(key)) return;
    if (!_policy.isFieldAllowed(_config.type, key)) return;
    final next = Set<PdfFieldKey>.from(_config.selectedFields);
    if (!next.remove(key)) {
      next.add(key);
    }
    setState(() => _config = _config.copyWith(selectedFields: next));
  }

  void _togglePhoto(int index) {
    final l10n = context.l10n;
    final limit = PdfReportConfig.photoLimitFor(_config.type);
    final current = List<int>.from(_config.selectedPhotoIndices);
    if (current.contains(index)) {
      if (current.length <= 1) {
        showAppSnackBar(
          context: context,
          message: l10n.pdfKeepOnePhoto,
          actionLabel: l10n.actionDismiss,
        );
        return;
      }
      current.remove(index);
    } else {
      if (current.length >= limit) {
        showAppSnackBar(
          context: context,
          message: l10n.pdfMaxPhotosNotice(limit),
          actionLabel: l10n.actionDismiss,
        );
        return;
      }
      current.add(index);
    }
    setState(() => _config = _config.copyWith(selectedPhotoIndices: current));
  }

  String _fieldLabel(AppLocalizations l10n, PdfFieldKey key) {
    return switch (key) {
      PdfFieldKey.name => l10n.pdfFieldNameAndCode,
      PdfFieldKey.location => l10n.pdfFieldLocation,
      PdfFieldKey.area => l10n.pdfFieldArea,
      PdfFieldKey.askingPrice => l10n.pdfFieldAskingPrice,
      PdfFieldKey.unitPrice => l10n.pdfFieldPricePerUnit,
      PdfFieldKey.guidelineValue => l10n.pdfFieldGuidelineValue,
      PdfFieldKey.marketValue => l10n.pdfFieldMarketValue,
      PdfFieldKey.bankLoan => l10n.pdfFieldBankLoan,
      PdfFieldKey.facilities => l10n.pdfFieldFacilities,
      PdfFieldKey.documents => l10n.pdfFieldDocuments,
      PdfFieldKey.description => l10n.pdfFieldDescription,
      PdfFieldKey.mapLink => l10n.pdfFieldMapLink,
      PdfFieldKey.videoThumbnail => l10n.pdfFieldVideoThumb,
      PdfFieldKey.ownerContact => l10n.pdfFieldOwnerContact,
      PdfFieldKey.remarks => l10n.pdfFieldRemarks,
      PdfFieldKey.negotiationPrice => l10n.pdfFieldNegotiation,
      PdfFieldKey.brokerage => l10n.pdfFieldBrokerage,
    };
  }

  Future<void> _savePdf(
    List<PropertyEntity> reportProps,
    List<PropertyMediaItem> photos,
    List<PropertyMediaItem> videos,
    String fileName,
  ) async {
    final l10n = context.l10n;
    setState(() {
      _generating = true;
      _hasError = false;
    });
    try {
      final svc = ref.read(pdfGeneratorServiceProvider);
      final branding = ref.read(settingsProvider).branding;
      final bytes = await svc.generatePdfBytes(
        config: _config,
        properties: reportProps,
        propertyPhotos: photos,
        propertyVideos: videos,
        agentName: branding.businessName,
        agentTagline: branding.tagline,
        agentPhone: branding.phone,
        agentLogoPath: branding.logoPath,
        showMyHomeMark: branding.showMyHomeMark,
      );
      await svc.saveToAppDocuments(bytes: bytes, fileName: fileName);
      if (!mounted) return;
      setState(() => _generating = false);
      showAppSnackBar(
        context: context,
        message: l10n.pdfSavedTo(fileName),
        actionLabel: l10n.actionDismiss,
      );
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _generating = false;
        _hasError = true;
      });
    }
  }

  Future<void> _printPdf(
    List<PropertyEntity> reportProps,
    List<PropertyMediaItem> photos,
    List<PropertyMediaItem> videos,
    String fileName,
  ) async {
    final l10n = context.l10n;
    try {
      final svc = ref.read(pdfGeneratorServiceProvider);
      final branding = ref.read(settingsProvider).branding;
      final bytes = await svc.generatePdfBytes(
        config: _config,
        properties: reportProps,
        propertyPhotos: photos,
        propertyVideos: videos,
        agentName: branding.businessName,
        agentTagline: branding.tagline,
        agentPhone: branding.phone,
        agentLogoPath: branding.logoPath,
        showMyHomeMark: branding.showMyHomeMark,
      );
      await svc.printPdf(bytes: bytes, fileName: fileName);
      if (!mounted) return;
      showAppSnackBar(
        context: context,
        message: l10n.pdfPrintNotice,
        actionLabel: l10n.actionDismiss,
      );
    } catch (_) {
      if (!mounted) return;
      showAppSnackBar(
        context: context,
        message: l10n.pdfPrintFailed,
        actionLabel: l10n.actionDismiss,
      );
    }
  }

  Future<void> _sharePdfFlow(
    List<PropertyEntity> reportProps,
    List<PropertyMediaItem> photos,
    List<PropertyMediaItem> videos,
    String fileName,
  ) async {
    final l10n = context.l10n;
    final safe = _policy.sanitizeConfig(_config);
    final includedLabels = safe.selectedFields
        .map((f) => _fieldLabel(l10n, f))
        .toList();
    final excludedLabels = PdfPrivacyPolicy.customerForbiddenFields
        .map((f) => _fieldLabel(l10n, f))
        .toList();

    final confirmation = await showPdfShareSheet(
      context,
      config: safe,
      fileName: fileName,
      includedFieldLabels: includedLabels,
      excludedPrivateLabels: excludedLabels,
      propertyVideos: videos,
    );
    if (confirmation == null || !mounted) return;

    try {
      final svc = ref.read(pdfGeneratorServiceProvider);
      final branding = ref.read(settingsProvider).branding;
      final bytes = await svc.generatePdfBytes(
        config: safe,
        properties: reportProps,
        propertyPhotos: photos,
        propertyVideos: videos,
        agentName: branding.businessName,
        agentTagline: branding.tagline,
        agentPhone: branding.phone,
        agentLogoPath: branding.logoPath,
        showMyHomeMark: branding.showMyHomeMark,
      );
      final extraPaths = <String>[];
      if (confirmation.attachVideos) {
        final storage = ref.read(mediaStorageServiceProvider);
        for (final v in videos) {
          if (!v.isMissing && v.relativePath.trim().isNotEmpty) {
            final f = await storage.resolveRelativeFile(v.relativePath);
            if (await f.exists()) {
              extraPaths.add(f.path);
            }
          }
        }
      }
      final res = await svc.sharePdf(
        bytes: bytes,
        fileName: fileName,
        extraFilePaths: extraPaths,
      );
      if (!mounted) return;
      if (res.status == ShareResultStatus.success) {
        showAppSnackBar(
          context: context,
          message: l10n.pdfShareSuccess,
          actionLabel: l10n.actionDismiss,
        );
      } else if (res.status == ShareResultStatus.dismissed ||
          res.status == ShareResultStatus.unavailable) {
        showAppSnackBar(
          context: context,
          message: l10n.pdfShareOpened,
          actionLabel: l10n.actionDismiss,
        );
      }
    } catch (_) {
      if (!mounted) return;
      showAppSnackBar(
        context: context,
        message: l10n.pdfShareOpened,
        actionLabel: l10n.actionDismiss,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;
    final l10n = context.l10n;

    final allProps = ref.watch(propertiesListProvider).asData?.value ??
        const <PropertyEntity>[];
    final comparedProps = ref.watch(comparedPropertiesProvider);

    PropertyEntity? singleProp;
    if (widget.propertyId != null) {
      singleProp =
          ref.watch(propertyDetailProvider(widget.propertyId!)).asData?.value;
    }
    singleProp ??= allProps.isNotEmpty ? allProps.first : null;

    final compareList = comparedProps.length >= 2
        ? comparedProps
        : allProps.take(3).toList();
    final reportProps = _config.type == PdfReportType.compare
        ? compareList
        : (singleProp != null ? <PropertyEntity>[singleProp] : const <PropertyEntity>[]);

    final photosAsync = singleProp == null
        ? null
        : ref.watch(propertyMediaBundleProvider(singleProp.id));
    final propertyPhotos =
        photosAsync?.asData?.value.photos ?? const <PropertyMediaItem>[];
    final propertyVideos =
        photosAsync?.asData?.value.videos ?? const <PropertyMediaItem>[];

    final fileName = PdfGeneratorService.buildFileName(
      type: _config.type,
      primaryProperty: singleProp,
      compareCount: compareList.length,
    );

    final stepLabels = <String>[
      l10n.pdfStepType,
      l10n.pdfStepFields,
      l10n.pdfStepPhotos,
      l10n.pdfStepPreview,
    ];

    return Scaffold(
      backgroundColor: colors.bg,
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              title: l10n.actionShareReport,
              subtitle: l10n.pdfStepSubtitle(_step + 1, stepLabels[_step]),
              leadingIcon: _step > 0 ? AppIconType.back : AppIconType.close,
              leadingTooltip: _step > 0 ? l10n.actionBack : l10n.actionClose,
              onLeadingPressed: () {
                if (_step > 0) {
                  setState(() => _step--);
                } else {
                  context.pop();
                }
              },
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenMargin,
                0,
                AppSpacing.screenMargin,
                AppSpacing.xs,
              ),
              child: Row(
                children: List.generate(4, (i) {
                  return Expanded(
                    child: Container(
                      height: AppSpacing.stepBarHeight,
                      margin: EdgeInsets.only(right: i < 3 ? 4 : 0),
                      decoration: BoxDecoration(
                        color: i <= _step ? colors.primary : colors.border,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  );
                }),
              ),
            ),
            Expanded(
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  AppSpacing.cardGap,
                  AppSpacing.screenMargin,
                  AppSpacing.section,
                ),
                children: [
                  if (_step == 0)
                    _buildStepType(context, l10n, colors, styles, singleProp, compareList.length),
                  if (_step == 1) _buildStepFields(context, l10n, colors, styles),
                  if (_step == 2)
                    _buildStepPhotos(context, l10n, colors, styles, propertyPhotos),
                  if (_step == 3)
                    _buildStepPreview(
                      context,
                      l10n,
                      styles,
                      reportProps,
                      propertyPhotos,
                      fileName,
                    ),
                ],
              ),
            ),
            _buildFooter(
              context,
              l10n,
              colors,
              reportProps,
              propertyPhotos,
              propertyVideos,
              fileName,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStepType(
    BuildContext context,
    AppLocalizations l10n,
    AppColors colors,
    AppTextStyles styles,
    PropertyEntity? singleProp,
    int compareCount,
  ) {
    final sourceLabel = _config.type == PdfReportType.compare
        ? l10n.pdfFromCompare(compareCount)
        : (singleProp == null
            ? ''
            : l10n.pdfFromProperty(singleProp.code, singleProp.name));

    final types = <(PdfReportType, String, String, bool)>[
      (PdfReportType.single, l10n.pdfTypeSingleTitle, l10n.pdfTypeSingleDesc, false),
      (PdfReportType.compare, l10n.pdfTypeCompareTitle, l10n.pdfTypeCompareDesc, false),
      (PdfReportType.brochure, l10n.pdfTypeBrochureTitle, l10n.pdfTypeBrochureDesc, false),
      (PdfReportType.internal, l10n.pdfTypeInternalTitle, l10n.pdfTypeInternalDesc, true),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (sourceLabel.isNotEmpty) ...[
          Text(sourceLabel, style: styles.caption),
          const SizedBox(height: AppSpacing.cardGap),
        ],
        ...List.generate(types.length, (i) {
          final item = types[i];
          final selected = _config.type == item.$1;
          return Padding(
            padding: EdgeInsets.only(bottom: i < types.length - 1 ? AppSpacing.cardGap : 0),
            child: Semantics(
              inMutuallyExclusiveGroup: true,
              checked: selected,
              child: AppCard(
                selected: selected,
                padding: const EdgeInsets.all(AppSpacing.cardGap),
                onTap: () => _setType(item.$1),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: AppSpacing.pdfRadioSize,
                      height: AppSpacing.pdfRadioSize,
                      margin: const EdgeInsets.only(top: 2),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: selected ? colors.primary : colors.border,
                          width: 2,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: selected
                          ? Container(
                              width: 10,
                              height: 10,
                              decoration: BoxDecoration(
                                color: colors.primary,
                                shape: BoxShape.circle,
                              ),
                            )
                          : null,
                    ),
                    const SizedBox(width: AppSpacing.cardGap),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Wrap(
                            spacing: AppSpacing.xs,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Text(item.$2, style: styles.bodyStrong),
                              if (item.$4)
                                AppStatusChip(
                                  label: l10n.pdfConfidentialChip,
                                  tone: AppChipTone.error,
                                ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.xxs),
                          Text(
                            item.$3,
                            style: styles.body.copyWith(color: colors.textSecondary),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
        if (_config.type == PdfReportType.internal) ...[
          const SizedBox(height: AppSpacing.cardGap),
          MediaBannerCard(
            icon: AppIconType.alertCircle,
            isWarning: true,
            title: l10n.pdfTypeInternalTitle,
            subtitle: l10n.pdfInternalTypeWarning,
          ),
        ],
      ],
    );
  }

  Widget _buildStepFields(
    BuildContext context,
    AppLocalizations l10n,
    AppColors colors,
    AppTextStyles styles,
  ) {
    final isInternal = _config.type == PdfReportType.internal;
    final publicFields = PdfReportConfig.publicDefaults.toList();
    final privateFields = PdfReportConfig.privateFields.toList();

    Widget checkboxRow(PdfFieldKey field, {required bool isPrivate, required bool last}) {
      final locked =
          PdfPrivacyPolicy.mandatoryFields.contains(field) || (isPrivate && !isInternal);
      final checked = _config.selectedFields.contains(field) && !(isPrivate && !isInternal);

      return InkWell(
        onTap: locked ? null : () => _toggleField(field),
        child: Container(
          constraints: const BoxConstraints(minHeight: AppSpacing.touchTarget),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.cardGap,
            vertical: AppSpacing.xs,
          ),
          decoration: last
              ? null
              : BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: colors.border,
                      width: AppSpacing.borderWidth,
                    ),
                  ),
                ),
          child: Row(
            children: [
              Container(
                width: AppSpacing.checkboxSize,
                height: AppSpacing.checkboxSize,
                decoration: BoxDecoration(
                  color: locked
                      ? (checked ? colors.disabled : colors.neutralTint)
                      : (checked ? colors.primary : colors.surface),
                  borderRadius: BorderRadius.circular(AppRadii.checkbox),
                  border: Border.all(
                    color: locked
                        ? colors.disabled
                        : (checked ? colors.primary : colors.border),
                    width: AppSpacing.checkboxBorderWidth,
                  ),
                ),
                child: checked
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
                  _fieldLabel(l10n, field),
                  style: styles.body.copyWith(
                    color: locked ? colors.disabled : colors.text,
                  ),
                ),
              ),
              if (isPrivate) ...[
                AppIcon(
                  AppIconType.lock,
                  size: AppSpacing.iconInline,
                  color: colors.textSecondary,
                ),
                const SizedBox(width: AppSpacing.xs),
                Text(l10n.pdfPrivateTag, style: styles.caption),
              ],
            ],
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              _config.type == PdfReportType.compare
                  ? l10n.pdfRowsToShow
                  : l10n.pdfIncludeInPdf,
              style: styles.bodyStrong,
            ),
            AppButton(
              label: l10n.pdfResetSafeDefaults,
              variant: AppButtonVariant.text,
              minHeight: AppSpacing.filterChipMinHeight,
              onPressed: () {
                setState(() {
                  _config = _config.copyWith(
                    selectedFields: _policy.safeDefaultFields(_config.type),
                  );
                });
              },
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        AppCard(
          child: Column(
            children: List.generate(
              publicFields.length,
              (i) => checkboxRow(
                publicFields[i],
                isPrivate: false,
                last: i == publicFields.length - 1,
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.screenMargin),
        Text(l10n.pdfPrivateFieldsHeading, style: styles.bodyStrong),
        const SizedBox(height: AppSpacing.unit),
        AppCard(
          child: Column(
            children: List.generate(
              privateFields.length,
              (i) => checkboxRow(
                privateFields[i],
                isPrivate: true,
                last: i == privateFields.length - 1,
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.cardGap),
        MediaBannerCard(
          icon: isInternal ? AppIconType.alertCircle : AppIconType.lock,
          isWarning: isInternal,
          title: isInternal ? l10n.pdfTypeInternalTitle : l10n.pdfPrivateTag,
          subtitle: isInternal
              ? l10n.pdfInternalConfidentialNote
              : l10n.pdfCustomerPrivacyNote,
        ),
      ],
    );
  }

  Widget _buildStepPhotos(
    BuildContext context,
    AppLocalizations l10n,
    AppColors colors,
    AppTextStyles styles,
    List<PropertyMediaItem> photos,
  ) {
    final limit = PdfReportConfig.photoLimitFor(_config.type);
    if (limit == 0) {
      return AppCard(
        child: AppEmptyState(
          icon: AppIconType.photoPlaceholder,
          message: l10n.pdfComparePhotosNote,
        ),
      );
    }

    final slotCount = photos.isNotEmpty ? photos.length.clamp(1, 6) : 6;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.pdfChoosePhotos, style: styles.bodyStrong),
        const SizedBox(height: AppSpacing.xxs),
        Text(
          l10n.pdfPhotosLimitNote(limit, _config.selectedPhotoIndices.length),
          style: styles.caption,
        ),
        const SizedBox(height: AppSpacing.cardGap),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: slotCount,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: AppSpacing.unit,
            mainAxisSpacing: AppSpacing.unit,
          ),
          itemBuilder: (context, index) {
            final selPos = _config.selectedPhotoIndices.indexOf(index);
            final selected = selPos >= 0;
            final item = index < photos.length ? photos[index] : null;
            final thumbPath = item == null
                ? ''
                : (item.thumbnailRelativePath.isNotEmpty
                    ? item.thumbnailRelativePath
                    : item.relativePath);
            final placeholder = Center(
              child: AppIcon(
                AppIconType.photoPlaceholder,
                size: AppSpacing.iconEmpty,
                color: colors.placeholderLine,
                strokeWidth: AppSpacing.placeholderStroke,
              ),
            );

            return Semantics(
              button: true,
              selected: selected,
              label: 'Photo ${index + 1}',
              child: Material(
                color: colors.placeholder,
                borderRadius: BorderRadius.circular(AppRadii.chip),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () => _togglePhoto(index),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppRadii.chip),
                      border: Border.all(
                        color: selected ? colors.primary : colors.border,
                        width: selected ? 2 : AppSpacing.borderWidth,
                      ),
                    ),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        thumbPath.isEmpty
                            ? placeholder
                            : MediaLocalFileImage(
                                relativePath: thumbPath,
                                fallback: placeholder,
                              ),
                        if (selected)
                          Positioned(
                            top: AppSpacing.xs,
                            right: AppSpacing.xs,
                            child: Container(
                              width: AppSpacing.checkboxSize,
                              height: AppSpacing.checkboxSize,
                              decoration: BoxDecoration(
                                color: colors.primary,
                                borderRadius:
                                    BorderRadius.circular(AppRadii.checkbox),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                '${selPos + 1}',
                                style: styles.caption.copyWith(
                                  color: colors.onPrimary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildStepPreview(
    BuildContext context,
    AppLocalizations l10n,
    AppTextStyles styles,
    List<PropertyEntity> reportProps,
    List<PropertyMediaItem> photos,
    String fileName,
  ) {
    if (_generating) {
      return AppCard(
        padding: const EdgeInsets.all(AppSpacing.screenMargin),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppIcon(AppIconType.document, size: AppSpacing.iconEmpty),
            const SizedBox(height: AppSpacing.cardGap),
            Text(l10n.pdfGenerating, style: styles.body),
            const SizedBox(height: AppSpacing.cardGap),
            const AppSkeletonBox(width: double.infinity, height: 8),
          ],
        ),
      );
    }

    if (_hasError) {
      return AppCard(
        child: AppErrorState(
          message: l10n.pdfGenerateError,
          retryLabel: l10n.actionRetry,
          onRetry: () => setState(() => _hasError = false),
        ),
      );
    }

    final totalPages = PdfA4Preview.pageCountFor(_config.type);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              l10n.pdfPageOf(_pageIndex + 1, totalPages),
              style: styles.caption,
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppIconButton(
                  icon: AppIconType.chevronLeft,
                  tooltip: l10n.pdfPrevPage,
                  onPressed: _pageIndex > 0
                      ? () => setState(() => _pageIndex--)
                      : null,
                ),
                AppIconButton(
                  icon: AppIconType.chevronRight,
                  tooltip: l10n.pdfNextPage,
                  onPressed: _pageIndex < totalPages - 1
                      ? () => setState(() => _pageIndex++)
                      : null,
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        PdfA4Preview(
          config: _config,
          properties: reportProps,
          propertyPhotos: photos,
          pageIndex: _pageIndex,
          agentName: ref.watch(settingsProvider).branding.businessName,
          agentPhone: ref.watch(settingsProvider).branding.phone,
        ),
        const SizedBox(height: AppSpacing.unit),
        Text(
          '$fileName · ${l10n.pdfPagesCount(totalPages)}',
          style: styles.caption,
        ),
      ],
    );
  }

  Widget _buildFooter(
    BuildContext context,
    AppLocalizations l10n,
    AppColors colors,
    List<PropertyEntity> reportProps,
    List<PropertyMediaItem> photos,
    List<PropertyMediaItem> videos,
    String fileName,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.screenMargin,
        vertical: AppSpacing.cardGap,
      ),
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border(
          top: BorderSide(color: colors.border, width: AppSpacing.borderWidth),
        ),
      ),
      child: _step == 0
          ? AppButton(
              label: l10n.pdfContinue,
              expanded: true,
              onPressed: () => setState(() => _step = 1),
            )
          : _step < 3
              ? Row(
                  children: [
                    Expanded(
                      child: AppButton(
                        label: l10n.actionBack,
                        variant: AppButtonVariant.secondary,
                        onPressed: () => setState(() => _step--),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.unit),
                    Expanded(
                      child: AppButton(
                        label: l10n.pdfContinue,
                        onPressed: () => setState(() {
                          _step++;
                          _pageIndex = 0;
                        }),
                      ),
                    ),
                  ],
                )
              : Row(
                  children: [
                    Expanded(
                      flex: 10,
                      child: AppButton(
                        label: l10n.pdfBtnSave,
                        leadingIcon: AppIconType.download,
                        variant: AppButtonVariant.secondary,
                        onPressed: _generating
                            ? null
                            : () => _savePdf(
                                  reportProps,
                                  photos,
                                  videos,
                                  fileName,
                                ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.unit),
                    Expanded(
                      flex: 10,
                      child: AppButton(
                        label: l10n.pdfBtnPrint,
                        leadingIcon: AppIconType.print,
                        variant: AppButtonVariant.secondary,
                        onPressed: _generating
                            ? null
                            : () => _printPdf(
                                  reportProps,
                                  photos,
                                  videos,
                                  fileName,
                                ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.unit),
                    Expanded(
                      flex: 15,
                      child: AppButton(
                        label: l10n.actionShareReport,
                        leadingIcon: AppIconType.share,
                        onPressed: _generating
                            ? null
                            : () => _sharePdfFlow(
                                  reportProps,
                                  photos,
                                  videos,
                                  fileName,
                                ),
                      ),
                    ),
                  ],
                ),
    );
  }
}
