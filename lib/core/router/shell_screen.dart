import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../widgets/app_bottom_nav.dart';
import '../widgets/choose_category_sheet.dart';

/// Controls whether the main bottom navigation bar is hidden (e.g. during multi-select).
class HideShellNavNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void setHidden(bool hidden) => state = hidden;
}

final hideShellNavProvider = NotifierProvider<HideShellNavNotifier, bool>(
  HideShellNavNotifier.new,
);

/// Bottom-navigation shell hosting the 5 top-level tabs and centred Add property CTA.
class MainShellScreen extends ConsumerWidget {
  const MainShellScreen({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hideNav = ref.watch(hideShellNavProvider);
    final colors = context.colors;

    return Scaffold(
      backgroundColor: colors.bg,
      body: navigationShell,
      bottomNavigationBar: hideNav
          ? null
          : AppBottomNav(
              currentIndex: navigationShell.currentIndex,
              onTabSelected: (index) {
                navigationShell.goBranch(
                  index,
                  initialLocation: index == navigationShell.currentIndex,
                );
              },
              onAddPressed: () => showChooseCategorySheet(context),
            ),
    );
  }
}
