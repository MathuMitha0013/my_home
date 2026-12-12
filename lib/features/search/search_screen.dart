import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/l10n.dart';
import '../../core/router/app_routes.dart';
import '../../core/router/shell_screen.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/money_formatter.dart';
import '../../core/widgets/widgets.dart';
import '../../domain/entities/property.dart';
import '../../domain/entities/property_enums.dart';
import '../../domain/services/property_search_service.dart';
import '../properties/providers/property_providers.dart';
import '../properties/utils/property_formatters.dart';
import 'providers/search_providers.dart';
import 'widgets/search_filter_sheet.dart';

/// Search & multi-criteria filter screen matching `#v-s` in `MY HOME batch 6_ search and compare.html`.
class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  static const int _pageSize = 25;
  late final TextEditingController _queryCtrl;
  Timer? _debounce;
  int _pageLimit = _pageSize;

  @override
  void initState() {
    super.initState();
    _queryCtrl = TextEditingController(text: ref.read(searchQueryProvider));
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _queryCtrl.dispose();
    super.dispose();
  }

  void _onQueryChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      if (mounted) {
        _pageLimit = _pageSize;
        ref.read(searchQueryProvider.notifier).setQuery(value);
      }
    });
    setState(() {});
  }

  void _applyImmediateQuery(String value) {
    _debounce?.cancel();
    _queryCtrl.text = value;
    _queryCtrl.selection = TextSelection.collapsed(offset: value.length);
    _pageLimit = _pageSize;
    ref.read(searchQueryProvider.notifier).setQuery(value);
    setState(() {});
  }

  void _submitQuery(String value) {
    _debounce?.cancel();
    ref.read(searchQueryProvider.notifier).setQuery(value);
    if (value.trim().isNotEmpty) {
      ref.read(recentSearchesProvider.notifier).addQuery(value);
      showAppSnackBar(
        context: context,
        message: context.l10n.searchSavedRecent,
        actionLabel: context.l10n.actionDismiss,
      );
    }
  }

  void _syncSelectionNavVisibility(List<String> selectedIds) {
    final notifier = ref.read(hideShellNavProvider.notifier);
    final shouldHide = selectedIds.isNotEmpty;
    if (ref.read(hideShellNavProvider) != shouldHide) {
      Future.microtask(() => notifier.setHidden(shouldHide));
    }
  }

  void _toggleCompare(PropertyEntity p) {
    final ok = ref.read(compareSelectionProvider.notifier).toggle(p.id);
    if (!ok) {
      showAppSnackBar(
        context: context,
        message: context.l10n.searchCompareLimitMsg,
        actionLabel: context.l10n.actionDismiss,
      );
    }
  }

  Future<void> _openFilterSheet() async {
    final allProps = ref.read(propertiesListProvider).asData?.value ??
        const <PropertyEntity>[];
    final currentFilters = ref.read(searchFiltersProvider);
    final currentQuery = ref.read(searchQueryProvider);
    final sortOrder = ref.read(searchSortOrderProvider);
    final service = ref.read(propertySearchServiceProvider);

    final updated = await showSearchFiltersSheet(
      context,
      initial: currentFilters,
      allProperties: allProps,
      currentQuery: currentQuery,
      sortOrder: sortOrder,
      service: service,
    );
    if (updated != null && mounted) {
      setState(() => _pageLimit = _pageSize);
      ref.read(searchFiltersProvider.notifier).setFilters(updated);
    }
  }

  Future<void> _openSortSheet() async {
    final l10n = context.l10n;
    final current = ref.read(searchSortOrderProvider);
    const options = PropertySortOrder.values;

    final chosen = await showAppBottomSheet<PropertySortOrder>(
      context: context,
      title: l10n.sortBy,
      builder: (ctx) => Column(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(options.length, (i) {
          final order = options[i];
          return AppListItem(
            title: PropertyFormatters.sortLabel(l10n, order),
            showChevron: false,
            showBottomBorder: i < options.length - 1,
            trailing: order == current
                ? AppIcon(
                    AppIconType.check,
                    size: AppSpacing.iconSmall,
                    color: ctx.colors.primary,
                  )
                : null,
            onTap: () => Navigator.of(ctx).pop(order),
          );
        }),
      ),
    );
    if (chosen != null) {
      ref.read(searchSortOrderProvider.notifier).select(chosen);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;
    final l10n = context.l10n;

    final query = ref.watch(searchQueryProvider);
    final filters = ref.watch(searchFiltersProvider);
    final sortOrder = ref.watch(searchSortOrderProvider);
    final recent = ref.watch(recentSearchesProvider);
    final selectedIds = ref.watch(compareSelectionProvider);
    final resultsAsync = ref.watch(searchResultsProvider);

    _syncSelectionNavVisibility(selectedIds);

    final isActive =
        query.trim().isNotEmpty || _queryCtrl.text.trim().isNotEmpty || !filters.isEmpty;
    final filterCount = filters.activeFilterCount;

    return Scaffold(
      backgroundColor: colors.bg,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenMargin,
                AppSpacing.unit,
                AppSpacing.unit,
                AppSpacing.unit,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      constraints: const BoxConstraints(
                        minHeight: AppSpacing.touchTarget,
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.cardGap,
                      ),
                      decoration: BoxDecoration(
                        color: colors.surface,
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
                            child: Semantics(
                              textField: true,
                              label: l10n.searchSemanticLabel,
                              child: TextField(
                                controller: _queryCtrl,
                                textInputAction: TextInputAction.search,
                                style: styles.bodyStrong.copyWith(
                                  fontWeight: FontWeight.w400,
                                ),
                                decoration: InputDecoration(
                                  border: InputBorder.none,
                                  isDense: true,
                                  hintText: l10n.searchHint,
                                  hintStyle: styles.body.copyWith(
                                    color: colors.disabled,
                                  ),
                                ),
                                onChanged: _onQueryChanged,
                                onSubmitted: _submitQuery,
                              ),
                            ),
                          ),
                          if (_queryCtrl.text.isNotEmpty)
                            AppIconButton(
                              icon: AppIconType.close,
                              tooltip: l10n.searchClear,
                              iconColor: colors.textSecondary,
                              onPressed: () => _applyImmediateQuery(''),
                            ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      AppIconButton(
                        icon: AppIconType.sliders,
                        tooltip: l10n.searchFilters,
                        onPressed: _openFilterSheet,
                      ),
                      if (filterCount > 0)
                        Positioned(
                          top: 4,
                          right: 2,
                          child: Container(
                            constraints: const BoxConstraints(
                              minWidth: AppSpacing.filterBadgeSize,
                              minHeight: AppSpacing.filterBadgeSize,
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            decoration: BoxDecoration(
                              color: colors.primary,
                              borderRadius: BorderRadius.circular(
                                AppSpacing.filterBadgeSize / 2,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              filterCount.toString(),
                              style: styles.caption.copyWith(
                                color: colors.onPrimary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
            if (!filters.isEmpty) _buildActiveFilterChips(context, filters),
            if (isActive)
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  0,
                  AppSpacing.unit,
                  AppSpacing.xs,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      resultsAsync.isLoading
                          ? l10n.searchSearching
                          : l10n.searchResultsCount(
                              resultsAsync.asData?.value.length ?? 0,
                            ),
                      style: styles.caption,
                    ),
                    InkWell(
                      onTap: _openSortSheet,
                      borderRadius: BorderRadius.circular(AppRadii.chip),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.unit,
                          vertical: AppSpacing.xs,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            AppIcon(
                              AppIconType.sort,
                              size: AppSpacing.iconSmall,
                              color: colors.primary,
                            ),
                            const SizedBox(width: AppSpacing.xs),
                            Text(
                              PropertyFormatters.sortLabel(l10n, sortOrder),
                              style: styles.body.copyWith(
                                color: colors.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            Expanded(
              child: isActive
                  ? _buildResultsBody(
                      context,
                      resultsAsync,
                      query: query,
                      selectedIds: selectedIds,
                    )
                  : _buildRecentBody(context, recent),
            ),
            if (selectedIds.isNotEmpty)
              _buildCompareTray(context, selectedIds),
          ],
        ),
      ),
    );
  }

  Widget _buildActiveFilterChips(
    BuildContext context,
    PropertyFilterCriteria filters,
  ) {
    final l10n = context.l10n;
    final colors = context.colors;
    final styles = context.textStyles;

    final chips = <Widget>[
      for (final c in filters.categories)
        _RemovableFilterChip(
          label: PropertyFormatters.categoryLabel(l10n, c),
          onRemove: () =>
              ref.read(searchFiltersProvider.notifier).removeCategory(c),
        ),
      for (final d in filters.districts)
        _RemovableFilterChip(
          label: d,
          onRemove: () =>
              ref.read(searchFiltersProvider.notifier).removeDistrict(d),
        ),
      for (final s in filters.statuses)
        _RemovableFilterChip(
          label: PropertyFormatters.statusLabel(l10n, s),
          onRemove: () =>
              ref.read(searchFiltersProvider.notifier).removeStatus(s),
        ),
      if (filters.hasPriceFilter)
        _RemovableFilterChip(
          label:
              '${filters.minPricePaise != null && filters.minPricePaise! > 0 ? MoneyFormatter.formatPaise(filters.minPricePaise!) : l10n.filterAny} ${l10n.customerBudgetRange('', '').trim()} ${filters.maxPricePaise != null && filters.maxPricePaise! > 0 ? MoneyFormatter.formatPaise(filters.maxPricePaise!) : l10n.filterAny}',
          onRemove: () =>
              ref.read(searchFiltersProvider.notifier).clearPrice(),
        ),
      if (filters.hasLocationQuery)
        _RemovableFilterChip(
          label: filters.locationQuery.trim(),
          onRemove: () =>
              ref.read(searchFiltersProvider.notifier).clearLocationQuery(),
        ),
      if (filters.hasAreaFilter)
        _RemovableFilterChip(
          label: l10n.filterAreaRange,
          onRemove: () =>
              ref.read(searchFiltersProvider.notifier).clearArea(),
        ),
      for (final f in filters.facings)
        _RemovableFilterChip(
          label: PropertyFormatters.facingLabel(l10n, f),
          onRemove: () =>
              ref.read(searchFiltersProvider.notifier).removeFacing(f),
        ),
      if (filters.bankLoanOnly)
        _RemovableFilterChip(
          label: l10n.filterBankLoanOnly,
          onRemove: () =>
              ref.read(searchFiltersProvider.notifier).clearBankLoanOnly(),
        ),
      if (filters.legalDocsAvailableOnly)
        _RemovableFilterChip(
          label: l10n.filterLegalDocsOnly,
          onRemove: () =>
              ref.read(searchFiltersProvider.notifier).clearLegalDocsOnly(),
        ),
      if (filters.hasDateFilter)
        _RemovableFilterChip(
          label: l10n.filterAddedDate,
          onRemove: () =>
              ref.read(searchFiltersProvider.notifier).clearDateRange(),
        ),
      if (filters.activeFilterCount > 1)
        AppButton(
          label: l10n.searchClearAll,
          variant: AppButtonVariant.text,
          minHeight: AppSpacing.filterChipMinHeight,
          onPressed: () => ref.read(searchFiltersProvider.notifier).resetAll(),
        ),
    ];

    return Container(
      height: 48,
      padding: const EdgeInsets.only(bottom: AppSpacing.unit),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.screenMargin,
        ),
        itemCount: chips.length,
        separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.unit),
        itemBuilder: (_, i) => Theme(
          data: Theme.of(context),
          child: DefaultTextStyle(
            style: styles.body.copyWith(color: colors.primary),
            child: chips[i],
          ),
        ),
      ),
    );
  }

  Widget _buildRecentBody(BuildContext context, List<String> recent) {
    final l10n = context.l10n;
    final colors = context.colors;

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screenMargin,
        AppSpacing.xs,
        AppSpacing.screenMargin,
        AppSpacing.section,
      ),
      children: [
        AppSectionHeader(
          title: l10n.searchRecentTitle,
          actionLabel: recent.isNotEmpty ? l10n.searchClearAll : null,
          onActionTap: () =>
              ref.read(recentSearchesProvider.notifier).clearAll(),
        ),
        if (recent.isEmpty)
          AppCard(
            child: AppEmptyState(
              icon: AppIconType.search,
              message: l10n.searchNoRecent,
            ),
          )
        else
          AppCard(
            child: Column(
              children: List.generate(recent.length, (i) {
                final q = recent[i];
                return AppListItem(
                  leadingIcon: AppIconType.clock,
                  title: q,
                  showChevron: false,
                  showBottomBorder: i < recent.length - 1,
                  trailing: AppIconButton(
                    icon: AppIconType.close,
                    tooltip: l10n.searchRemoveRecent(q),
                    iconColor: colors.textSecondary,
                    onPressed: () =>
                        ref.read(recentSearchesProvider.notifier).removeAt(i),
                  ),
                  onTap: () => _applyImmediateQuery(q),
                );
              }),
            ),
          ),
      ],
    );
  }

  Widget _buildResultsBody(
    BuildContext context,
    AsyncValue<List<PropertyEntity>> resultsAsync, {
    required String query,
    required List<String> selectedIds,
  }) {
    final l10n = context.l10n;

    return resultsAsync.when(
      loading: () => ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(AppSpacing.screenMargin),
        itemCount: 3,
        separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.cardGap),
        itemBuilder: (_, _) => const AppPropertyCardSkeleton(),
      ),
      error: (_, _) => ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(AppSpacing.screenMargin),
        children: [
          AppCard(
            child: AppErrorState(
              message: l10n.searchError,
              retryLabel: l10n.actionRetry,
              onRetry: () => ref.invalidate(propertiesListProvider),
            ),
          ),
        ],
      ),
      data: (items) {
        if (items.isEmpty) {
          final msg = query.trim().isNotEmpty
              ? l10n.searchNoMatchesQuery(query.trim())
              : l10n.searchNoMatchesFilters;
          return ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(AppSpacing.screenMargin),
            children: [
              AppCard(
                child: AppEmptyState(
                  icon: AppIconType.search,
                  message: msg,
                  actionLabel: l10n.searchClearFiltersBtn,
                  onAction: () {
                    _applyImmediateQuery('');
                    ref.read(searchFiltersProvider.notifier).resetAll();
                  },
                ),
              ),
            ],
          );
        }

        final visibleItems = items.length > _pageLimit
            ? items.sublist(0, _pageLimit)
            : items;
        final hasMore = items.length > visibleItems.length;

        return ListView.separated(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.screenMargin,
            AppSpacing.unit,
            AppSpacing.screenMargin,
            AppSpacing.section,
          ),
          itemCount: visibleItems.length + (hasMore ? 1 : 0),
          separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.cardGap),
          itemBuilder: (context, i) {
            if (i >= visibleItems.length) {
              return AppButton(
                label: l10n.searchShowMore(items.length - visibleItems.length),
                variant: AppButtonVariant.secondary,
                expanded: true,
                onPressed: () =>
                    setState(() => _pageLimit += _pageSize),
              );
            }
            final prop = visibleItems[i];
            return _SearchResultCard(
              property: prop,
              selected: selectedIds.contains(prop.id),
              onToggleCompare: () => _toggleCompare(prop),
              onTap: () => context.push(AppRoutes.propertyDetail(prop.id)),
            );
          },
        );
      },
    );
  }

  Widget _buildCompareTray(BuildContext context, List<String> selectedIds) {
    final colors = context.colors;
    final styles = context.textStyles;
    final l10n = context.l10n;
    final count = selectedIds.length;

    final String hintText;
    if (count < PropertySearchService.minCompareCount) {
      hintText = l10n.selectedCompareMinHint(count).split(' · ').last;
    } else if (count >= PropertySearchService.maxCompareCount) {
      hintText = l10n.searchCompareHintMax;
    } else {
      hintText = l10n.searchCompareHintUpTo5;
    }

    return Container(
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
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(l10n.selectedCount(count), style: styles.bodyStrong),
                Text(hintText, style: styles.caption),
              ],
            ),
          ),
          AppButton(
            label: l10n.searchClearAll.split(' ').first,
            variant: AppButtonVariant.text,
            onPressed: () =>
                ref.read(compareSelectionProvider.notifier).clear(),
          ),
          const SizedBox(width: AppSpacing.xs),
          AppButton(
            label: l10n.actionCompare,
            onPressed: count >= PropertySearchService.minCompareCount
                ? () => context.push(AppRoutes.compare)
                : null,
          ),
        ],
      ),
    );
  }
}

