import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/l10n.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/widgets.dart';
import '../reminders/providers/schedule_providers.dart';
import 'providers/settings_providers.dart';
import 'widgets/settings_components.dart';

/// Notifications preferences screen matching `#notif` in Batch 9 HTML.
class NotificationsSettingsScreen extends ConsumerWidget {
  const NotificationsSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final colors = context.colors;
    final prefs = ref.watch(settingsProvider).notifications;
    final ctrl = ref.read(settingsProvider.notifier);

    return Scaffold(
      backgroundColor: colors.bg,
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              title: l10n.settingsNotifications,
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
                  SettingsNoteCard(
                    icon: AppIconType.shieldCheck,
                    text: l10n.notifPermissionNote,
                  ),
                  const SizedBox(height: AppSpacing.screenMargin),
                  SettingsGroup(
                    title: l10n.notifSectionTitle,
                    children: [
                      SettingsToggleRow(
                        label: l10n.notifReminders,
                        subtitle: l10n.notifRemindersDesc,
                        value: prefs.remindersEnabled,
                        onChanged: (v) {
                          ctrl.updateNotifications(
                            prefs.copyWith(remindersEnabled: v),
                          );
                          unawaited(
                            ref
                                .read(scheduleActionsProvider)
                                .rescheduleAllPending(
                                  channelName:
                                      l10n.scheduleNotificationChannelName,
                                  channelDescription:
                                      l10n.scheduleNotificationChannelDesc,
                                  enabled: v,
                                ),
                          );
                        },
                      ),
                      SettingsToggleRow(
                        label: l10n.notifSiteVisits,
                        subtitle: l10n.notifSiteVisitsDesc,
                        value: prefs.siteVisitsEnabled,
                        onChanged: (v) => ctrl.updateNotifications(
                          prefs.copyWith(siteVisitsEnabled: v),
                        ),
                      ),
                      SettingsToggleRow(
                        label: l10n.notifOverdueSummary,
                        subtitle: l10n.notifOverdueSummaryDesc,
                        value: prefs.overdueSummaryEnabled,
                        onChanged: (v) => ctrl.updateNotifications(
                          prefs.copyWith(overdueSummaryEnabled: v),
                        ),
                      ),
                      SettingsToggleRow(
                        label: l10n.notifPendingBrokerage,
                        subtitle: l10n.notifPendingBrokerageDesc,
                        value: prefs.brokerageWeeklyEnabled,
                        showDivider: false,
                        onChanged: (v) => ctrl.updateNotifications(
                          prefs.copyWith(brokerageWeeklyEnabled: v),
                        ),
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
