import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/money_formatter.dart';
import '../../../core/widgets/widgets.dart';
import '../../../domain/entities/schedule.dart';
import '../utils/schedule_formatters.dart';

/// Opens the Snooze options sheet (`In 1 hour`, `Tomorrow, 9:00 AM`, `Next week`).
Future<int?> showSnoozeReminderSheet(
  BuildContext context, {
  required ReminderEntity reminder,
}) {
  final l10n = context.l10n;
  final styles = context.textStyles;

  return showAppBottomSheet<int>(
    context: context,
    builder: (sheetCtx) => Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.scheduleSnooze, style: styles.bodyStrong),
        const SizedBox(height: AppSpacing.xxs),
        Text(reminder.title, style: styles.caption),
        const SizedBox(height: AppSpacing.unit),
        AppListItem(
          title: l10n.scheduleSnoozeInOneHour,
          leadingIcon: AppIconType.clock,
          showChevron: false,
          onTap: () => Navigator.of(sheetCtx).pop(0),
        ),
        AppListItem(
          title: l10n.scheduleSnoozeTomorrowMorning,
          leadingIcon: AppIconType.clock,
          showChevron: false,
          onTap: () => Navigator.of(sheetCtx).pop(1),
        ),
        AppListItem(
          title: l10n.scheduleSnoozeNextWeek,
          leadingIcon: AppIconType.clock,
          showChevron: false,
          showBottomBorder: false,
          onTap: () => Navigator.of(sheetCtx).pop(7),
        ),
      ],
    ),
  );
}

/// Payload submitted by [showVisitFeedbackSheet].
class VisitFeedbackSubmission {
  const VisitFeedbackSubmission({
    required this.rating,
    this.outcome,
    this.comments = '',
  });

  final int rating;
  final String? outcome;
  final String comments;
}

/// Opens the Visit Feedback bottom sheet matching `feedback()` in Batch 8 HTML.
Future<VisitFeedbackSubmission?> showVisitFeedbackSheet(
  BuildContext context, {
  required SiteVisitEntity visit,
}) {
  return showAppBottomSheet<VisitFeedbackSubmission>(
    context: context,
    builder: (_) => _VisitFeedbackSheetBody(visit: visit),
  );
}

class _VisitFeedbackSheetBody extends StatefulWidget {
  const _VisitFeedbackSheetBody({required this.visit});

  final SiteVisitEntity visit;

  @override
  State<_VisitFeedbackSheetBody> createState() =>
      _VisitFeedbackSheetBodyState();
}

class _VisitFeedbackSheetBodyState extends State<_VisitFeedbackSheetBody> {
  late int _rating;
  String? _outcome;
  late final TextEditingController _commentsCtrl;
  bool _showRatingError = false;

  @override
  void initState() {
    super.initState();
    _rating = widget.visit.rating;
    _outcome = widget.visit.outcome;
    _commentsCtrl = TextEditingController(text: widget.visit.comments);
  }

  @override
  void dispose() {
    _commentsCtrl.dispose();
    super.dispose();
  }

