import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/l10n.dart';
import '../../core/router/app_routes.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/widgets.dart';
import '../../domain/entities/property_enums.dart';
import '../properties/utils/property_formatters.dart';
import '../settings/providers/settings_providers.dart';

/// Add-property category picker matching `#v-pick` in `MY HOME batch 3_ add and edit property.html`.
class CategoryPickerScreen extends ConsumerWidget {
  const CategoryPickerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final styles = context.textStyles;
    final l10n = context.l10n;
    final customCategories = ref.watch(settingsProvider).customCategories;

    final tiles = [
      (
        cat: PropertyCategoryType.land,
        title: l10n.categoryLand,
        desc: l10n.categoryLandDesc,
      ),
      (
        cat: PropertyCategoryType.plots,
        title: l10n.categoryPlots,
        desc: l10n.categoryPlotsDesc,
      ),
      (
        cat: PropertyCategoryType.houses,
        title: l10n.categoryHouses,
        desc: l10n.categoryHousesDesc,
      ),
      (
        cat: PropertyCategoryType.apartments,
        title: l10n.categoryApartments,
        desc: l10n.categoryApartmentsDesc,
      ),
      (
        cat: PropertyCategoryType.rentals,
        title: l10n.categoryRentals,
        desc: l10n.categoryRentalsDesc,
      ),
      (
        cat: PropertyCategoryType.commercial,
        title: l10n.categoryCommercial,
        desc: l10n.categoryCommercialDesc,
      ),
    ];

    return Scaffold(
      backgroundColor: colors.bg,
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              title: l10n.actionAddProperty,
              leadingIcon: AppIconType.close,
              leadingTooltip: l10n.actionClose,
              onLeadingPressed: () => context.pop(),
            ),
            Expanded(
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  0,
                  AppSpacing.screenMargin,
                  AppSpacing.section,
                ),
                children: [
                  Text(
                    l10n.chooseCategorySubtitle,
                    style: styles.body.copyWith(color: colors.textSecondary),
                  ),
                  const SizedBox(height: AppSpacing.screenMargin),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: tiles.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: AppSpacing.cardGap,
                      mainAxisSpacing: AppSpacing.cardGap,
                      mainAxisExtent: 152,
                    ),
                    itemBuilder: (context, i) {
                      final item = tiles[i];
                      return AppCard(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.cardGap,
                          vertical: AppSpacing.screenMargin,
                        ),
                        onTap: () => context.push(
                          AppRoutes.addPropertyForCategory(item.cat.name),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppIcon(
                              PropertyFormatters.categoryIcon(item.cat),
                              size: 28,
                              color: colors.primary,
                            ),
                            const SizedBox(height: AppSpacing.unit),
                            Text(
                              item.title,
                              style: styles.bodyStrong,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: AppSpacing.xxs),
                            Text(
                              item.desc,
                              style: styles.caption,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: AppSpacing.cardGap),
                  AppCard(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.cardGap,
                      vertical: AppSpacing.screenMargin,
                    ),
                    onTap: () => context.push(
                      AppRoutes.addPropertyForCategory(
                        PropertyCategoryType.custom.name,
                      ),
                    ),
                    child: Row(
                      children: [
                        AppIcon(
                          AppIconType.plus,
                          size: 28,
                          color: colors.primary,
                        ),
                        const SizedBox(width: AppSpacing.cardGap),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(l10n.categoryCustom, style: styles.bodyStrong),
                              Text(
                                l10n.categoryCustomDesc,
                                style: styles.caption,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (customCategories.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.section),
                    Text(
                      l10n.categoryCustomSavedTitle,
                      style: styles.caption.copyWith(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: AppSpacing.unit),
                    AppCard(
                      child: Column(
                        children: [
                          for (var i = 0; i < customCategories.length; i++)
                            AppListItem(
                              title: customCategories[i].name,
                              subtitle: l10n.categoryFieldsCountLabel(
                                customCategories[i].fields.length,
                              ),
                              leadingIcon: AppIconType.layers,
                              showBottomBorder: i < customCategories.length - 1,
                              onTap: () => context.push(
                                AppRoutes.addPropertyForCategory(
                                  PropertyCategoryType.custom.name,
                                  customCategoryId: customCategories[i].id,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: AppSpacing.cardGap),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: AppButton(
                      label: l10n.categoryManageCustom,
                      variant: AppButtonVariant.text,
                      onPressed: () =>
                          context.push(AppRoutes.settingsCategories),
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
}
