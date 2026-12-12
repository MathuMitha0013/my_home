import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/l10n.dart';
import '../../core/router/app_routes.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/money_formatter.dart';
import '../../core/widgets/widgets.dart';
import '../../domain/entities/schedule.dart';
import 'providers/schedule_providers.dart';
import 'schedule_form_screen.dart';
import 'utils/schedule_formatters.dart';
import 'widgets/schedule_sheets.dart';
import 'widgets/swipeable_reminder_row.dart';

/// Schedule hub (`Reminders`, `Visits`, `Brokerage`) matching `#v-m` in Batch 8.
class ScheduleScreen extends ConsumerStatefulWidget {
  const ScheduleScreen({super.key, this.initialTab = 0});

  final int initialTab;

  @override
  ConsumerState<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends ConsumerState<ScheduleScreen> {
  late int _tabIndex;
  late DateTime _selectedDate;
  bool _showAllReminders = false;

  @override
  void initState() {
    super.initState();
    _tabIndex = widget.initialTab.clamp(0, 2);
    _selectedDate = scheduleDateOnly(DateTime.now());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Sync initial date if overridden via [scheduleTodayProvider].
    final providerToday = ref.read(scheduleTodayProvider);
    if (_selectedDate == scheduleDateOnly(DateTime.now()) &&
        providerToday != _selectedDate) {
      _selectedDate = providerToday;
    }
  }

  Future<void> _openFormForTab({String? editId}) async {
    final kind = switch (_tabIndex) {
      0 => ScheduleFormKind.reminder,
      1 => ScheduleFormKind.visit,
      _ => ScheduleFormKind.brokerage,
    };
    await _openForm(kind, editId: editId);
  }

  Future<void> _openForm(ScheduleFormKind kind, {String? editId}) async {
    final result = await context.push<ScheduleFormResult>(
      AppRoutes.scheduleForm(
        kind,
        itemId: editId,
        date: _selectedDate,
      ),
    );
    if (result != null && mounted) {
      setState(() {
        _tabIndex = result.tabIndex;
        if (result.selectedDate != null) {
          _selectedDate = result.selectedDate!;
          _showAllReminders = false;
        }
      });
    }
  }

  Future<void> _toggleDone(ReminderEntity reminder) async {
    final l10n = context.l10n;
    final actions = ref.read(scheduleActionsProvider);
    final nextDone = !reminder.isDone;
    await actions.setReminderDone(
      reminder,
      nextDone,
      channelName: l10n.scheduleNotificationChannelName,
      channelDescription: l10n.scheduleNotificationChannelDesc,
    );
    if (!mounted || !nextDone) return;
    showAppSnackBar(
      context: context,
      message: l10n.scheduleMarkedDoneToast(reminder.title),
      actionLabel: l10n.actionUndo,
      onAction: () {
        actions.setReminderDone(
          reminder,
          false,
          channelName: l10n.scheduleNotificationChannelName,
          channelDescription: l10n.scheduleNotificationChannelDesc,
        );
      },
    );
  }

  Future<void> _snooze(ReminderEntity reminder) async {
    final l10n = context.l10n;
    final choice = await showSnoozeReminderSheet(context, reminder: reminder);
    if (choice == null || !mounted) return;
    final updated = await ref.read(scheduleActionsProvider).snoozeReminder(
          reminder,
          choice,
          channelName: l10n.scheduleNotificationChannelName,
          channelDescription: l10n.scheduleNotificationChannelDesc,
        );
    if (!mounted || updated == null) return;
    final timeStr = ScheduleFormatters.formatTime12h(updated.dueTime);
    final when = timeStr == null
        ? ScheduleFormatters.formatDay(updated.dueDate)
        : '${ScheduleFormatters.formatDay(updated.dueDate)}, $timeStr';
    showAppSnackBar(
      context: context,
      message: l10n.scheduleSnoozedToast(when),
    );
  }

  Future<void> _deleteReminder(ReminderEntity reminder) async {
    final l10n = context.l10n;
    final confirmed = await showAppConfirmDialog(
      context: context,
      title: l10n.scheduleDeleteReminderTitle(reminder.title),
      message: l10n.scheduleDeleteReminderBody,
      cancelLabel: l10n.actionCancel,
      confirmLabel: l10n.scheduleDeleteReminderConfirm,
      destructive: true,
    );
    if (confirmed != true || !mounted) return;
    await ref.read(scheduleActionsProvider).deleteReminder(reminder);
    if (!mounted) return;
    showAppSnackBar(
      context: context,
      message: l10n.scheduleReminderDeletedToast,
    );
  }

  Future<void> _deleteVisit(SiteVisitEntity visit) async {
    final l10n = context.l10n;
    final confirmed = await showAppConfirmDialog(
      context: context,
      title: l10n.scheduleDeleteVisitTitle(visit.customerName),
      message: l10n.scheduleDeleteVisitBody,
      cancelLabel: l10n.actionCancel,
      confirmLabel: l10n.scheduleDeleteVisitConfirm,
      destructive: true,
    );
    if (confirmed != true || !mounted) return;
    await ref.read(scheduleActionsProvider).deleteVisit(visit.id);
    if (!mounted) return;
    showAppSnackBar(
      context: context,
      message: l10n.scheduleVisitDeletedToast,
    );
  }

  Future<void> _deleteBrokerage(BrokerageEntity deal) async {
    final l10n = context.l10n;
    final confirmed = await showAppConfirmDialog(
      context: context,
      title: l10n.scheduleDeleteBrokerageTitle(deal.propertyCode),
      message: l10n.scheduleDeleteBrokerageBody,
      cancelLabel: l10n.actionCancel,
      confirmLabel: l10n.scheduleDeleteBrokerageConfirm,
      destructive: true,
    );
    if (confirmed != true || !mounted) return;
    await ref.read(scheduleActionsProvider).deleteBrokerage(deal.id);
    if (!mounted) return;
    showAppSnackBar(
      context: context,
      message: l10n.scheduleBrokerageDeletedToast,
    );
  }

  Future<void> _editFeedback(SiteVisitEntity visit) async {
    final l10n = context.l10n;
    final sub = await showVisitFeedbackSheet(context, visit: visit);
    if (sub == null || !mounted) return;
    await ref.read(scheduleRepositoryProvider).saveVisitFeedback(
          id: visit.id,
          rating: sub.rating,
          outcome: sub.outcome,
          comments: sub.comments,
        );
    if (!mounted) return;
    showAppSnackBar(
      context: context,
      message: l10n.scheduleFeedbackSavedToast(visit.customerName),
    );
  }

  Future<void> _recordPayment(BrokerageEntity record) async {
    final l10n = context.l10n;
    final sub = await showRecordBrokeragePaymentSheet(context, record: record);
    if (sub == null || !mounted) return;
    await ref.read(scheduleRepositoryProvider).recordPartPayment(
          brokerageId: record.id,
          amountPaise: sub.amountPaise,
          note: sub.note,
        );
    if (!mounted) return;
    showAppSnackBar(
      context: context,
      message: l10n.brokeragePaymentRecordedToast,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final today = ref.watch(scheduleTodayProvider);

    final remindersAsync = ref.watch(remindersListProvider);
    final visitsAsync = ref.watch(visitsListProvider);
    final brokerageAsync = ref.watch(brokerageSummaryProvider);
    final allBrokerages =
        ref.watch(brokeragesListProvider).asData?.value ??
            const <BrokerageEntity>[];

    final ctaLabel = switch (_tabIndex) {
      0 => l10n.scheduleAddReminder,
      1 => l10n.scheduleScheduleVisit,
      _ => l10n.scheduleAddBrokerage,
    };

    return Scaffold(
      backgroundColor: colors.bg,
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              title: l10n.scheduleTitle,
              subtitle: l10n.scheduleTodayDate(
                ScheduleFormatters.formatDay(today),
              ),
              leadingIcon: AppIconType.back,
              leadingTooltip: l10n.actionBack,
              onLeadingPressed: () {
                if (context.canPop()) {
                  context.pop();
                } else {
                  context.go(AppRoutes.home);
                }
              },
            ),
            AppTabs(
              labels: <String>[
                l10n.scheduleTabReminders,
                l10n.scheduleTabVisits,
                l10n.scheduleTabBrokerage,
              ],
              selectedIndex: _tabIndex,
              onChanged: (i) => setState(() => _tabIndex = i),
            ),
            if (_tabIndex == 0)
              _DateStrip(
                today: today,
                selectedDate: _selectedDate,
                showAll: _showAllReminders,
                reminders:
                    remindersAsync.asData?.value ?? const <ReminderEntity>[],
                onSelectDay: (d) {
                  setState(() {
                    _selectedDate = d;
                    _showAllReminders = false;
                  });
                },
              ),
            Expanded(
              child: switch (_tabIndex) {
                0 => remindersAsync.when(
                    loading: () => _buildLoading(),
                    error: (_, _) => _buildError(
                      context,
                      l10n.scheduleTabReminders.toLowerCase(),
                      () => ref.invalidate(remindersListProvider),
                    ),
                    data: (items) => _buildRemindersBody(
                      context,
                      today,
                      items,
                    ),
                  ),
                1 => visitsAsync.when(
                    loading: () => _buildLoading(),
                    error: (_, _) => _buildError(
                      context,
                      l10n.scheduleTabVisits.toLowerCase(),
                      () => ref.invalidate(visitsListProvider),
                    ),
                    data: (items) => _buildVisitsBody(context, today, items),
                  ),
                _ => brokerageAsync.when(
                    loading: () => _buildLoading(),
                    error: (_, _) => _buildError(
                      context,
                      l10n.scheduleTabBrokerage.toLowerCase(),
                      () => ref.invalidate(brokeragesListProvider),
                    ),
                    data: (summary) => _buildBrokerageBody(
                      context,
                      summary,
                      allBrokerages,
                    ),
                  ),
              },
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.screenMargin,
                vertical: AppSpacing.cardGap,
              ),
              decoration: BoxDecoration(
                color: colors.bg,
                border: Border(
                  top: BorderSide(
                    color: colors.border,
                    width: AppSpacing.borderWidth,
                  ),
                ),
              ),
              child: AppButton(
                label: ctaLabel,
                expanded: true,
                onPressed: _openFormForTab,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoading() {
    return ListView.separated(
      padding: const EdgeInsets.all(AppSpacing.screenMargin),
      itemCount: 3,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.unit),
      itemBuilder: (_, _) => const AppCard(
        child: AppListItemSkeleton(showBottomBorder: false),
      ),
    );
  }

  Widget _buildError(
    BuildContext context,
    String sectionLabel,
    VoidCallback onRetry,
  ) {
    final l10n = context.l10n;
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.screenMargin),
      children: [
        AppCard(
          child: AppErrorState(
            message: l10n.scheduleLoadError(sectionLabel),
            retryLabel: l10n.actionRetry,
            onRetry: onRetry,
          ),
        ),
      ],
    );
  }

  Widget _buildRemindersBody(
    BuildContext context,
    DateTime today,
    List<ReminderEntity> allItems,
  ) {
    final l10n = context.l10n;
    final styles = context.textStyles;

    if (allItems.isEmpty) {
      return ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.screenMargin,
          AppSpacing.unit,
          AppSpacing.screenMargin,
          AppSpacing.screenMargin,
        ),
        children: [
          AppCard(
            child: AppEmptyState(
              icon: AppIconType.calendar,
              message: l10n.scheduleEmptyReminders,
              actionLabel: l10n.scheduleAddReminder,
              onAction: _openFormForTab,
            ),
          ),
        ],
      );
    }

