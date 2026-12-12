import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/l10n/l10n.dart';
import '../../core/theme/app_theme.dart';
import '../../core/theme/theme_provider.dart';
import '../../core/widgets/widgets.dart';
import 'dev_gallery_sections.dart';

enum _GalleryListState { content, loading, empty, error }

/// Debug-only design system gallery comparing all tokens and components in Light & Dark and EN & TA.
class DevGalleryScreen extends ConsumerStatefulWidget {
  const DevGalleryScreen({super.key});

  @override
  ConsumerState<DevGalleryScreen> createState() => _DevGalleryScreenState();
}

class _DevGalleryScreenState extends ConsumerState<DevGalleryScreen> {
  final Set<String> _selectedFilters = {'all'};
  String _selectedUnit = 'cents';
  int _tabIndex = 0;
  bool _cardFavorite = false;
  int _navIndex = 0;
  _GalleryListState _listState = _GalleryListState.content;
  bool _sectionExpanded = true;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final styles = context.textStyles;
    final themeMode = ref.watch(themeModeProvider);
    final locale = ref.watch(localeProvider);

    return Scaffold(
      backgroundColor: colors.bg,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.screenMargin),
          children: [
            Text(l10n.galleryTitle, style: styles.title),
            const SizedBox(height: AppSpacing.xs),
            Text(l10n.gallerySubtitle, style: styles.caption),
            const SizedBox(height: AppSpacing.screenMargin),
            Wrap(
              spacing: AppSpacing.cardGap,
              runSpacing: AppSpacing.cardGap,
              children: [
                AppSegmentedControl<ThemeMode>(
                  selectedValue: themeMode,
                  onChanged: (mode) =>
                      ref.read(themeModeProvider.notifier).setThemeMode(mode),
                  options: [
                    AppSegmentOption(
                      value: ThemeMode.light,
                      label: l10n.themeLight,
                      icon: AppIconType.sun,
                    ),
                    AppSegmentOption(
                      value: ThemeMode.dark,
                      label: l10n.themeDark,
                      icon: AppIconType.moon,
                    ),
                  ],
                ),
                AppSegmentedControl<String>(
                  selectedValue: locale.languageCode,
                  onChanged: (code) =>
                      ref.read(localeProvider.notifier).setLocale(Locale(code)),
                  options: [
                    AppSegmentOption(
                      value: 'en',
                      label: l10n.languageEnglish,
                    ),
                    AppSegmentOption(
                      value: 'ta',
                      label: l10n.languageTamil,
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.section),
            const GalleryTokensSection(),
            const SizedBox(height: AppSpacing.screenMargin),
            const GalleryButtonsAndInputsSection(),
            const SizedBox(height: AppSpacing.screenMargin),
            _buildChipsAndTabs(context),
            const SizedBox(height: AppSpacing.screenMargin),
            _buildCardsAndListItems(context),
            const SizedBox(height: AppSpacing.screenMargin),
            _buildOverlays(context),
            const SizedBox(height: AppSpacing.screenMargin),
            _buildBottomNavPreview(context),
            const SizedBox(height: AppSpacing.screenMargin),
            _buildListStates(context),
            const SizedBox(height: AppSpacing.screenMargin),
            _buildSectionHeaderAndAccordion(context),
          ],
        ),
      ),
    );
  }

