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
import '../search/providers/search_providers.dart';
import 'providers/property_providers.dart';
import 'utils/property_formatters.dart';

/// Properties list & grid screen matching `#v-list` in `MY HOME batch 2_ properties.html`.
class PropertiesListScreen extends ConsumerStatefulWidget {
  const PropertiesListScreen({super.key});

  @override
  ConsumerState<PropertiesListScreen> createState() =>
      _PropertiesListScreenState();
}

class _PropertiesListScreenState extends ConsumerState<PropertiesListScreen> {
  bool _selectionMode = false;
  final Set<String> _selectedIds = <String>{};

  void _toggleSelectionMode() {
    setState(() {
      _selectionMode = !_selectionMode;
      _selectedIds.clear();
    });
    ref.read(hideShellNavProvider.notifier).setHidden(_selectionMode);
  }

  void _exitSelectionMode() {
    setState(() {
      _selectionMode = false;
      _selectedIds.clear();
    });
    ref.read(hideShellNavProvider.notifier).setHidden(false);
  }

  Future<void> _openSortSheet(BuildContext context) async {
    final l10n = context.l10n;
    final current = ref.read(propertySortOrderProvider);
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
      ref.read(propertySortOrderProvider.notifier).select(chosen);
    }
  }

  Future<void> _archiveSelected(
    BuildContext context,
    List<PropertyEntity> items,
  ) async {
    final l10n = context.l10n;
    final selected = items.where((p) => _selectedIds.contains(p.id)).toList();
    if (selected.isEmpty) return;

    final codes = selected.map((p) => p.code).join(', ');
    final confirmed = await showAppConfirmDialog(
      context: context,
      title: l10n.archiveManyTitle(selected.length),
      message: l10n.archiveManyBody(codes),
      cancelLabel: l10n.actionCancel,
      confirmLabel: l10n.actionArchive,
    );
    if (!confirmed || !context.mounted) return;

    await ref
        .read(archivePropertiesUseCaseProvider)(selected.map((p) => p.id).toList());
    _exitSelectionMode();
    if (context.mounted) {
      showAppSnackBar(
        context: context,
        message: l10n.propertiesArchived,
        actionLabel: l10n.actionDismiss,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;
    final l10n = context.l10n;

    final selectedCategory = ref.watch(selectedCategoryFilterProvider);
    final sortOrder = ref.watch(propertySortOrderProvider);
    final isGrid = ref.watch(propertyGridModeProvider);
    final showArchived = ref.watch(showArchivedPropertiesProvider);
    final listAsync = ref.watch(propertiesListProvider);
    final dashboardAsync = ref.watch(dashboardSummaryProvider);

    final totalCount = showArchived
        ? (listAsync.asData?.value.length ?? 0)
        : (dashboardAsync.asData?.value.totalCount ??
            listAsync.asData?.value.length ??
            0);
    final dateLabel = PropertyFormatters.formatDate(DateTime.now().toUtc());

    const chipCategories = <PropertyCategoryType?>[
      null,
      PropertyCategoryType.land,
      PropertyCategoryType.plots,
      PropertyCategoryType.houses,
      PropertyCategoryType.apartments,
      PropertyCategoryType.rentals,
      PropertyCategoryType.commercial,
    ];

    return Scaffold(
      backgroundColor: colors.bg,
      body: SafeArea(
        bottom: _selectionMode,
        child: Column(
          children: [
            AppTopBar(
              title: l10n.propertiesTitle,
              subtitle: l10n.propertiesHeaderSummary(totalCount, dateLabel),
              actions: [
                AppIconButton(
                  icon: isGrid ? AppIconType.list : AppIconType.grid,
                  tooltip: isGrid ? l10n.switchToList : l10n.switchToGrid,
                  onPressed: () =>
                      ref.read(propertyGridModeProvider.notifier).toggle(),
                ),
                AppButton(
                  label: _selectionMode ? l10n.actionDone : l10n.actionSelect,
                  variant: AppButtonVariant.text,
                  onPressed: _toggleSelectionMode,
                ),
              ],
            ),
            SizedBox(
              height: 52,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.screenMargin,
                ),
                itemCount: chipCategories.length + 1,
                separatorBuilder: (_, _) =>
                    const SizedBox(width: AppSpacing.unit),
                itemBuilder: (context, i) {
                  if (i == chipCategories.length) {
                    return Center(
                      child: AppFilterChip(
                        label: l10n.propertiesArchivedTab,
                        selected: showArchived,
                        onTap: () => ref
                            .read(showArchivedPropertiesProvider.notifier)
                            .toggle(),
                      ),
                    );
                  }
                  final cat = chipCategories[i];
                  final label = cat == null
                      ? l10n.categoryAll
                      : PropertyFormatters.categoryLabel(l10n, cat);
                  return Center(
                    child: AppFilterChip(
                      label: label,
                      selected: selectedCategory == cat && !showArchived,
                      onTap: () {
                        if (showArchived) {
                          ref
                              .read(showArchivedPropertiesProvider.notifier)
                              .setShowArchived(false);
                        }
                        ref
                            .read(selectedCategoryFilterProvider.notifier)
                            .select(cat);
                      },
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(
                left: AppSpacing.screenMargin,
                right: AppSpacing.unit,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    listAsync.isLoading
                        ? l10n.stateLoading
                        : l10n.propertiesCount(listAsync.asData?.value.length ?? 0),
                    style: styles.caption,
                  ),
                  AppButton(
                    label: PropertyFormatters.sortLabel(l10n, sortOrder),
                    variant: AppButtonVariant.text,
                    leadingIcon: AppIconType.sort,
                    onPressed: () => _openSortSheet(context),
                  ),
                ],
              ),
            ),
            Expanded(
              child: listAsync.when(
                loading: () => ListView(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.screenMargin,
                    AppSpacing.unit,
                    AppSpacing.screenMargin,
                    AppSpacing.screenMargin,
                  ),
                  children: const [
                    AppPropertyCardSkeleton(),
                    SizedBox(height: AppSpacing.cardGap),
                    AppPropertyCardSkeleton(),
                    SizedBox(height: AppSpacing.cardGap),
                    AppPropertyCardSkeleton(),
                  ],
                ),
                error: (err, _) => Padding(
                  padding: const EdgeInsets.all(AppSpacing.screenMargin),
                  child: Align(
                    alignment: Alignment.topCenter,
                    child: AppCard(
                      child: AppErrorState(
                        message: l10n.errorLoadPropertiesMessage,
                        retryLabel: l10n.actionRetry,
                        onRetry: () => ref.invalidate(propertiesListProvider),
                      ),
                    ),
                  ),
                ),
                data: (items) => _buildListBody(
                  context,
                  items,
                  isGrid: isGrid,
                  selectedCategory: selectedCategory,
                ),
              ),
            ),
            if (_selectionMode)
              _buildSelectionBar(context, listAsync.asData?.value ?? const []),
          ],
        ),
      ),
    );
  }

  Widget _buildListBody(
    BuildContext context,
    List<PropertyEntity> items, {
    required bool isGrid,
    required PropertyCategoryType? selectedCategory,
  }) {
    final l10n = context.l10n;

    if (items.isEmpty) {
      final msg = selectedCategory == null
          ? l10n.emptyPropertiesMessage
          : l10n.propertiesEmptyInCategory(
              PropertyFormatters.categoryLabel(l10n, selectedCategory),
            );
      return Padding(
        padding: const EdgeInsets.all(AppSpacing.screenMargin),
        child: Align(
          alignment: Alignment.topCenter,
          child: AppCard(
            child: AppEmptyState(
              icon: AppIconType.building,
              message: msg,
              actionLabel: l10n.actionAddProperty,
              onAction: () => context.push(AppRoutes.addProperty),
            ),
          ),
        ),
      );
    }

    if (isGrid) {
      return GridView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.screenMargin,
          AppSpacing.unit,
          AppSpacing.screenMargin,
          AppSpacing.screenMargin,
        ),
        itemCount: items.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: AppSpacing.cardGap,
          mainAxisSpacing: AppSpacing.cardGap,
          mainAxisExtent: 348,
        ),
        itemBuilder: (context, i) => _buildPropertyCard(context, items[i], true),
      );
    }

    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screenMargin,
        AppSpacing.unit,
        AppSpacing.screenMargin,
        AppSpacing.screenMargin,
      ),
      itemCount: items.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.cardGap),
      itemBuilder: (context, i) => _buildPropertyCard(context, items[i], false),
    );
  }

  Widget _buildPropertyCard(
    BuildContext context,
    PropertyEntity p,
    bool isGrid,
  ) {
    final l10n = context.l10n;
    final selected = _selectedIds.contains(p.id);

    return AppPropertyCard(
      code: p.code,
      title: p.name,
      location: p.locationDisplay,
      areaText: PropertyFormatters.areaSummary(l10n, p),
      priceText: MoneyFormatter.formatPaise(p.askingPricePaise),
      unitPriceText: PropertyFormatters.unitPriceSummary(l10n, p),
      statusLabel: PropertyFormatters.statusLabel(l10n, p.status),
      statusTone: PropertyFormatters.statusTone(p.status),
      isFavorite: p.isFavorite,
      isGrid: isGrid,
      selectionMode: _selectionMode,
      selected: selected,
      compactPhoto: !isGrid,
      showLocationPin: false,
      onFavoriteToggle: () => ref.read(toggleFavoriteUseCaseProvider)(p.id),
      onTap: () {
        if (_selectionMode) {
          setState(() {
            if (selected) {
              _selectedIds.remove(p.id);
            } else {
              _selectedIds.add(p.id);
            }
          });
        } else {
          context.push(AppRoutes.propertyDetail(p.id));
        }
      },
    );
  }

  Widget _buildSelectionBar(
    BuildContext context,
    List<PropertyEntity> items,
  ) {
    final colors = context.colors;
    final styles = context.textStyles;
    final l10n = context.l10n;
    final count = _selectedIds.length;

    final String hintText;
    if (count > 5) {
      hintText = l10n.selectedCompareMaxHint(count);
    } else if (count < 2) {
      hintText = l10n.selectedCompareMinHint(count);
    } else {
      hintText = l10n.selectedCount(count);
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(hintText, style: styles.caption),
          const SizedBox(height: AppSpacing.unit),
          Row(
            children: [
              Expanded(
                child: AppButton(
                  label: l10n.actionCompare,
                  onPressed: count >= 2 && count <= 5
                      ? () {
                          final ids = List<String>.from(_selectedIds);
                          ref
                              .read(compareSelectionProvider.notifier)
                              .setAll(ids);
                          _exitSelectionMode();
                          context.push(AppRoutes.compare);
                        }
                      : null,
                ),
              ),
              const SizedBox(width: AppSpacing.unit),
              Expanded(
                child: AppButton(
                  label: l10n.actionShare,
                  variant: AppButtonVariant.secondary,
                  onPressed: count > 0
                      ? () {
                          final ids = List<String>.from(_selectedIds);
                          if (ids.length >= 2) {
                            ref
                                .read(compareSelectionProvider.notifier)
                                .setAll(ids);
                            _exitSelectionMode();
                            context.push(AppRoutes.pdfWizard(type: 'compare'));
                          } else {
                            _exitSelectionMode();
                            context.push(
                              AppRoutes.pdfWizard(propertyId: ids.first),
                            );
                          }
                        }
                      : null,
                ),
              ),
              const SizedBox(width: AppSpacing.unit),
              Expanded(
                child: AppButton(
                  label: ref.watch(showArchivedPropertiesProvider)
                      ? l10n.actionUnarchive
                      : l10n.actionArchive,
                  variant: AppButtonVariant.secondary,
                  onPressed: count > 0
                      ? () async {
                          if (ref.read(showArchivedPropertiesProvider)) {
                            final ids = List<String>.from(_selectedIds);
                            await ref
                                .read(unarchivePropertiesUseCaseProvider)(ids);
                            _exitSelectionMode();
                            if (context.mounted) {
                              showAppSnackBar(
                                context: context,
                                message: l10n.propertiesUnarchived,
                                actionLabel: l10n.actionDismiss,
                              );
                            }
                          } else {
                            await _archiveSelected(context, items);
                          }
                        }
                      : null,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
