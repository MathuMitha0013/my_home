import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/l10n.dart';
import '../../core/router/app_routes.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/widgets.dart';
import '../../data/database/database_providers.dart';
import '../settings/providers/settings_providers.dart';

/// Launch splash screen matching `#v-splash` in `MY HOME batch 1_ launch and home.html`.
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key, this.autoNavigate = true});

  final bool autoNavigate;

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    if (widget.autoNavigate) {
      _timer = Timer(const Duration(milliseconds: 1600), _navigateNext);
    }
  }

  Future<void> _navigateNext() async {
    if (!mounted) return;
    final currentState = ref.read(settingsProvider);
    var lockEnabled = currentState.appLock.enabled;
    var onboardingCompleted = currentState.onboardingCompleted;
    if (!lockEnabled && !onboardingCompleted) {
      try {
        final loaded =
            await ref.read(driftSettingsStoreProvider).loadInitialState();
        lockEnabled = loaded.appLock.enabled;
        onboardingCompleted = loaded.onboardingCompleted;
      } catch (_) {}
    }
    if (!mounted) return;
    if (lockEnabled) {
      context.go(AppRoutes.pin);
    } else if (onboardingCompleted) {
      context.go(AppRoutes.home);
    } else {
      context.go(AppRoutes.welcome);
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: colors.bg,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.screenMargin),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const MyHomeAppIcon(size: 72),
                const SizedBox(height: AppSpacing.unit),
                Text(l10n.appName, style: styles.title),
                const SizedBox(height: AppSpacing.unit),
                Text(
                  l10n.appTagline,
                  style: styles.caption,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