  Widget _buildChipsAndTabs(BuildContext context) {
    final l10n = context.l10n;
    final styles = context.textStyles;

    final tabLabels = [
      l10n.gallerySampleTabOverview,
      l10n.gallerySampleTabMedia,
      l10n.gallerySampleTabDocuments,
      l10n.gallerySampleTabVisits,
    ];

    final filterChips = [
      ('all', l10n.categoryAll),
      ('land', l10n.categoryLand),
      ('plots', l10n.categoryPlots),
      ('apartments', l10n.categoryApartments),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppCard(
          padding: const EdgeInsets.all(AppSpacing.screenMargin),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.galleryChips, style: styles.heading),
              const SizedBox(height: AppSpacing.cardGap),
              Text(l10n.galleryChipsStatus, style: styles.caption),
              const SizedBox(height: AppSpacing.unit),
              Wrap(
                spacing: AppSpacing.unit,
                runSpacing: AppSpacing.unit,
                children: [
                  AppStatusChip(label: l10n.statusAvailable, tone: AppChipTone.success),
                  AppStatusChip(label: l10n.statusReserved, tone: AppChipTone.warning),
                  AppStatusChip(label: l10n.statusSold, tone: AppChipTone.sold),
                  AppStatusChip(label: l10n.statusRented, tone: AppChipTone.primary),
                  AppStatusChip(label: l10n.statusOnHold, tone: AppChipTone.neutral),
                  AppStatusChip(label: l10n.statusWithdrawn, tone: AppChipTone.neutral),
                ],
              ),
              const SizedBox(height: AppSpacing.screenMargin),
              Text(l10n.galleryChipsFilter, style: styles.caption),
              const SizedBox(height: AppSpacing.unit),
              Wrap(
                spacing: AppSpacing.unit,
                runSpacing: AppSpacing.unit,
                children: filterChips.map((item) {
                  final selected = _selectedFilters.contains(item.$1);
                  return AppFilterChip(
                    label: item.$2,
                    selected: selected,
                    onTap: () {
                      setState(() {
                        if (selected) {
                          _selectedFilters.remove(item.$1);
                        } else {
                          _selectedFilters.add(item.$1);
                        }
                      });
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: AppSpacing.screenMargin),
              Text(l10n.gallerySegmentedControl, style: styles.caption),
              const SizedBox(height: AppSpacing.unit),
              AppSegmentedControl<String>(
                selectedValue: _selectedUnit,
                onChanged: (v) => setState(() => _selectedUnit = v),
                options: [
                  AppSegmentOption(value: 'cents', label: l10n.galleryUnitCents),
                  AppSegmentOption(value: 'acres', label: l10n.galleryUnitAcres),
                  AppSegmentOption(value: 'sqft', label: l10n.galleryUnitSqft),
                  AppSegmentOption(value: 'grounds', label: l10n.galleryUnitGrounds),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.screenMargin),
        AppCard(
          padding: const EdgeInsets.all(AppSpacing.screenMargin),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.galleryTabs, style: styles.heading),
              const SizedBox(height: AppSpacing.unit),
              AppTabs(
                labels: tabLabels,
                selectedIndex: _tabIndex,
                onChanged: (i) => setState(() => _tabIndex = i),
              ),
              const SizedBox(height: AppSpacing.cardGap),
              Text(
                l10n.gallerySampleTabContent(tabLabels[_tabIndex]),
                style: styles.body.copyWith(color: context.colors.textSecondary),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCardsAndListItems(BuildContext context) {
    final l10n = context.l10n;
    final styles = context.textStyles;

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.screenMargin),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.galleryPropertyCardAndList, style: styles.heading),
          const SizedBox(height: AppSpacing.screenMargin),
          AppPropertyCard(
            code: 'PL-0142',
            title: l10n.gallerySampleCardTitle,
            location: l10n.gallerySampleCardLocation,
            areaText: l10n.gallerySampleCardArea,
            priceText: '₹38,00,000',
            unitPriceText: l10n.gallerySampleCardUnitPrice,
            statusLabel: l10n.statusAvailable,
            statusTone: AppChipTone.success,
            isFavorite: _cardFavorite,
            onFavoriteToggle: () => setState(() => _cardFavorite = !_cardFavorite),
            onTap: () {},
          ),
          const SizedBox(height: AppSpacing.cardGap),
          AppCard(
            withShadow: false,
            child: Column(
              children: [
                AppListItem(
                  title: 'Murugan K',
                  subtitle: l10n.gallerySampleBuyerMeta,
                  leadingIcon: AppIconType.users,
                  onTap: () {},
                ),
                AppListItem(
                  title: l10n.gallerySampleAptTitle,
                  subtitle: l10n.gallerySampleAptMeta,
                  leadingIcon: AppIconType.building,
                  onTap: () {},
                ),
                AppSectionHeader(
                  title: l10n.galleryReminders,
                  actionLabel: l10n.actionSeeAll,
                  onActionTap: () {},
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.cardGap,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOverlays(BuildContext context) {
    final l10n = context.l10n;
    final styles = context.textStyles;

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.screenMargin),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.galleryOverlays, style: styles.heading),
          const SizedBox(height: AppSpacing.cardGap),
          Wrap(
            spacing: AppSpacing.unit,
            runSpacing: AppSpacing.unit,
            children: [
              AppButton(
                label: l10n.galleryOpenBottomSheet,
                onPressed: () {
                  showAppBottomSheet<void>(
                    context: context,
                    title: l10n.galleryChangeStatus,
                    builder: (ctx) => Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Wrap(
                          spacing: AppSpacing.unit,
                          runSpacing: AppSpacing.unit,
                          children: [
                            AppStatusChip(label: l10n.statusAvailable, tone: AppChipTone.success),
                            AppStatusChip(label: l10n.statusReserved, tone: AppChipTone.warning),
                            AppStatusChip(label: l10n.statusSold, tone: AppChipTone.sold),
                            AppStatusChip(label: l10n.statusOnHold, tone: AppChipTone.neutral),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.screenMargin),
                        Wrap(
                          spacing: AppSpacing.unit,
                          runSpacing: AppSpacing.unit,
                          children: [
                            AppButton(
                              label: l10n.actionUpdateStatus,
                              onPressed: () => Navigator.of(ctx).pop(),
                            ),
                            AppButton(
                              label: l10n.actionCancel,
                              variant: AppButtonVariant.secondary,
                              onPressed: () => Navigator.of(ctx).pop(),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
              AppButton(
                label: l10n.galleryOpenDeleteDialog,
                variant: AppButtonVariant.destructive,
                onPressed: () {
                  showAppConfirmDialog(
                    context: context,
                    title: l10n.galleryDeleteTitle,
                    message: l10n.galleryDeleteBody,
                    cancelLabel: l10n.actionCancel,
                    confirmLabel: l10n.actionDeleteProperty,
                    destructive: true,
                  );
                },
              ),
              AppButton(
                label: l10n.galleryShowSnackbar,
                variant: AppButtonVariant.secondary,
                onPressed: () {
                  showAppSnackBar(
                    context: context,
                    message: l10n.galleryPropertySaved,
                    actionLabel: l10n.actionUndo,
                    onAction: () {},
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavPreview(BuildContext context) {
    final l10n = context.l10n;
    final styles = context.textStyles;

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.screenMargin),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.galleryBottomNav, style: styles.heading),
          const SizedBox(height: AppSpacing.cardGap),
          AppCard(
            withShadow: false,
            child: AppBottomNav(
              currentIndex: _navIndex,
              onTabSelected: (i) => setState(() => _navIndex = i),
              onAddPressed: () {},
              useSafeArea: false,
            ),
          ),
          const SizedBox(height: AppSpacing.unit),
          Text(l10n.galleryBottomNavNote, style: styles.caption),
        ],
      ),
    );
  }

  Widget _buildListStates(BuildContext context) {
    final l10n = context.l10n;
    final styles = context.textStyles;

    final Widget body = switch (_listState) {
      _GalleryListState.content => Column(
          children: [
            AppListItem(
              title: l10n.gallerySampleCardTitle,
              subtitle: '${l10n.gallerySampleCardLocation} · ₹38,00,000',
              leadingIcon: AppIconType.building,
              trailing: AppStatusChip(label: l10n.statusAvailable, tone: AppChipTone.success),
              onTap: () {},
            ),
            AppListItem(
              title: l10n.gallerySampleHouseTitle,
              subtitle: l10n.gallerySampleHouseMeta,
              leadingIcon: AppIconType.building,
              trailing: AppStatusChip(label: l10n.statusReserved, tone: AppChipTone.warning),
              onTap: () {},
            ),
            AppListItem(
              title: l10n.gallerySampleFarmTitle,
              subtitle: l10n.gallerySampleFarmMeta,
              leadingIcon: AppIconType.building,
              trailing: AppStatusChip(label: l10n.statusSold, tone: AppChipTone.sold),
              showBottomBorder: false,
              onTap: () {},
            ),
          ],
        ),
      _GalleryListState.loading => const Column(
          children: [
            AppListItemSkeleton(),
            AppListItemSkeleton(),
            AppListItemSkeleton(showBottomBorder: false),
          ],
        ),
      _GalleryListState.empty => AppEmptyState(
          icon: AppIconType.building,
          message: l10n.emptyPropertiesMessage,
          actionLabel: l10n.actionAddProperty,
          onAction: () {},
        ),
      _GalleryListState.error => AppErrorState(
          message: l10n.errorLoadPropertiesMessage,
          retryLabel: l10n.actionRetry,
          onRetry: () => setState(() => _listState = _GalleryListState.content),
        ),
    };

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.screenMargin),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.galleryListStates, style: styles.heading),
          const SizedBox(height: AppSpacing.cardGap),
          AppSegmentedControl<_GalleryListState>(
            selectedValue: _listState,
            onChanged: (s) => setState(() => _listState = s),
            options: [
              AppSegmentOption(value: _GalleryListState.content, label: l10n.stateContent),
              AppSegmentOption(value: _GalleryListState.loading, label: l10n.stateLoading),
              AppSegmentOption(value: _GalleryListState.empty, label: l10n.stateEmpty),
              AppSegmentOption(value: _GalleryListState.error, label: l10n.stateError),
            ],
          ),
          const SizedBox(height: AppSpacing.cardGap),
          AppCard(withShadow: false, child: body),
        ],
      ),
    );
  }

  Widget _buildSectionHeaderAndAccordion(BuildContext context) {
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
              Text(l10n.gallerySectionHeaderPrivacy, style: styles.heading),
              const SizedBox(height: AppSpacing.unit),
              AppSectionHeader(
                title: l10n.galleryRecentlyAdded,
                actionLabel: l10n.actionSeeAll,
                onActionTap: () {},
              ),
              AppPrivacyLabel(
                title: l10n.ownerContactHidden,
                text: l10n.privacyNoteCustomerPdf,
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.screenMargin),
        AppCollapsibleSection(
          title: l10n.galleryCollapsibleSection,
          expanded: _sectionExpanded,
          errorCount: 2,
          onToggle: () => setState(() => _sectionExpanded = !_sectionExpanded),
          child: Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.unit),
            child: AppTextField(
              label: l10n.galleryFieldPincode,
              initialValue: '6410',
              errorText: l10n.galleryFieldPincodeError,
            ),
          ),
        ),
      ],
    );
  }
}
