import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/l10n.dart';
import '../../core/router/app_routes.dart';
import '../../core/theme/app_theme.dart';
import '../../core/theme/theme_provider.dart';
import '../../core/widgets/widgets.dart';
import '../../domain/entities/contact.dart';
import '../../domain/entities/property_enums.dart';
import '../../domain/entities/settings.dart';
import '../customers/providers/contact_providers.dart';
import '../customers/widgets/matching_weights_sheet.dart';
import '../properties/utils/property_formatters.dart';
import 'providers/settings_providers.dart';
import 'widgets/settings_components.dart';

/// Settings screen matching `#settings` in Batch 9 HTML.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  String _themeLabel(AppLocalizations l10n, ThemeMode mode) {
    return switch (mode) {
      ThemeMode.system => l10n.settingsThemeSystem,
      ThemeMode.light => l10n.settingsThemeLight,
      ThemeMode.dark => l10n.settingsThemeDark,
    };
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final colors = context.colors;
    final settings = ref.watch(settingsProvider);
    final currentTheme = ref.watch(themeModeProvider);
    final currentLocale = ref.watch(localeProvider);
    final controller = ref.read(settingsProvider.notifier);
    final weights =
        ref.watch(matchingWeightsProvider).asData?.value ??
            MatchingWeights.defaults;

    final currencyShort = settings.currencyFormat ==
            AppCurrencyFormat.indianGrouping
        ? l10n.settingsCurrencyIndianShort
        : l10n.settingsCurrencyPlainShort;

    final brandFirstWord = settings.branding.businessName.trim().isEmpty
        ? ''
        : settings.branding.businessName.trim().split(RegExp(r'\s+')).first;

    return Scaffold(
      backgroundColor: colors.bg,
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              title: l10n.moreSettings,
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
                  SettingsGroup(
                    title: l10n.settingsSectionAppearance,
                    children: [
                      SettingsRow(
                        leadingIcon: AppIconType.sun,
                        label: l10n.settingsTheme,
                        valueText: _themeLabel(l10n, currentTheme),
                        onTap: () async {
                          final picked = await showSettingsOptionPicker<ThemeMode>(
                            context: context,
                            title: l10n.settingsTheme,
                            selectedValue: currentTheme,
                            options: <({ThemeMode value, String label})>[
                              (
                                value: ThemeMode.system,
                                label: l10n.settingsThemeSystem,
                              ),
                              (
                                value: ThemeMode.light,
                                label: l10n.settingsThemeLight,
                              ),
                              (
                                value: ThemeMode.dark,
                                label: l10n.settingsThemeDark,
                              ),
                            ],
                          );
                          if (picked != null) {
                            controller.setThemeMode(picked);
                          }
                        },
                      ),
                      SettingsRow(
                        leadingIcon: AppIconType.globe,
                        label: l10n.settingsLanguage,
                        valueText: currentLocale.languageCode == 'ta'
                            ? l10n.settingsLangTamil
                            : l10n.settingsLangEnglish,
                        showDivider: false,
                        onTap: () async {
                          final picked = await showSettingsOptionPicker<String>(
                            context: context,
                            title: l10n.settingsLanguage,
                            selectedValue: currentLocale.languageCode,
                            options: <({String value, String label})>[
                              (value: 'en', label: l10n.settingsLangEnglish),
                              (value: 'ta', label: l10n.settingsLangTamil),
                            ],
                          );
                          if (picked != null) {
                            controller.setLanguageCode(picked);
                          }
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.screenMargin),
                  SettingsGroup(
                    title: l10n.settingsSectionDefaults,
                    children: [
                      SettingsRow(
                        leadingIcon: AppIconType.rupee,
                        label: l10n.settingsCurrency,
                        valueText: currencyShort,
                        onTap: () async {
                          final picked =
                              await showSettingsOptionPicker<AppCurrencyFormat>(
                            context: context,
                            title: l10n.settingsCurrency,
                            selectedValue: settings.currencyFormat,
                            options:
                                <({AppCurrencyFormat value, String label})>[
                              (
                                value: AppCurrencyFormat.indianGrouping,
                                label: l10n.settingsCurrencyIndian,
                              ),
                              (
                                value: AppCurrencyFormat.plainDigits,
                                label: l10n.settingsCurrencyPlain,
                              ),
                            ],
                          );
                          if (picked != null) {
                            controller.setCurrencyFormat(picked);
                          }
                        },
                      ),
                      SettingsRow(
                        leadingIcon: AppIconType.pin,
                        label: l10n.settingsDefaultAreaUnit,
                        valueText: PropertyFormatters.unitLabel(
                          l10n,
                          settings.defaultAreaUnit,
                        ),
                        onTap: () async {
                          final picked =
                              await showSettingsOptionPicker<AreaUnit>(
                            context: context,
                            title: l10n.settingsDefaultAreaUnit,
                            selectedValue: settings.defaultAreaUnit,
                            options: <({AreaUnit value, String label})>[
                              (
                                value: AreaUnit.cents,
                                label: PropertyFormatters.unitLabel(
                                  l10n,
                                  AreaUnit.cents,
                                ),
                              ),
                              (
                                value: AreaUnit.acres,
                                label: PropertyFormatters.unitLabel(
                                  l10n,
                                  AreaUnit.acres,
                                ),
                              ),
                              (
                                value: AreaUnit.sqft,
                                label: PropertyFormatters.unitLabel(
                                  l10n,
                                  AreaUnit.sqft,
                                ),
                              ),
                              (
                                value: AreaUnit.grounds,
                                label: PropertyFormatters.unitLabel(
                                  l10n,
                                  AreaUnit.grounds,
                                ),
                              ),
                            ],
                          );
                          if (picked != null) {
                            controller.setDefaultAreaUnit(picked);
                          }
                        },
                      ),
                      SettingsRow(
                        leadingIcon: AppIconType.sliders,
                        label: l10n.settingsMatchingWeights,
                        showDivider: false,
                        onTap: () =>
                            showMatchingWeightsSheet(context, ref, weights),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.screenMargin),
                  SettingsGroup(
                    title: l10n.settingsSectionCustomise,
                    children: [
                      SettingsRow(
                        leadingIcon: AppIconType.layers,
                        label: l10n.settingsCustomCategories,
                        valueText: l10n.settingsCategoriesCount(
                          settings.customCategories.length,
                        ),
                        onTap: () =>
                            context.push(AppRoutes.settingsCategories),
                      ),
                      SettingsRow(
                        leadingIcon: AppIconType.document,
                        label: l10n.settingsPdfBranding,
                        valueText: brandFirstWord,
                        showDivider: false,
                        onTap: () => context.push(AppRoutes.settingsBranding),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.screenMargin),
                  SettingsGroup(
                    title: l10n.settingsSectionAlertsSecurity,
                    children: [
                      SettingsRow(
                        leadingIcon: AppIconType.bell,
                        label: l10n.settingsNotifications,
                        onTap: () =>
                            context.push(AppRoutes.settingsNotifications),
                      ),
                      SettingsRow(
                        leadingIcon: AppIconType.lock,
                        label: l10n.moreAppLock,
                        valueText: settings.appLock.enabled
                            ? l10n.moreStatusOn
                            : l10n.moreStatusOff,
                        onTap: () => context.push(AppRoutes.settingsLock),
                      ),
                      SettingsRow(
                        leadingIcon: AppIconType.database,
                        label: l10n.moreStorageUsage,
                        valueText: '${settings.storage.totalUsedMb} MB',
                        onTap: () => context.push(AppRoutes.settingsStorage),
                      ),
                      SettingsRow(
                        leadingIcon: AppIconType.database,
                        label: l10n.moreBackupAndRestore,
                        showDivider: false,
                        onTap: () => context.push(AppRoutes.settingsBackup),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.screenMargin),
                  SettingsGroup(
                    title: l10n.settingsSectionAbout,
                    children: [
                      SettingsRow(
                        leadingIcon: AppIconType.info,
                        label: l10n.moreAbout,
                        valueText: l10n.settingsAboutVersion,
                        showDivider: false,
                        onTap: () => context.push(AppRoutes.settingsAbout),
                      ),
                    ],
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
