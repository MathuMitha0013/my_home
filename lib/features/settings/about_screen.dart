import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/l10n.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/widgets.dart';
import 'widgets/settings_components.dart';

/// About screen matching `#about` in Batch 9 HTML.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final styles = context.textStyles;

    return Scaffold(
      backgroundColor: colors.bg,
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              title: l10n.moreAbout,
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
                  AppCard(
                    padding: const EdgeInsets.all(AppSpacing.screenMargin),
                    child: Row(
                      children: [
                        const SettingsAvatar(letter: 'M'),
                        const SizedBox(width: AppSpacing.cardGap),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(l10n.appName, style: styles.heading),
                              const SizedBox(height: AppSpacing.xxs),
                              Text(l10n.aboutTagline, style: styles.caption),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.screenMargin),
                  SettingsGroup(
                    title: l10n.aboutDetailsHeading,
                    children: [
                      SettingsRow(
                        label: l10n.aboutVersion,
                        valueText: l10n.aboutVersionValue,
                        showChevron: false,
                      ),
                      SettingsRow(
                        label: l10n.aboutStorage,
                        valueText: l10n.aboutStorageValue,
                        showChevron: false,
                      ),
                      SettingsRow(
                        label: l10n.aboutNetwork,
                        valueText: l10n.aboutNetworkValue,
                        showChevron: false,
                        showDivider: false,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.screenMargin),
                  SettingsNoteCard(
                    icon: AppIconType.shieldCheck,
                    text: l10n.aboutOfflineNote,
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
