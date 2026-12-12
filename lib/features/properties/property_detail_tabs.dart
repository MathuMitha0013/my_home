import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/l10n.dart';
import '../../core/router/app_routes.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/money_formatter.dart';
import '../../core/widgets/widgets.dart';
import '../../domain/entities/media.dart';
import '../../domain/entities/property.dart';
import '../../domain/entities/property_enums.dart';
import '../../domain/entities/schedule.dart';
import '../media/providers/media_providers.dart';
import '../media/widgets/media_sheets.dart';
import '../reminders/providers/schedule_providers.dart';
import '../reminders/utils/schedule_formatters.dart';
import '../reminders/widgets/schedule_sheets.dart';
import '../settings/providers/settings_providers.dart';
import 'providers/property_providers.dart';
import 'utils/property_formatters.dart';

/// Tab bodies for [PropertyDetailScreen] matching `MY HOME batch 2_ properties.html`.
class PropertyDetailTabContent extends ConsumerStatefulWidget {
  const PropertyDetailTabContent({
    super.key,
    required this.tabIndex,
    required this.property,
  });

  final int tabIndex;
  final PropertyEntity property;

  @override
  ConsumerState<PropertyDetailTabContent> createState() =>
      _PropertyDetailTabContentState();
}

class _PropertyDetailTabContentState
    extends ConsumerState<PropertyDetailTabContent> {
  bool _showOwnerPhone = false;

  @override
  Widget build(BuildContext context) {
    final p = widget.property;
    return switch (widget.tabIndex) {
      0 => _buildOverview(context, p),
      1 => _buildMedia(context, p),
      2 => _buildDocuments(context, p),
      3 => _buildVisits(context, p),
      4 => _buildPriceHistory(context, p),
      5 => _buildNotes(context, p),
      _ => _buildBrokerage(context, p),
    };
  }

  Widget _buildOverview(BuildContext context, PropertyEntity p) {
    final l10n = context.l10n;
    final colors = context.colors;
    final styles = context.textStyles;

    final phoneText = p.ownerPhone.trim().isEmpty
        ? '—'
        : (_showOwnerPhone
            ? p.ownerPhone
            : PropertyFormatters.maskPhone(p.ownerPhone));

    final customCats = ref.watch(settingsProvider).customCategories;
    final matchedCustomCat = p.customCategoryId == null
        ? null
        : customCats.where((c) => c.id == p.customCategoryId).firstOrNull;
    final customFieldNames = <String, String>{
      if (matchedCustomCat != null)
        for (final f in matchedCustomCat.fields) f.id: f.name,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: _FactCell(
                label: l10n.detailCategory,
                value: p.customCategoryName.isNotEmpty
                    ? p.customCategoryName
                    : PropertyFormatters.categoryLabel(l10n, p.category),
              ),
            ),
            const SizedBox(width: AppSpacing.cardGap),
            Expanded(
              child: _FactCell(
                label: l10n.detailArea,
                value: PropertyFormatters.areaSummary(l10n, p),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.screenMargin),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: _FactCell(
                label: l10n.detailSurveyNumber,
                value: p.surveyNumber.isEmpty ? '—' : p.surveyNumber,
              ),
            ),
            const SizedBox(width: AppSpacing.cardGap),
            Expanded(
              child: _FactCell(
                label: l10n.detailAdded,
                value: PropertyFormatters.formatDate(p.createdAtUtc),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.screenMargin),
        AppCard(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.screenMargin,
            vertical: AppSpacing.cardGap,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.detailOwner, style: styles.caption),
              const SizedBox(height: AppSpacing.xs),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      p.ownerName.isEmpty ? '—' : p.ownerName,
                      style: styles.bodyStrong,
                    ),
                  ),
                  AppIcon(
                    AppIconType.lock,
                    size: AppSpacing.iconAuto,
                    color: colors.textSecondary,
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Text(phoneText, style: styles.body),
                  if (p.ownerPhone.trim().isNotEmpty)
                    AppButton(
                      label: _showOwnerPhone ? l10n.actionHide : l10n.actionShow,
                      variant: AppButtonVariant.text,
                      minHeight: AppSpacing.filterChipMinHeight,
                      onPressed: () =>
                          setState(() => _showOwnerPhone = !_showOwnerPhone),
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.xs),
              AppPrivacyLabel(
                text: l10n.privacyNoteCustomerPdf,
                compact: true,
              ),
            ],
          ),
        ),
        if (p.description.trim().isNotEmpty) ...[
          const SizedBox(height: AppSpacing.cardGap),
          _FactCell(label: l10n.formFieldDescription, value: p.description),
        ],
        if (p.customFieldValues.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.cardGap),
          AppCard(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenMargin),
            child: Column(
              children: p.customFieldValues.entries.toList().asMap().entries.map((e) {
                final entry = e.value;
                return _KeyValueRow(
                  label: customFieldNames[entry.key] ?? entry.key,
                  value: entry.value,
                  showDivider: e.key < p.customFieldValues.length - 1,
                );
              }).toList(),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildMedia(BuildContext context, PropertyEntity p) {
    final l10n = context.l10n;
    final colors = context.colors;
    final mediaAsync = ref.watch(propertyMediaBundleProvider(p.id));
    final photos = mediaAsync.asData?.value.photos ?? const <PropertyMediaItem>[];
    final count = photos.isNotEmpty
        ? photos.length.clamp(0, 6)
        : (p.photoCount > 0 ? p.photoCount : 6);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: count,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: AppSpacing.unit,
            mainAxisSpacing: AppSpacing.unit,
            mainAxisExtent: AppSpacing.gridPhotoMinHeight,
          ),
          itemBuilder: (_, index) {
            final item = index < photos.length ? photos[index] : null;
            final thumbPath = item == null
                ? ''
                : (item.thumbnailRelativePath.isNotEmpty
                    ? item.thumbnailRelativePath
                    : item.relativePath);
            final fallback = Center(
              child: AppIcon(
                AppIconType.photoPlaceholder,
                size: AppSpacing.iconPlaceholder,
                color: colors.placeholderLine,
                strokeWidth: AppSpacing.placeholderStroke,
              ),
            );

            return Material(
              color: colors.placeholder,
              borderRadius: BorderRadius.circular(AppRadii.chip),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => photos.isNotEmpty
                    ? context.push(AppRoutes.propertyPhotoViewer(p.id, index))
                    : context.push(AppRoutes.propertyMedia(p.id)),
                child: thumbPath.isEmpty
                    ? fallback
                    : MediaLocalFileImage(
                        relativePath: thumbPath,
                        fallback: fallback,
                      ),
              ),
            );
          },
        ),
        const SizedBox(height: AppSpacing.screenMargin),
        AppButton(
          label: l10n.detailOpenGallery,
          variant: AppButtonVariant.secondary,
          onPressed: () => context.push(AppRoutes.propertyMedia(p.id)),
        ),
      ],
    );
  }

  Widget _buildDocuments(BuildContext context, PropertyEntity p) {
    final l10n = context.l10n;
    final docs = p.documents.isNotEmpty
        ? p.documents.entries.toList()
        : [
            MapEntry(l10n.docPatta, DocumentStatus.verified),
            MapEntry(l10n.docChitta, DocumentStatus.verified),
            MapEntry(l10n.docEc, DocumentStatus.pending),
            MapEntry(l10n.docSaleDeed, DocumentStatus.missing),
          ];

    return AppCard(
      child: Column(
        children: List.generate(docs.length, (i) {
          final entry = docs[i];
          final (label, tone) = switch (entry.value) {
            DocumentStatus.verified => (l10n.docVerified, AppChipTone.success),
            DocumentStatus.available => (l10n.docAvailable, AppChipTone.success),
            DocumentStatus.pending => (l10n.docPending, AppChipTone.warning),
            DocumentStatus.missing => (l10n.docMissing, AppChipTone.neutral),
            DocumentStatus.notAvailable => (l10n.docNotAvailable, AppChipTone.neutral),
          };
          return AppListItem(
            title: entry.key,
            leadingIcon: AppIconType.document,
            showChevron: false,
            showBottomBorder: i < docs.length - 1,
            trailing: AppStatusChip(label: label, tone: tone),
          );
        }),
      ),
    );
  }

  Widget _buildVisits(BuildContext context, PropertyEntity p) {
    final l10n = context.l10n;
    final liveVisits = (ref.watch(visitsListProvider).asData?.value ??
            const <SiteVisitEntity>[])
        .where((v) => v.propertyCode == p.code || v.propertyId == p.id)
        .toList();
    final legacyVisits = p.visits;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (liveVisits.isNotEmpty)
          AppCard(
            child: Column(
              children: List.generate(liveVisits.length, (i) {
                final v = liveVisits[i];
                final timeLabel =
                    ScheduleFormatters.formatTime12h(v.visitTime) ??
                        v.visitTime;
                final feedbackText = v.rating > 0
                    ? '${v.rating}/5${v.outcome != null && v.outcome!.isNotEmpty ? ' · ${v.outcome}' : ''}'
                    : (v.outcome ?? l10n.scheduleVisitNoFeedbackChip);
                return AppListItem(
                  title: v.customerName,
                  subtitle:
                      '${ScheduleFormatters.formatDay(v.visitDate)}, $timeLabel · $feedbackText',
                  leadingIcon: AppIconType.calendar,
                  showChevron: v.rating == 0,
                  showBottomBorder:
                      i < liveVisits.length - 1 || legacyVisits.isNotEmpty,
                  onTap: v.rating == 0
                      ? () async {
                          final sub = await showVisitFeedbackSheet(
                            context,
                            visit: v,
                          );
                          if (sub == null || !context.mounted) return;
                          await ref
                              .read(scheduleRepositoryProvider)
                              .saveVisitFeedback(
                                id: v.id,
                                rating: sub.rating,
                                outcome: sub.outcome,
                                comments: sub.comments,
                              );
                        }
                      : null,
                );
              }),
            ),
          )
        else if (legacyVisits.isNotEmpty)
          AppCard(
            child: Column(
              children: List.generate(legacyVisits.length, (i) {
                final v = legacyVisits[i];
                return AppListItem(
                  title: v.customerName,
                  subtitle: '${v.dateLabel} · ${v.feedback}',
                  leadingIcon: AppIconType.calendar,
                  showChevron: false,
                  showBottomBorder: i < legacyVisits.length - 1,
                );
              }),
            ),
          )
        else
          AppCard(
            child: AppEmptyState(
              icon: AppIconType.calendar,
              message: l10n.homeNoReminders,
            ),
          ),
        const SizedBox(height: AppSpacing.screenMargin),
        AppButton(
          label: l10n.detailScheduleVisit,
          variant: AppButtonVariant.secondary,
          onPressed: () => context.push(
            AppRoutes.scheduleForm(
              ScheduleFormKind.visit,
              propertyId: p.id,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPriceHistory(BuildContext context, PropertyEntity p) {
    final l10n = context.l10n;
    final history = p.priceHistory.isNotEmpty
        ? p.priceHistory
        : [
            PropertyPriceHistoryItem(
              dateLabel: PropertyFormatters.formatDate(p.createdAtUtc),
              pricePaise: p.askingPricePaise,
            ),
          ];

    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenMargin),
      child: Column(
        children: List.generate(history.length, (i) {
          final h = history[i];
          var label = h.dateLabel;
          if (h.statusSnapshot.isNotEmpty) {
            final st = PropertyStatus.values.where((s) => s.name == h.statusSnapshot);
            final statusText = st.isNotEmpty
                ? PropertyFormatters.statusLabel(l10n, st.first)
                : h.statusSnapshot;
            label = '${h.dateLabel} · $statusText';
          }
          return _KeyValueRow(
            label: label,
            value: MoneyFormatter.formatFullPaise(h.pricePaise),
            showDivider: i < history.length - 1,
          );
        }),
      ),
    );
  }

  Future<void> _showAddNoteSheet(
    BuildContext context,
    PropertyEntity property,
  ) async {
    final l10n = context.l10n;
    final savedText = await showAppBottomSheet<String>(
      context: context,
      title: l10n.detailAddNote,
      builder: (ctx) => _AddNoteSheetBody(
        fieldLabel: l10n.detailTabNotes,
        hintText: l10n.detailNoteHint,
        saveLabel: l10n.detailSaveNote,
      ),
    );
    if (savedText == null || savedText.trim().isEmpty || !context.mounted) return;
    await ref
        .read(addPropertyNoteUseCaseProvider)(property.id, savedText.trim());
    if (context.mounted) {
      showAppSnackBar(
        context: context,
        message: l10n.detailNoteSaved,
        actionLabel: l10n.actionDismiss,
      );
    }
  }

  Widget _buildNotes(BuildContext context, PropertyEntity p) {
    final l10n = context.l10n;
    final styles = context.textStyles;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppCard(
          padding: const EdgeInsets.all(AppSpacing.screenMargin),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                p.internalRemarks.isEmpty ? '—' : p.internalRemarks,
                style: styles.body,
              ),
              const SizedBox(height: AppSpacing.unit),
              AppPrivacyLabel(
                text: l10n.privacyNoteCustomerPdf,
                compact: true,
              ),
            ],
          ),
        ),
        if (p.notes.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.cardGap),
          AppCard(
            child: Column(
              children: List.generate(p.notes.length, (i) {
                final note = p.notes[i];
                return AppListItem(
                  title: note.text,
                  subtitle: note.dateLabel,
                  leadingIcon: AppIconType.document,
                  showChevron: false,
                  showBottomBorder: i < p.notes.length - 1,
                  trailing: AppIconButton(
                    icon: AppIconType.trash,
                    tooltip: l10n.actionDelete,
                    onPressed: () =>
                        ref.read(deletePropertyNoteUseCaseProvider)(note.id),
                  ),
                );
              }),
            ),
          ),
        ],
        const SizedBox(height: AppSpacing.cardGap),
        AppButton(
          label: l10n.detailAddNote,
          variant: AppButtonVariant.secondary,
          onPressed: () => _showAddNoteSheet(context, p),
        ),
      ],
    );
  }

  Widget _buildBrokerage(BuildContext context, PropertyEntity p) {
    final l10n = context.l10n;
    final liveDeals = (ref.watch(brokeragesListProvider).asData?.value ??
            const <BrokerageEntity>[])
        .where((b) => b.propertyCode == p.code || b.propertyId == p.id)
        .toList();

    final liveDeal = liveDeals.isNotEmpty ? liveDeals.first : null;
    final pctText = liveDeal != null
        ? (liveDeal.commissionType == BrokerageCommissionType.percentage
            ? '${liveDeal.percentageRate.toStringAsFixed(liveDeal.percentageRate % 1 == 0 ? 0 : 1)}%'
            : l10n.scheduleCalcFixed)
        : (p.brokeragePercent > 0
            ? '${p.brokeragePercent.toStringAsFixed(p.brokeragePercent % 1 == 0 ? 0 : 1)}%'
            : '2%');
    final expectedPaise = liveDeal != null
        ? liveDeal.expectedPaise
        : (p.brokeragePercent > 0
            ? p.expectedBrokeragePaise
            : (p.askingPricePaise * 0.02).round());
    final receivedPaise = liveDeal?.totalReceivedPaise ?? 0;
    final statusLabel = liveDeal != null
        ? ScheduleFormatters.brokerageStatusLabel(l10n, liveDeal.status)
        : l10n.brokerageNotReceived;
    final statusTone = liveDeal != null
        ? ScheduleFormatters.brokerageStatusTone(liveDeal.status)
        : AppChipTone.warning;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppCard(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenMargin),
          child: Column(
            children: [
              _KeyValueRow(label: l10n.detailCommission, value: pctText),
              _KeyValueRow(
                label: l10n.detailExpectedBrokerage,
                value: MoneyFormatter.formatFullPaise(expectedPaise),
              ),
              if (liveDeal != null)
                _KeyValueRow(
                  label: l10n.brokerageStatReceived,
                  value: MoneyFormatter.formatFullPaise(receivedPaise),
                ),
              _KeyValueRow(
                label: l10n.detailStatus,
                trailingWidget: AppStatusChip(
                  label: statusLabel,
                  tone: statusTone,
                ),
                showDivider: false,
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.screenMargin),
        AppButton(
          label: liveDeal != null && liveDeal.pendingPaise > 0
              ? l10n.brokerageRecordPayment
              : l10n.detailAddBrokerage,
          variant: AppButtonVariant.secondary,
          onPressed: () async {
            if (liveDeal != null && liveDeal.pendingPaise > 0) {
              final sub = await showRecordBrokeragePaymentSheet(
                context,
                record: liveDeal,
              );
              if (sub == null || !context.mounted) return;
              await ref.read(scheduleRepositoryProvider).recordPartPayment(
                    brokerageId: liveDeal.id,
                    amountPaise: sub.amountPaise,
                    note: sub.note,
                  );
              if (!context.mounted) return;
              showAppSnackBar(
                context: context,
                message: l10n.brokeragePaymentRecordedToast,
              );
              return;
            }
            await context.push(
              AppRoutes.scheduleForm(
                ScheduleFormKind.brokerage,
                propertyId: p.id,
              ),
            );
          },
        ),
      ],
    );
  }
}