    final visible = allItems.where((r) {
      if (_showAllReminders) {
        final d = scheduleDateOnly(r.dueDate);
        return !d.isBefore(today) || (!r.isDone && d.isBefore(today));
      }
      return scheduleDateOnly(r.dueDate) == scheduleDateOnly(_selectedDate);
    }).toList();

    final selectedLabel = _showAllReminders
        ? l10n.scheduleAllUpcoming
        : ScheduleFormatters.formatDay(_selectedDate);

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screenMargin,
        AppSpacing.unit,
        AppSpacing.screenMargin,
        AppSpacing.screenMargin,
      ),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(selectedLabel, style: styles.bodyStrong),
            ),
            AppSegmentedControl<bool>(
              selectedValue: _showAllReminders,
              options: <AppSegmentOption<bool>>[
                AppSegmentOption(value: false, label: l10n.scheduleFilterDay),
                AppSegmentOption(value: true, label: l10n.scheduleFilterAll),
              ],
              onChanged: (v) => setState(() => _showAllReminders = v),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.unit),
        if (visible.isEmpty)
          AppCard(
            child: AppEmptyState(
              icon: AppIconType.calendar,
              message: l10n.scheduleEmptyDay(
                ScheduleFormatters.formatDay(_selectedDate),
              ),
              actionLabel: l10n.scheduleAddReminder,
              onAction: _openFormForTab,
            ),
          )
        else
          for (final type in ReminderType.values)
            ..._buildReminderGroup(
              context,
              today,
              type,
              visible.where((r) => r.type == type).toList(),
            ),
      ],
    );
  }

  List<Widget> _buildReminderGroup(
    BuildContext context,
    DateTime today,
    ReminderType type,
    List<ReminderEntity> group,
  ) {
    if (group.isEmpty) return const <Widget>[];
    final l10n = context.l10n;
    final styles = context.textStyles;

    return <Widget>[
      Padding(
        padding: const EdgeInsets.only(
          top: AppSpacing.unit,
          bottom: AppSpacing.xs,
        ),
        child: Text(
          ScheduleFormatters.reminderGroupLabel(l10n, type, group.length),
          style: styles.caption.copyWith(fontWeight: FontWeight.w600),
        ),
      ),
      for (final r in group)
        Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.unit),
          child: SwipeableReminderRow(
            key: ValueKey('rem_${r.id}'),
            reminder: r,
            today: today,
            showDatePrefix: _showAllReminders,
            onToggleDone: () => _toggleDone(r),
            onSnooze: () => _snooze(r),
            onDelete: () => _deleteReminder(r),
            onTap: () => _openForm(ScheduleFormKind.reminder, editId: r.id),
          ),
        ),
    ];
  }

  Widget _buildVisitsBody(
    BuildContext context,
    DateTime today,
    List<SiteVisitEntity> items,
  ) {
    final l10n = context.l10n;
    final styles = context.textStyles;
    final colors = context.colors;

    if (items.isEmpty) {
      return ListView(
        padding: const EdgeInsets.all(AppSpacing.screenMargin),
        children: [
          AppCard(
            child: AppEmptyState(
              icon: AppIconType.pin,
              message: l10n.scheduleEmptyVisits,
              actionLabel: l10n.scheduleScheduleVisit,
              onAction: _openFormForTab,
            ),
          ),
        ],
      );
    }

    final upcoming = items.where((v) => v.isUpcomingOn(today)).toList()
      ..sort((a, b) => a.visitDate.compareTo(b.visitDate));
    final past = items.where((v) => !v.isUpcomingOn(today)).toList()
      ..sort((a, b) => b.visitDate.compareTo(a.visitDate));

    Widget buildVisitCard(SiteVisitEntity v, bool isUpcoming) {
      final timeLabel =
          ScheduleFormatters.formatTime12h(v.visitTime) ?? v.visitTime;
      final canCompleteToday = isUpcoming && v.isScheduledToday(today);
      final needsFeedback = !isUpcoming && v.rating == 0;

      return Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.cardGap),
        child: AppCard(
          padding: const EdgeInsets.all(AppSpacing.cardGap),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(v.customerName, style: styles.bodyStrong),
                        const SizedBox(height: AppSpacing.xxs),
                        Text(
                          '${v.propertyCode} · ${ScheduleFormatters.formatDay(v.visitDate)}, $timeLabel',
                          style: styles.caption,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.unit),
                  if (isUpcoming)
                    AppStatusChip(
                      label: l10n.scheduleVisitUpcomingChip,
                      tone: AppChipTone.primary,
                    )
                  else if (v.rating > 0)
                    _SmallStarRating(rating: v.rating)
                  else
                    AppStatusChip(
                      label: l10n.scheduleVisitNoFeedbackChip,
                      tone: AppChipTone.neutral,
                    ),
                  const SizedBox(width: AppSpacing.xxs),
                  IconButton(
                    tooltip: l10n.actionEdit,
                    padding: EdgeInsets.zero,
                    visualDensity: VisualDensity.compact,
                    constraints: const BoxConstraints(
                      minWidth: 28,
                      minHeight: 28,
                    ),
                    onPressed: () => _openForm(
                      ScheduleFormKind.visit,
                      editId: v.id,
                    ),
                    icon: AppIcon(
                      AppIconType.edit,
                      size: AppSpacing.iconSmall,
                      color: colors.textSecondary,
                    ),
                  ),
                  IconButton(
                    tooltip: l10n.actionDelete,
                    padding: EdgeInsets.zero,
                    visualDensity: VisualDensity.compact,
                    constraints: const BoxConstraints(
                      minWidth: 28,
                      minHeight: 28,
                    ),
                    onPressed: () => _deleteVisit(v),
                    icon: AppIcon(
                      AppIconType.trash,
                      size: AppSpacing.iconSmall,
                      color: colors.error,
                    ),
                  ),
                ],
              ),
              if (v.outcome != null && v.outcome!.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.xs),
                Text(
                  v.outcome!,
                  style: styles.body.copyWith(color: colors.textSecondary),
                ),
              ],
              if (v.comments.trim().isNotEmpty) ...[
                const SizedBox(height: AppSpacing.xxs),
                Text(
                  v.comments,
                  style: styles.caption,
                ),
              ],
              if (canCompleteToday || needsFeedback) ...[
                const SizedBox(height: AppSpacing.unit),
                AppButton(
                  label: canCompleteToday
                      ? l10n.scheduleVisitMarkAndFeedback
                      : l10n.scheduleVisitAddFeedback,
                  variant: AppButtonVariant.secondary,
                  minHeight: AppSpacing.filterChipMinHeight,
                  onPressed: () => _editFeedback(v),
                ),
              ],
            ],
          ),
        ),
      );
    }

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screenMargin,
        AppSpacing.unit,
        AppSpacing.screenMargin,
        AppSpacing.screenMargin,
      ),
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.unit),
          child: Text(
            l10n.scheduleUpcomingSection(upcoming.length),
            style: styles.caption.copyWith(fontWeight: FontWeight.w600),
          ),
        ),
        if (upcoming.isEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.cardGap),
            child: Text(
              l10n.scheduleNoUpcomingVisits,
              style: styles.body.copyWith(color: colors.textSecondary),
            ),
          )
        else
          for (final v in upcoming) buildVisitCard(v, true),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.unit),
          child: Text(
            l10n.schedulePastSection(past.length),
            style: styles.caption.copyWith(fontWeight: FontWeight.w600),
          ),
        ),
        for (final v in past) buildVisitCard(v, false),
      ],
    );
  }

  Widget _buildBrokerageBody(
    BuildContext context,
    BrokerageSummary summary,
    List<BrokerageEntity> allDeals,
  ) {
    final l10n = context.l10n;
    final colors = context.colors;
    final styles = context.textStyles;

    if (allDeals.isEmpty) {
      return ListView(
        padding: const EdgeInsets.all(AppSpacing.screenMargin),
        children: [
          AppCard(
            child: AppEmptyState(
              icon: AppIconType.rupee,
              message: l10n.scheduleEmptyBrokerage,
              actionLabel: l10n.scheduleAddBrokerage,
              onAction: _openFormForTab,
            ),
          ),
        ],
      );
    }

    final selectedYear = ref.watch(brokerageYearFilterProvider);
    final selectedMonth = ref.watch(brokerageMonthFilterProvider);
    final years = allDeals.map((d) => d.dealDate.year).toSet().toList()
      ..sort((a, b) => b.compareTo(a));
    final monthKeys = allDeals
        .map((d) => (d.dealDate.year, d.dealDate.month))
        .toSet()
        .toList()
      ..sort((a, b) {
        final yCmp = b.$1.compareTo(a.$1);
        return yCmp != 0 ? yCmp : b.$2.compareTo(a.$2);
      });

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(AppSpacing.screenMargin),
      children: [
        if (monthKeys.length > 1 || years.length > 1) ...[
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                AppFilterChip(
                  label: l10n.brokerageAllTime,
                  selected: selectedYear == null && selectedMonth == null,
                  onTap: () {
                    ref.read(brokerageYearFilterProvider.notifier).select(null);
                    ref
                        .read(brokerageMonthFilterProvider.notifier)
                        .select(null);
                  },
                ),
                if (years.length > 1)
                  for (final y in years) ...[
                    const SizedBox(width: AppSpacing.unit),
                    AppFilterChip(
                      label: l10n.brokerageYearChipLabel(y),
                      selected: selectedYear == y && selectedMonth == null,
                      onTap: () {
                        ref
                            .read(brokerageYearFilterProvider.notifier)
                            .select(y);
                        ref
                            .read(brokerageMonthFilterProvider.notifier)
                            .select(null);
                      },
                    ),
                  ],
                for (final ym in monthKeys) ...[
                  const SizedBox(width: AppSpacing.unit),
                  AppFilterChip(
                    label: ScheduleFormatters.monthYearLabel(ym.$1, ym.$2),
                    selected:
                        selectedYear == ym.$1 && selectedMonth == ym.$2,
                    onTap: () {
                      ref
                          .read(brokerageYearFilterProvider.notifier)
                          .select(ym.$1);
                      ref
                          .read(brokerageMonthFilterProvider.notifier)
                          .select(ym.$2);
                    },
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.cardGap),
        ],
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: _BrokerageStatCard(
                  label: l10n.brokerageStatExpected,
                  value: MoneyFormatter.formatPaise(summary.totalExpectedPaise),
                  valueColor: colors.text,
                ),
              ),
              const SizedBox(width: AppSpacing.unit),
              Expanded(
                child: _BrokerageStatCard(
                  label: l10n.brokerageStatReceived,
                  value: MoneyFormatter.formatPaise(summary.totalReceivedPaise),
                  valueColor: colors.success,
                ),
              ),
              const SizedBox(width: AppSpacing.unit),
              Expanded(
                child: _BrokerageStatCard(
                  label: l10n.brokerageStatPending,
                  value: MoneyFormatter.formatPaise(summary.totalPendingPaise),
                  valueColor: colors.warning,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.unit),
        AppCard(
          padding: const EdgeInsets.all(AppSpacing.cardGap),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(l10n.brokerageCollectedSoFar, style: styles.body),
                  Text(
                    '${summary.collectedPercent}%',
                    style: styles.body.copyWith(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.unit),
              ClipRRect(
                borderRadius: BorderRadius.circular(AppRadii.chip),
                child: LinearProgressIndicator(
                  value: summary.collectedPercent / 100.0,
                  minHeight: AppSpacing.brokerageProgressHeight,
                  backgroundColor: colors.neutralTint,
                  valueColor: AlwaysStoppedAnimation<Color>(colors.success),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.screenMargin),
        Text(l10n.brokerageDealsHeading, style: styles.bodyStrong),
        const SizedBox(height: AppSpacing.unit),
        for (final deal in summary.deals)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.cardGap),
            child: _BrokerageDealCard(
              deal: deal,
              onRecordPayment: deal.pendingPaise > 0
                  ? () => _recordPayment(deal)
                  : null,
              onEdit: () => _openForm(
                ScheduleFormKind.brokerage,
                editId: deal.id,
              ),
              onDelete: () => _deleteBrokerage(deal),
            ),
          ),
      ],
    );
  }
}