  void _save() {
    if (_rating <= 0) {
      setState(() => _showRatingError = true);
      return;
    }
    Navigator.of(context).pop(
      VisitFeedbackSubmission(
        rating: _rating,
        outcome: _outcome,
        comments: _commentsCtrl.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final styles = context.textStyles;
    final v = widget.visit;

    final outcomes = <String>[
      l10n.scheduleOutcomeInterested,
      l10n.scheduleOutcomeNeedsTime,
      l10n.scheduleOutcomeLowerPrice,
      l10n.scheduleOutcomeNotInterested,
    ];

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.scheduleFeedbackSheetTitle, style: styles.heading),
        const SizedBox(height: AppSpacing.xxs),
        Text(
          '${v.customerName} · ${v.propertyCode} · ${ScheduleFormatters.formatDay(v.visitDate)}',
          style: styles.caption,
        ),
        const SizedBox(height: AppSpacing.cardGap),
        Text(l10n.scheduleFeedbackPrompt, style: styles.bodyStrong),
        const SizedBox(height: AppSpacing.xs),
        Semantics(
          label: l10n.scheduleFeedbackRatingLabel,
          child: Row(
            children: List.generate(5, (index) {
              final starValue = index + 1;
              final active = starValue <= _rating;
              return Semantics(
                button: true,
                selected: starValue == _rating,
                label: l10n.scheduleFeedbackStarCount(starValue),
                child: InkWell(
                  onTap: () {
                    setState(() {
                      _rating = starValue;
                      _showRatingError = false;
                    });
                  },
                  borderRadius: BorderRadius.circular(AppRadii.control),
                  child: SizedBox(
                    width: AppSpacing.touchTarget,
                    height: AppSpacing.touchTarget,
                    child: Center(
                      child: AppIcon(
                        AppIconType.star,
                        size: AppSpacing.ratingStarLarge,
                        color: active ? colors.warning : colors.disabled,
                        fillColor: active ? colors.warning : null,
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
        if (_showRatingError)
          Padding(
            padding: const EdgeInsets.only(top: AppSpacing.xxs),
            child: Text(
              l10n.scheduleFeedbackRatingError,
              style: styles.caption.copyWith(color: colors.error),
            ),
          ),
        const SizedBox(height: AppSpacing.cardGap),
        Text(l10n.scheduleFeedbackOutcome, style: styles.bodyStrong),
        const SizedBox(height: AppSpacing.unit),
        Wrap(
          spacing: AppSpacing.unit,
          runSpacing: AppSpacing.unit,
          children: outcomes.map((option) {
            return AppFilterChip(
              label: option,
              selected: _outcome == option,
              onTap: () {
                setState(() {
                  _outcome = _outcome == option ? null : option;
                });
              },
            );
          }).toList(),
        ),
        const SizedBox(height: AppSpacing.screenMargin),
        AppTextField(
          label: l10n.scheduleFeedbackComments,
          controller: _commentsCtrl,
          maxLines: 2,
          helperText: l10n.scheduleFeedbackCommentsHelp,
        ),
        const SizedBox(height: AppSpacing.screenMargin),
        Row(
          children: [
            Expanded(
              child: AppButton(
                label: l10n.actionCancel,
                variant: AppButtonVariant.secondary,
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
            const SizedBox(width: AppSpacing.unit),
            Expanded(
              flex: 2,
              child: AppButton(
                label: l10n.scheduleFeedbackSave,
                onPressed: _save,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// Result returned when recording a brokerage part-payment (`MASTER_SPEC.md` §17).
class BrokeragePaymentSubmission {
  const BrokeragePaymentSubmission({
    required this.amountPaise,
    this.note = '',
  });

  final int amountPaise;
  final String note;
}

/// Opens a bottom sheet to record a full or partial payment against a brokerage deal.
Future<BrokeragePaymentSubmission?> showRecordBrokeragePaymentSheet(
  BuildContext context, {
  required BrokerageEntity record,
}) {
  return showAppBottomSheet<BrokeragePaymentSubmission>(
    context: context,
    builder: (_) => _RecordBrokeragePaymentBody(record: record),
  );
}

class _RecordBrokeragePaymentBody extends StatefulWidget {
  const _RecordBrokeragePaymentBody({required this.record});

  final BrokerageEntity record;

  @override
  State<_RecordBrokeragePaymentBody> createState() =>
      _RecordBrokeragePaymentBodyState();
}

class _RecordBrokeragePaymentBodyState
    extends State<_RecordBrokeragePaymentBody> {
  final TextEditingController _amountCtrl = TextEditingController();
  final TextEditingController _noteCtrl = TextEditingController();
  String? _amountError;

  @override
  void initState() {
    super.initState();
    final pendingRupees = (widget.record.pendingPaise / 100).round();
    if (pendingRupees > 0) {
      _amountCtrl.text = pendingRupees.toString();
    }
  }

  @override
  void dispose() {
    _amountCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    final l10n = context.l10n;
    final clean = _amountCtrl.text.replaceAll(',', '').trim();
    final rupees = double.tryParse(clean);
    if (rupees == null || rupees <= 0) {
      setState(() => _amountError = l10n.scheduleValidationEnterAboveZero);
      return;
    }
    final paise = (rupees * 100).round();
    if (paise > widget.record.pendingPaise) {
      setState(
        () => _amountError = l10n.brokeragePaymentExceedsPending(
          MoneyFormatter.formatPaise(widget.record.pendingPaise),
        ),
      );
      return;
    }
    Navigator.of(context).pop(
      BrokeragePaymentSubmission(
        amountPaise: paise,
        note: _noteCtrl.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final styles = context.textStyles;
    final b = widget.record;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.brokerageRecordPaymentTitle, style: styles.heading),
        const SizedBox(height: AppSpacing.xxs),
        Text(
          '${b.propertyCode} · ${l10n.brokerageStatPending}: ${MoneyFormatter.formatPaise(b.pendingPaise)}',
          style: styles.caption,
        ),
        const SizedBox(height: AppSpacing.screenMargin),
        AppTextField(
          label: l10n.brokerageAmountRupees,
          controller: _amountCtrl,
          requiredField: true,
          prefixText: '₹',
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          errorText: _amountError,
          onChanged: (_) {
            if (_amountError != null) setState(() => _amountError = null);
          },
        ),
        const SizedBox(height: AppSpacing.screenMargin),
        AppTextField(
          label: l10n.scheduleSectionNotes,
          controller: _noteCtrl,
          maxLines: 2,
        ),
        const SizedBox(height: AppSpacing.screenMargin),
        Row(
          children: [
            Expanded(
              child: AppButton(
                label: l10n.actionCancel,
                variant: AppButtonVariant.secondary,
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
            const SizedBox(width: AppSpacing.unit),
            Expanded(
              flex: 2,
              child: AppButton(
                label: l10n.brokerageRecordPayment,
                onPressed: _submit,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
