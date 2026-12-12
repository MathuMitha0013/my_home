import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/l10n.dart';
import '../../core/router/app_routes.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/widgets.dart';
import 'providers/settings_providers.dart';
import 'widgets/settings_components.dart';

/// Custom categories & fields list screen matching `#cats` in Batch 9 HTML.
class CustomCategoriesScreen extends ConsumerWidget {
  const CustomCategoriesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final colors = context.colors;
    final styles = context.textStyles;
    final categories = ref.watch(settingsProvider).customCategories;

    return Scaffold(
      backgroundColor: colors.bg,
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              title: l10n.settingsCustomCategories,
              leadingIcon: AppIconType.back,
              leadingTooltip: l10n.actionBack,
              onLeadingPressed: () => context.pop(),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  0,
                  AppSpacing.screenMargin,
                  AppSpacing.section,
                ),
                children: [
                  Text(
                    l10n.catsIntro,
                    style: styles.body.copyWith(color: colors.textSecondary),
                  ),
                  const SizedBox(height: AppSpacing.cardGap),
                  if (categories.isEmpty)
                    AppCard(
                      child: AppEmptyState(
                        icon: AppIconType.layers,
                        message: l10n.catsEmpty,
                      ),
                    )
                  else
                    SettingsGroup(
                      title: l10n.catsYourCategories,
                      children: List.generate(categories.length, (i) {
                        final cat = categories[i];
                        return SettingsRow(
                          leadingIcon: AppIconType.layers,
                          label: cat.name,
                          subtitle: l10n.catsFieldsCount(cat.fields.length),
                          showDivider: i < categories.length - 1,
                          onTap: () => context.push(
                            AppRoutes.settingsCategoryForm(categoryId: cat.id),
                          ),
                        );
                      }),
                    ),
                ],
              ),
            ),
            Container(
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
              child: AppButton(
                label: l10n.catsAddButton,
                expanded: true,
                onPressed: () => context.push(AppRoutes.settingsCategoryForm()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
