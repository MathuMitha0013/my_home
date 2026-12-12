import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/l10n.dart';
import '../../core/router/app_routes.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/widgets.dart';
import 'providers/settings_providers.dart';
import 'widgets/settings_components.dart';

/// More tab hub matching `#more` in `MY HOME batch 9_ more, settings, backup and security.html`.
class MoreHubScreen extends ConsumerWidget {
  const MoreHubScreen({super.key});

  Future<void> _editName(
    BuildContext context,
    WidgetRef ref,
    String currentName,
  ) async {
    final l10n = context.l10n;
    final ctrl = TextEditingController(text: currentName);
    final saved = await showDialog<String>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: Text(l10n.moreEditNameTitle),
        content: AppTextField(
          label: l10n.welcomeNameLabel,
          hintText: l10n.welcomeNameHint,
          controller: ctrl,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogCtx).pop(),
            child: Text(l10n.actionCancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogCtx).pop(ctrl.text.trim()),
            child: Text(l10n.actionSave),
          ),
        ],
      ),
    );
    ctrl.dispose();
    if (saved != null) {
      await ref.read(settingsProvider.notifier).setAgentName(saved);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final colors = context.colors;
    final styles = context.textStyles;
    final settings = ref.watch(settingsProvider);
    final displayName = settings.agentName.trim().isNotEmpty
        ? settings.agentName.trim()
        : l10n.moreDefaultAgentName;
    final initial = settings.agentName.trim().isNotEmpty
        ? settings.agentName.trim()[0].toUpperCase()
        : 'M';

    final lastBackupLabel = settings.lastBackupUtc != null
        ? l10n.moreLastBackupLabel(
            DateFormat('d MMM').format(settings.lastBackupUtc!.toLocal()),
          )
        : l10n.moreBackupNever;

    return Scaffold(
      backgroundColor: colors.bg,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            AppTopBar(title: l10n.navMore),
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
                  AppCard(
                    padding: const EdgeInsets.all(AppSpacing.cardGap),
                    onTap: () => _editName(context, ref, settings.agentName),
                    child: Row(
                      children: [
                        SettingsAvatar(letter: initial),
                        const SizedBox(width: AppSpacing.cardGap),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(displayName, style: styles.bodyStrong),
                              const SizedBox(height: AppSpacing.xxs),
                              Text(l10n.moreAgentSubtitle, style: styles.caption),
                            ],
                          ),
                        ),
                        AppIcon(
                          AppIconType.edit,
                          size: AppSpacing.iconSmall,
                          color: colors.textSecondary,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.screenMargin),
                  SettingsGroup(
                    title: l10n.moreSectionWork,
                    children: [
                      SettingsRow(
                        leadingIcon: AppIconType.calendar,
                        label: l10n.moreRemindersAndVisits,
                        onTap: () => context.push(AppRoutes.scheduleTab(0)),
                      ),
                      SettingsRow(
                        leadingIcon: AppIconType.rupee,
                        label: l10n.moreBrokerage,
                        showDivider: false,
                        onTap: () => context.push(AppRoutes.scheduleTab(2)),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.screenMargin),
                  SettingsGroup(
                    title: l10n.moreSectionData,
                    children: [
                      SettingsRow(
                        leadingIcon: AppIconType.database,
                        label: l10n.moreBackupAndRestore,
                        valueText: lastBackupLabel,
                        onTap: () => context.push(AppRoutes.settingsBackup),
                      ),
                      SettingsRow(
                        leadingIcon: AppIconType.layers,
                        label: l10n.moreStorageUsage,
                        valueText: '${settings.storage.totalUsedMb} MB',
                        showDivider: false,
                        onTap: () => context.push(AppRoutes.settingsStorage),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.screenMargin),
                  SettingsGroup(
                    title: l10n.moreSectionApp,
                    children: [
                      SettingsRow(
                        leadingIcon: AppIconType.gear,
                        label: l10n.moreSettings,
                        onTap: () => context.push(AppRoutes.settings),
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
                        leadingIcon: AppIconType.info,
                        label: l10n.moreAbout,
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