class _DateStrip extends StatelessWidget {
  const _DateStrip({
    required this.today,
    required this.selectedDate,
    required this.showAll,
    required this.reminders,
    required this.onSelectDay,
  });

  final DateTime today;
  final DateTime selectedDate;
  final bool showAll;
  final List<ReminderEntity> reminders;
  final ValueChanged<DateTime> onSelectDay;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;
    final pendingDates = reminders
        .where((r) => !r.isDone)
        .map((r) => scheduleDateOnly(r.dueDate))
        .toSet();

    final start = today.subtract(const Duration(days: 5));
    final days = List<DateTime>.generate(
      14,
      (i) => start.add(Duration(days: i)),
    );

    return SizedBox(
      height: AppSpacing.scheduleDayHeight + AppSpacing.cardGap + AppSpacing.unit,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.screenMargin,
          AppSpacing.cardGap,
          AppSpacing.screenMargin,
          AppSpacing.unit,
        ),
        itemCount: days.length,
        separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.unit),
        itemBuilder: (context, index) {
          final day = days[index];
          final isToday = day == today;
          final isSelected = !showAll && day == selectedDate;
          final hasDot = pendingDates.contains(day);

          return Semantics(
            button: true,
            selected: isSelected,
            label: ScheduleFormatters.formatDay(day),
            child: InkWell(
              onTap: () => onSelectDay(day),
              borderRadius: BorderRadius.circular(AppRadii.control),
              child: Container(
                width: AppSpacing.scheduleDayWidth,
                constraints: const BoxConstraints(
                  minHeight: AppSpacing.scheduleDayHeight,
                ),
                decoration: BoxDecoration(
                  color: isSelected ? colors.primary : colors.surface,
                  borderRadius: BorderRadius.circular(AppRadii.control),
                  border: Border.all(
                    color: (isSelected || isToday)
                        ? colors.primary
                        : colors.border,
                    width: AppSpacing.borderWidth,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      ScheduleFormatters.weekdayShort(day),
                      style: styles.caption.copyWith(
                        color: isSelected
                            ? colors.onPrimary
                            : colors.textSecondary,
                      ),
                    ),
                    Text(
                      day.day.toString(),
                      style: styles.bodyStrong.copyWith(
                        fontWeight: FontWeight.w600,
                        color: isSelected ? colors.onPrimary : colors.text,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xxs),
                    if (hasDot)
                      Container(
                        width: AppSpacing.scheduleDayDot,
                        height: AppSpacing.scheduleDayDot,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isSelected ? colors.onPrimary : colors.primary,
                        ),
                      )
                    else
                      const SizedBox(height: AppSpacing.scheduleDayDot),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _SmallStarRating extends StatelessWidget {
  const _SmallStarRating({required this.rating});

  final int rating;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;

    return Semantics(
      label: l10n.scheduleFeedbackStarCount(rating),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(5, (index) {
          final filled = index < rating;
          return Padding(
            padding: const EdgeInsets.only(left: 2),
            child: AppIcon(
              AppIconType.star,
              size: AppSpacing.iconAuto,
              color: colors.warning,
              fillColor: filled ? colors.warning : null,
            ),
          );
        }),
      ),
    );
  }
}

class _BrokerageStatCard extends StatelessWidget {
  const _BrokerageStatCard({
    required this.label,
    required this.value,
    required this.valueColor,
  });

  final String label;
  final String value;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    final styles = context.textStyles;

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.cardGap),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(label, style: styles.caption),
          const SizedBox(height: AppSpacing.xxs),
          Text(
            value,
            style: styles.bodyStrong.copyWith(
              fontWeight: FontWeight.w600,
              color: valueColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _BrokerageDealCard extends StatelessWidget {
  const _BrokerageDealCard({
    required this.deal,
    this.onRecordPayment,
    this.onEdit,
    this.onDelete,
  });

  final BrokerageEntity deal;
  final VoidCallback? onRecordPayment;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final styles = context.textStyles;

    final rateLabel = deal.commissionType == BrokerageCommissionType.percentage
        ? '${deal.percentageRate == deal.percentageRate.roundToDouble() ? deal.percentageRate.toInt() : deal.percentageRate}%'
        : l10n.scheduleCalcFixed;
    final latestPaymentDate = deal.partPayments.isNotEmpty
        ? deal.partPayments.last.paidDate
        : deal.dealDate;

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.cardGap),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${deal.propertyCode} · ${ScheduleFormatters.payerLabel(l10n, deal.payer)}',
                      style: styles.bodyStrong,
                    ),
                    const SizedBox(height: AppSpacing.xxs),
                    Text(
                      '${l10n.brokerageSalePriceSummary(MoneyFormatter.formatPaise(deal.salePricePaise), rateLabel)} · ${ScheduleFormatters.formatDay(latestPaymentDate)}',
                      style: styles.caption,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.unit),
              AppStatusChip(
                label:
                    ScheduleFormatters.brokerageStatusLabel(l10n, deal.status),
                tone: ScheduleFormatters.brokerageStatusTone(deal.status),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.unit),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.scheduleSectionBrokerage,
                style: styles.body.copyWith(color: colors.textSecondary),
              ),
              Text(
                MoneyFormatter.formatPaise(deal.expectedPaise),
                style: styles.bodyStrong.copyWith(fontWeight: FontWeight.w600),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xxs),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.brokerageStatReceived,
                style: styles.body.copyWith(color: colors.textSecondary),
              ),
              Text(
                MoneyFormatter.formatPaise(deal.totalReceivedPaise),
                style: styles.body,
              ),
            ],
          ),
          if (deal.pendingPaise > 0) ...[
            const SizedBox(height: AppSpacing.xxs),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.brokerageStatPending,
                  style: styles.body.copyWith(color: colors.textSecondary),
                ),
                Text(
                  MoneyFormatter.formatPaise(deal.pendingPaise),
                  style: styles.body.copyWith(
                    color: colors.warning,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
          if (deal.notes.trim().isNotEmpty) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(deal.notes, style: styles.caption),
          ],
          if (onRecordPayment != null || onEdit != null || onDelete != null) ...[
            const SizedBox(height: AppSpacing.unit),
            Row(
              children: [
                if (onRecordPayment != null)
                  Expanded(
                    child: AppButton(
                      label: l10n.brokerageRecordPayment,
                      variant: AppButtonVariant.secondary,
                      minHeight: AppSpacing.filterChipMinHeight,
                      onPressed: onRecordPayment,
                    ),
                  )
                else
                  const Spacer(),
                if (onEdit != null) ...[
                  const SizedBox(width: AppSpacing.unit),
                  IconButton(
                    tooltip: l10n.actionEdit,
                    onPressed: onEdit,
                    icon: AppIcon(
                      AppIconType.edit,
                      size: AppSpacing.iconSmall,
                      color: colors.textSecondary,
                    ),
                  ),
                ],
                if (onDelete != null)
                  IconButton(
                    tooltip: l10n.actionDelete,
                    onPressed: onDelete,
                    icon: AppIcon(
                      AppIconType.trash,
                      size: AppSpacing.iconSmall,
                      color: colors.error,
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