class _AddNoteSheetBody extends StatefulWidget {
  const _AddNoteSheetBody({
    required this.fieldLabel,
    required this.hintText,
    required this.saveLabel,
  });

  final String fieldLabel;
  final String hintText;
  final String saveLabel;

  @override
  State<_AddNoteSheetBody> createState() => _AddNoteSheetBodyState();
}

class _AddNoteSheetBodyState extends State<_AddNoteSheetBody> {
  final TextEditingController _ctrl = TextEditingController();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppTextField(
          controller: _ctrl,
          label: widget.fieldLabel,
          hintText: widget.hintText,
          maxLines: 3,
        ),
        const SizedBox(height: AppSpacing.cardGap),
        AppButton(
          label: widget.saveLabel,
          expanded: true,
          onPressed: () {
            final text = _ctrl.text.trim();
            if (text.isNotEmpty) {
              Navigator.of(context).pop(text);
            }
          },
        ),
      ],
    );
  }
}

class _FactCell extends StatelessWidget {
  const _FactCell({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final styles = context.textStyles;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: styles.caption),
        const SizedBox(height: AppSpacing.xxs),
        Text(value, style: styles.body),
      ],
    );
  }
}

class _KeyValueRow extends StatelessWidget {
  const _KeyValueRow({
    required this.label,
    this.value,
    this.trailingWidget,
    this.showDivider = true,
  });

  final String label;
  final String? value;
  final Widget? trailingWidget;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.cardGap),
      decoration: showDivider
          ? BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: colors.border,
                  width: AppSpacing.borderWidth,
                ),
              ),
            )
          : null,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: styles.body.copyWith(color: colors.textSecondary),
          ),
          const SizedBox(width: AppSpacing.cardGap),
          if (trailingWidget != null)
            trailingWidget!
          else
            Flexible(
              child: Text(
                value ?? '—',
                textAlign: TextAlign.right,
                style: styles.body.copyWith(fontWeight: FontWeight.w500),
              ),
            ),
        ],
      ),
    );
  }
}
