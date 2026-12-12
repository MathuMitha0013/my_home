import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/l10n.dart';
import '../../core/router/app_routes.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/widgets.dart';
import '../../domain/entities/settings.dart';
import 'providers/settings_providers.dart';
import 'widgets/settings_components.dart';

/// App lock setup and settings screen matching `#lock` in Batch 9 HTML.
class AppLockScreen extends ConsumerWidget {
  const AppLockScreen({super.key});

  String _timeoutLabel(AppLocalizations l10n, AppLockTimeout timeout) {
    return switch (timeout) {
      AppLockTimeout.immediately => l10n.lockAfterImmediately,
      AppLockTimeout.oneMinute => l10n.lockAfterOneMinute,
      AppLockTimeout.fiveMinutes => l10n.lockAfterFiveMinutes,
    };
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final colors = context.colors;
    final lock = ref.watch(settingsProvider).appLock;
    final ctrl = ref.read(settingsProvider.notifier);

    return Scaffold(
      backgroundColor: colors.bg,
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              title: l10n.moreAppLock,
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
                  if (!lock.enabled) ...[
                    SettingsNoteCard(
                      icon: AppIconType.shieldCheck,
                      text: l10n.lockInfoNote,
                    ),
                    const SizedBox(height: AppSpacing.screenMargin),
                    SettingsGroup(
                      title: l10n.lockStatusHeading,
                      children: [
                        SettingsRow(
                          label: l10n.moreAppLock,
                          valueText: l10n.moreStatusOff,
                          showChevron: false,
                          showDivider: false,
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.screenMargin),
                    SettingsNoteCard(
                      icon: AppIconType.alertCircle,
                      text: l10n.lockWarnNote,
                      tone: SettingsNoteTone.warning,
                    ),
                  ] else ...[
                    SettingsGroup(
                      title: l10n.lockStatusHeading,
                      children: [
                        SettingsRow(
                          label: l10n.moreAppLock,
                          trailingWidget: AppStatusChip(
                            label: l10n.moreStatusOn,
                            tone: AppChipTone.success,
                          ),
                          showChevron: false,
                        ),
                        SettingsRow(
                          label: l10n.lockChangePin,
                          onTap: () async {
                            final updated = await context.push<bool>(
                              AppRoutes.settingsPinSetup,
                            );
                            if (updated == true && context.mounted) {
                              showAppSnackBar(
                                context: context,
                                message: l10n.lockOnToast,
                              );
                            }
                          },
                        ),
                        SettingsToggleRow(
                          leadingIcon: AppIconType.fingerprint,
                          label: l10n.lockFingerprintToggle,
                          value: lock.fingerprintEnabled,
                          onChanged: ctrl.setFingerprintUnlock,
                        ),
                        SettingsRow(
                          label: l10n.lockAfterLabel,
                          valueText: _timeoutLabel(l10n, lock.lockAfter),
                          showDivider: false,
                          onTap: () async {
                            final picked =
                                await showSettingsOptionPicker<AppLockTimeout>(
                              context: context,
                              title: l10n.lockAfterLabel,
                              selectedValue: lock.lockAfter,
                              options:
                                  <({AppLockTimeout value, String label})>[
                                (
                                  value: AppLockTimeout.immediately,
                                  label: l10n.lockAfterImmediately,
                                ),
                                (
                                  value: AppLockTimeout.oneMinute,
                                  label: l10n.lockAfterOneMinute,
                                ),
                                (
                                  value: AppLockTimeout.fiveMinutes,
                                  label: l10n.lockAfterFiveMinutes,
                                ),
                              ],
                            );
                            if (picked != null) {
                              ctrl.setLockAfter(picked);
                            }
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.screenMargin),
                    SettingsNoteCard(
                      icon: AppIconType.alertCircle,
                      text: l10n.lockWarnNoteShort,
                      tone: SettingsNoteTone.warning,
                    ),
                  ],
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
              child: lock.enabled
                  ? AppButton(
                      label: l10n.lockTurnOffButton,
                      variant: AppButtonVariant.secondary,
                      expanded: true,
                      onPressed: () async {
                        final confirmed = await showAppConfirmDialog(
                          context: context,
                          title: l10n.lockTurnOffDialogTitle,
                          message: l10n.lockTurnOffDialogBody,
                          cancelLabel: l10n.lockTurnOffKeep,
                          confirmLabel: l10n.lockTurnOffConfirm,
                          destructive: true,
                        );
                        if (confirmed != true || !context.mounted) return;
                        await ctrl.disableAppLock();
                        if (!context.mounted) return;
                        showAppSnackBar(
                          context: context,
                          message: l10n.lockOffToast,
                        );
                      },
                    )
                  : AppButton(
                      label: l10n.lockSetupButton,
                      expanded: true,
                      onPressed: () async {
                        final updated = await context.push<bool>(
                          AppRoutes.settingsPinSetup,
                        );
                        if (updated == true && context.mounted) {
                          showAppSnackBar(
                            context: context,
                            message: l10n.lockOnToast,
                          );
                        }
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
