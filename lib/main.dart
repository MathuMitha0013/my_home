import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/l10n/l10n.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_provider.dart';
import 'data/database/database_providers.dart';
import 'domain/entities/settings.dart';
import 'features/reminders/providers/schedule_providers.dart';
import 'features/settings/providers/settings_providers.dart';

void main() {
  runApp(const ProviderScope(child: MyHomeApp()));
}

/// Application-wide scroll behavior allowing touch, mouse, trackpad, and stylus dragging.
class AppScrollBehavior extends MaterialScrollBehavior {
  const AppScrollBehavior();

  @override
  Set<PointerDeviceKind> get dragDevices => const {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
        PointerDeviceKind.stylus,
        PointerDeviceKind.invertedStylus,
        PointerDeviceKind.trackpad,
        PointerDeviceKind.unknown,
      };
}

/// Root MY HOME application widget.
class MyHomeApp extends ConsumerStatefulWidget {
  const MyHomeApp({super.key});

  @override
  ConsumerState<MyHomeApp> createState() => _MyHomeAppState();
}

class _MyHomeAppState extends ConsumerState<MyHomeApp>
    with WidgetsBindingObserver {
  bool _startupRescheduled = false;
  DateTime? _backgroundedAt;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _startupRescheduled) return;
      _startupRescheduled = true;
      if (ref.read(enableStartupReminderRescheduleProvider)) {
        unawaited(_reschedulePendingOnStartup());
      }
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) {
      _backgroundedAt ??= DateTime.now();
      return;
    }
    if (state == AppLifecycleState.resumed) {
      final pausedAt = _backgroundedAt;
      _backgroundedAt = null;
      if (pausedAt == null || !mounted) return;
      final lock = ref.read(settingsProvider).appLock;
      if (!lock.enabled) return;
      final delay = switch (lock.lockAfter) {
        AppLockTimeout.immediately => Duration.zero,
        AppLockTimeout.oneMinute => const Duration(minutes: 1),
        AppLockTimeout.fiveMinutes => const Duration(minutes: 5),
      };
      if (DateTime.now().difference(pausedAt) >= delay) {
        final router = ref.read(appRouterProvider);
        final currentLoc =
            router.routerDelegate.currentConfiguration.uri.path;
        if (currentLoc != AppRoutes.pin) {
          router.go(AppRoutes.pin);
        }
      }
    }
  }

  Future<void> _reschedulePendingOnStartup() async {
    try {
      final loaded =
          await ref.read(driftSettingsStoreProvider).loadInitialState();
      if (!mounted) return;
      final l10n = lookupAppLocalizations(Locale(loaded.languageCode));
      await ref.read(scheduleActionsProvider).rescheduleAllPending(
            channelName: l10n.scheduleNotificationChannelName,
            channelDescription: l10n.scheduleNotificationChannelDesc,
            enabled: loaded.notifications.remindersEnabled,
          );
    } catch (_) {
      // Keep startup resilient if storage or notifications fail cleanly.
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeModeProvider);
    final locale = ref.watch(localeProvider);
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      onGenerateTitle: (context) => context.l10n.appName,
      debugShowCheckedModeBanner: false,
      scrollBehavior: const AppScrollBehavior(),
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeMode,
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: appLocalizationsDelegates,
      routerConfig: router,
    );
  }
}
