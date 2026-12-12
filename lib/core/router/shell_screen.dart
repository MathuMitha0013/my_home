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

/// Bottom-navigation shell hosting the 5 top-level tabs with back-stack history.
class MainShellScreen extends ConsumerStatefulWidget {
  const MainShellScreen({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  ConsumerState<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends ConsumerState<MainShellScreen> {
  final List<int> _tabHistory = <int>[0];

  @override
  void initState() {
    super.initState();
    final initial = widget.navigationShell.currentIndex;
    if (initial != 0) {
      _tabHistory.add(initial);
    }
  }

  @override
  void didUpdateWidget(covariant MainShellScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    final current = widget.navigationShell.currentIndex;
    if (_tabHistory.isEmpty || _tabHistory.last != current) {
      if (current == 0) {
        _tabHistory
          ..clear()
          ..add(0);
      } else {
        _tabHistory.remove(current);
        _tabHistory.add(current);
      }
    }
  }

  void _selectTab(int index) {
    final current = widget.navigationShell.currentIndex;
    if (index != current) {
      setState(() {
        if (index == 0) {
          _tabHistory
            ..clear()
            ..add(0);
        } else {
          _tabHistory.remove(index);
          _tabHistory.add(index);
        }
      });
    }
    widget.navigationShell.goBranch(
      index,
      initialLocation: index == current,
    );
  }

  void _handleBack() {
    if (_tabHistory.length > 1) {
      setState(() => _tabHistory.removeLast());
      final previousIndex = _tabHistory.last;
      widget.navigationShell.goBranch(previousIndex);
      return;
    }
    if (widget.navigationShell.currentIndex != 0) {
      setState(() {
        _tabHistory
          ..clear()
          ..add(0);
      });
      widget.navigationShell.goBranch(0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final hideNav = ref.watch(hideShellNavProvider);
    final colors = context.colors;
    final canExitApp =
        widget.navigationShell.currentIndex == 0 && _tabHistory.length <= 1;

    return PopScope(
      canPop: canExitApp,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          _handleBack();
        }
      },
      child: Scaffold(
        backgroundColor: colors.bg,
        body: widget.navigationShell,
        bottomNavigationBar: hideNav
            ? null
            : AppBottomNav(
                currentIndex: widget.navigationShell.currentIndex,
                onTabSelected: _selectTab,
                onAddPressed: () => showChooseCategorySheet(context),
              ),
      ),
    );
  }
}