class _RemovableFilterChip extends StatelessWidget {
  const _RemovableFilterChip({
    required this.label,
    required this.onRemove,
  });

  final String label;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;

    return Material(
      color: colors.primaryTint,
      borderRadius: BorderRadius.circular(AppRadii.chip),
      child: InkWell(
        onTap: onRemove,
        borderRadius: BorderRadius.circular(AppRadii.chip),
        child: Container(
          constraints: const BoxConstraints(
            minHeight: AppSpacing.filterChipMinHeight,
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.cardGap,
            vertical: AppSpacing.unit,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadii.chip),
            border: Border.all(
              color: colors.primary,
              width: AppSpacing.borderWidth,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: styles.body.copyWith(color: colors.primary),
              ),
              const SizedBox(width: AppSpacing.sm),
              AppIcon(
                AppIconType.close,
                size: AppSpacing.iconAuto,
                color: colors.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SearchResultCard extends StatelessWidget {
  const _SearchResultCard({
    required this.property,
    required this.selected,
    required this.onToggleCompare,
    required this.onTap,
  });

  final PropertyEntity property;
  final bool selected;
  final VoidCallback onToggleCompare;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;
    final l10n = context.l10n;

    return AppCard(
      selected: selected,
      onTap: onTap,
      padding: const EdgeInsets.all(AppSpacing.cardGap),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: AppSpacing.searchPhotoWidth,
            height: AppSpacing.searchPhotoHeight,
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
          ),
          const SizedBox(width: AppSpacing.cardGap),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(property.code, style: styles.caption),
                    Semantics(
                      button: true,
                      toggled: selected,
                      label: l10n.searchSelectCompareAria(property.code),
                      child: InkWell(
                        onTap: onToggleCompare,
                        borderRadius: BorderRadius.circular(AppRadii.chip),
                        child: Padding(
                          padding: const EdgeInsets.all(AppSpacing.xs),
                          child: AnimatedContainer(
                            duration: AppDurations.motion,
                            width: AppSpacing.checkboxSize,
                            height: AppSpacing.checkboxSize,
                            decoration: BoxDecoration(
                              color: selected ? colors.primary : colors.surface,
                              borderRadius:
                                  BorderRadius.circular(AppRadii.checkbox),
                              border: Border.all(
                                color: selected ? colors.primary : colors.border,
                                width: AppSpacing.checkboxBorderWidth,
                              ),
                            ),
                            child: selected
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
                        ),
                      ),
                    ),
                  ],
                ),
                Text(
                  property.name,
                  style: styles.bodyStrong,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppSpacing.xxs),
                Text(
                  property.locationDisplay,
                  style: styles.caption,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppSpacing.xxs),
                Text(
                  PropertyFormatters.areaSummary(l10n, property),
                  style: styles.body,
                ),
                const SizedBox(height: AppSpacing.xxs),
                Text(
                  MoneyFormatter.formatPaise(property.askingPricePaise),
                  style: styles.price,
                ),
                const SizedBox(height: AppSpacing.xs),
                AppStatusChip(
                  label: PropertyFormatters.statusLabel(l10n, property.status),
                  tone: PropertyFormatters.statusTone(property.status),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
