import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/l10n.dart';
import '../../core/router/app_routes.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/money_formatter.dart';
import '../../core/widgets/widgets.dart';
import '../../domain/entities/property.dart';
import '../../domain/entities/property_enums.dart';
import '../../domain/entities/schedule.dart';
import '../properties/providers/property_providers.dart';
import '../properties/utils/property_formatters.dart';
import '../reminders/providers/schedule_providers.dart';
import '../reminders/utils/schedule_formatters.dart';
import '../settings/providers/settings_providers.dart';

/// Clock callback for time-of-day dashboard greetings (overridable in tests).
final homeClockProvider = Provider<DateTime Function()>((_) => DateTime.now);

/// Home dashboard matching `#v-home` in `MY HOME batch 1_ launch and home.html`.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  String _greetingText(AppLocalizations l10n, DateTime now, String name) {
    final trimmed = name.trim();
    final hour = now.hour;
    if (hour >= 5 && hour < 12) {
      return trimmed.isEmpty
          ? l10n.homeGreetingMorning
          : l10n.homeGreeting(trimmed);
    }
    if (hour >= 12 && hour < 17) {
      return trimmed.isEmpty
          ? l10n.homeGreetingAfternoon
          : l10n.homeGreetingAfternoonNamed(trimmed);
    }
    return trimmed.isEmpty
        ? l10n.homeGreetingEvening
        : l10n.homeGreetingEveningNamed(trimmed);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final l10n = context.l10n;
    final summaryAsync = ref.watch(dashboardSummaryProvider);

    final todayLabel = PropertyFormatters.formatDate(DateTime.now().toUtc());

    return Scaffold(
      backgroundColor: colors.bg,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Expanded(
              child: summaryAsync.when(
                loading: () => _buildContent(
                  context,
                  ref,
                  todayLabel: todayLabel,
                  summary: null,
                  isLoading: true,
                ),
                error: (err, _) => _buildContent(
                  context,
                  ref,
                  todayLabel: todayLabel,
                  summary: null,
                  hasError: true,
                ),
                data: (summary) => _buildContent(
                  context,
                  ref,
                  todayLabel: todayLabel,
                  summary: summary,
                ),
              ),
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
                label: l10n.actionAddProperty,
                expanded: true,
                onPressed: () => showChooseCategorySheet(context),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    WidgetRef ref, {
    required String todayLabel,
    required DashboardSummary? summary,
    bool isLoading = false,
    bool hasError = false,
  }) {
    final colors = context.colors;
    final styles = context.textStyles;
    final l10n = context.l10n;

    final liveAgentName = ref.watch(settingsProvider).agentName.trim();
    final summaryName = (summary?.agentName ?? '').trim();
    final agentName = liveAgentName.isNotEmpty ? liveAgentName : summaryName;
    final greeting = _greetingText(l10n, ref.watch(homeClockProvider)(), agentName);
    final stats = [
      (l10n.homeStatTotal, summary?.totalCount ?? 0),
      (l10n.homeStatAvailable, summary?.availableCount ?? 0),
      (l10n.homeStatSold, summary?.soldCount ?? 0),
      (l10n.homeStatShortlisted, summary?.shortlistedCount ?? 0),
      (l10n.homeStatCustomers, summary?.customerCount ?? 0),
    ];

    const categories = <PropertyCategoryType>[
      PropertyCategoryType.land,
      PropertyCategoryType.plots,
      PropertyCategoryType.houses,
      PropertyCategoryType.apartments,
      PropertyCategoryType.rentals,
      PropertyCategoryType.commercial,
    ];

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
          padding: const EdgeInsets.only(bottom: AppSpacing.screenMargin),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(todayLabel, style: styles.caption),
              const SizedBox(height: AppSpacing.xxs),
              Text(
                greeting,
                style: styles.heading,
              ),
            ],
          ),
        ),
        Material(
          color: colors.surface,
          borderRadius: BorderRadius.circular(AppRadii.control),
          child: InkWell(
            onTap: () => context.go(AppRoutes.search),
            borderRadius: BorderRadius.circular(AppRadii.control),
            child: Container(
              constraints: const BoxConstraints(minHeight: AppSpacing.touchTarget),
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.cardGap),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppRadii.control),
                border: Border.all(
                  color: colors.border,
                  width: AppSpacing.borderWidth,
                ),
              ),
              child: Row(
                children: [
                  AppIcon(
                    AppIconType.search,
                    size: AppSpacing.iconSmall,
                    color: colors.textSecondary,
                  ),
                  const SizedBox(width: AppSpacing.unit),
                  Expanded(
                    child: Text(
                      l10n.homeSearchHint,
                      style: styles.body.copyWith(color: colors.textSecondary),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.screenMargin),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: List.generate(stats.length, (i) {
                final item = stats[i];
                return Padding(
                  padding: EdgeInsets.only(
                    right: i < stats.length - 1 ? AppSpacing.cardGap : 0,
                  ),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minWidth: 108),
                    child: AppCard(
                      padding: const EdgeInsets.all(AppSpacing.cardGap),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(item.$1, style: styles.caption),
                          const SizedBox(height: AppSpacing.xxs),
                          Text(
                            item.$2.toString(),
                            style: styles.title,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.section),
        AppSectionHeader(title: l10n.homeCategories),
        _buildCategoryGrid(context, ref, categories, colors, styles, l10n),
        const SizedBox(height: AppSpacing.section),
        AppSectionHeader(
          title: l10n.homeRecentlyAdded,
          actionLabel: (!isLoading && !hasError && (summary?.recentProperties.isNotEmpty ?? false))
              ? l10n.actionSeeAll
              : null,
          onActionTap: () {
            ref.read(selectedCategoryFilterProvider.notifier).select(null);
            context.go(AppRoutes.properties);
          },
        ),
        _buildRecentProperties(
          context,
          ref,
          summary: summary,
          isLoading: isLoading,
          hasError: hasError,
        ),
        const SizedBox(height: AppSpacing.section),
        AppSectionHeader(
          title: l10n.homeUpcomingReminders,
          actionLabel: l10n.actionSeeAll,
          onActionTap: () => context.push(AppRoutes.schedule),
        ),
        _buildReminders(
          context,
          ref,
          summary: summary,
          isLoading: isLoading,
          hasError: hasError,
        ),
      ],
    );
  }

  Widget _buildCategoryGrid(
    BuildContext context,
    WidgetRef ref,
    List<PropertyCategoryType> categories,
    AppColors colors,
    AppTextStyles styles,
    AppLocalizations l10n,
  ) {
    Widget tile(PropertyCategoryType cat) {
      final label = PropertyFormatters.categoryLabel(l10n, cat);
      final isSingleWord = !label.contains(' ');
      final labelStyle = styles.body.copyWith(fontWeight: FontWeight.w500);

      return AppCard(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.unit + AppSpacing.xxs,
          vertical: AppSpacing.cardGap,
        ),
        onTap: () {
          ref.read(selectedCategoryFilterProvider.notifier).select(cat);
          context.go(AppRoutes.properties);
        },
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 56),
          child: Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: colors.primaryTint,
                  borderRadius: BorderRadius.circular(AppRadii.control),
                ),
                child: Center(
                  child: AppIcon(
                    PropertyFormatters.categoryIcon(cat),
                    size: AppSpacing.iconSmall,
                    color: colors.primary,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.unit),
              Expanded(
                child: isSingleWord
                    ? FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          label,
                          maxLines: 1,
                          softWrap: false,
                          style: labelStyle,
                        ),
                      )
                    : Text(
                        label,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: labelStyle,
                      ),
              ),
            ],
          ),
        ),
      );
    }

    return Column(
      children: [
        for (var row = 0; row < categories.length; row += 2) ...[
          if (row > 0) const SizedBox(height: AppSpacing.cardGap),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: tile(categories[row])),
                const SizedBox(width: AppSpacing.cardGap),
                Expanded(child: tile(categories[row + 1])),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildRecentProperties(
    BuildContext context,
    WidgetRef ref, {
    required DashboardSummary? summary,
    required bool isLoading,
    required bool hasError,
  }) {
    final l10n = context.l10n;

    if (isLoading) {
      return const Column(
        children: [
          AppPropertyCardSkeleton(),
          SizedBox(height: AppSpacing.cardGap),
          AppPropertyCardSkeleton(),
        ],
      );
    }

    if (hasError) {
      return AppCard(
        child: AppErrorState(
          message: l10n.errorLoadPropertiesMessage,
          retryLabel: l10n.actionRetry,
          onRetry: () => ref.invalidate(dashboardSummaryProvider),
        ),
      );
    }

    final recent = summary?.recentProperties ?? const <PropertyEntity>[];
    if (recent.isEmpty) {
      return AppCard(
        child: AppEmptyState(
          icon: AppIconType.building,
          message: l10n.emptyPropertiesMessage,
        ),
      );
    }

    return Column(
      children: List.generate(recent.length, (i) {
        final p = recent[i];
        return Padding(
          padding: EdgeInsets.only(
            bottom: i < recent.length - 1 ? AppSpacing.cardGap : 0,
          ),
          child: AppPropertyCard(
            code: p.code,
            title: p.name,
            location: p.locationDisplay,
            areaText: PropertyFormatters.areaSummary(l10n, p),
            priceText: MoneyFormatter.formatPaise(p.askingPricePaise),
            unitPriceText: PropertyFormatters.unitPriceSummary(l10n, p),
            statusLabel: PropertyFormatters.statusLabel(l10n, p.status),
            statusTone: PropertyFormatters.statusTone(p.status),
            isFavorite: p.isFavorite,
            compactPhoto: true,
            showLocationPin: false,
            onFavoriteToggle: () => ref.read(toggleFavoriteUseCaseProvider)(p.id),
            onTap: () => context.push(AppRoutes.propertyDetail(p.id)),
          ),
        );
      }),
    );
  }

  Widget _buildReminders(
    BuildContext context,
    WidgetRef ref, {
    required DashboardSummary? summary,
    required bool isLoading,
    required bool hasError,
  }) {
    final l10n = context.l10n;
    final today = ref.watch(scheduleTodayProvider);
    final liveRemindersAsync = ref.watch(remindersListProvider);

    if (isLoading || liveRemindersAsync.isLoading) {
      return const AppCard(
        child: AppListItemSkeleton(showBottomBorder: false),
      );
    }

    if (hasError || liveRemindersAsync.hasError) {
      return AppCard(
        child: AppErrorState(
          message: l10n.homeRemindersError,
        ),
      );
    }

    final livePending = (liveRemindersAsync.asData?.value ??
            const <ReminderEntity>[])
        .where((r) => !r.isDone)
        .toList()
      ..sort((a, b) => a.dueDate.compareTo(b.dueDate));

    final overdueCount = livePending.where((r) => r.isOverdueOn(today)).length;
    final visible = livePending.take(3).toList();
    if (visible.isEmpty) {
      return AppCard(
        child: AppEmptyState(
          icon: AppIconType.calendar,
          message: l10n.homeNoReminders,
          actionLabel: l10n.homeAddReminder,
          onAction: () => context.push(
            AppRoutes.scheduleForm(ScheduleFormKind.reminder),
          ),
        ),
      );
    }

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (overdueCount > 0)
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.cardGap,
                AppSpacing.unit,
                AppSpacing.cardGap,
                AppSpacing.xxs,
              ),
              child: AppStatusChip(
                label: l10n.homeOverdueCountBadge(overdueCount),
                tone: AppChipTone.error,
              ),
            ),
          ...List.generate(visible.length, (i) {
            final r = visible[i];
            final datePrefix = r.dueDate == today
                ? l10n.scheduleFilterDay
                : ScheduleFormatters.formatDay(r.dueDate);
            final timeStr = ScheduleFormatters.formatTime12h(r.dueTime) ??
                l10n.scheduleAllDay;
            final isOverdue = r.isOverdueOn(today);
            final parts = <String>[
              if (r.dueDate == today) timeStr else '$datePrefix · $timeStr',
              if (r.notes.isNotEmpty) r.notes,
            ];
            return AppListItem(
              title: r.title,
              subtitle: parts.join(' · '),
              leadingIcon: ScheduleFormatters.reminderIcon(r.type),
              trailing: isOverdue
                  ? AppStatusChip(
                      label: l10n.scheduleOverdue,
                      tone: AppChipTone.error,
                    )
                  : null,
              showBottomBorder: i < visible.length - 1,
              onTap: () => context.push(AppRoutes.schedule),
            );
          }),
        ],
      ),
    );
  }
}
