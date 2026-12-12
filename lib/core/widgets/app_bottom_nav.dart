import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../theme/app_theme.dart';
import 'app_icon.dart';

/// Bottom navigation bar with 5 tabs and centred Add button matching `.nav` in `design/*.html`.
class AppBottomNav extends StatelessWidget {
  const AppBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTabSelected,
    required this.onAddPressed,
    this.useSafeArea = true,
  });

  final int currentIndex;
  final ValueChanged<int> onTabSelected;
  final VoidCallback onAddPressed;
  final bool useSafeArea;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = context.l10n;

    final tabs = [
      (label: l10n.navHome, icon: AppIconType.home, index: 0),
      (label: l10n.navProperties, icon: AppIconType.building, index: 1),
      (label: l10n.navCustomers, icon: AppIconType.users, index: 2),
      (label: l10n.navSearch, icon: AppIconType.search, index: 3),
      (label: l10n.navMore, icon: AppIconType.menu, index: 4),
    ];

    final content = Container(
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border(
          top: BorderSide(
            color: colors.border,
            width: AppSpacing.borderWidth,
          ),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.xs,
        AppSpacing.xs,
        AppSpacing.xs,
        AppSpacing.unit,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          _NavItem(
            label: tabs[0].label,
            icon: tabs[0].icon,
            selected: currentIndex == 0,
            onTap: () => onTabSelected(0),
          ),
          _NavItem(
            label: tabs[1].label,
            icon: tabs[1].icon,
            selected: currentIndex == 1,
            onTap: () => onTabSelected(1),
          ),
          Padding(
            padding: const EdgeInsets.only(
              left: AppSpacing.xs,
              right: AppSpacing.xs,
              bottom: AppSpacing.sm,
            ),
            child: Semantics(
              button: true,
              label: l10n.navAddProperty,
              child: Material(
                color: colors.primary,
                borderRadius: BorderRadius.circular(AppRadii.card),
                child: InkWell(
                  onTap: onAddPressed,
                  borderRadius: BorderRadius.circular(AppRadii.card),
                  highlightColor: colors.primaryPressed,
                  child: SizedBox(
                    width: AppSpacing.navAddSize,
                    height: AppSpacing.navAddSize,
                    child: Center(
                      child: AppIcon(
                        AppIconType.plus,
                        size: AppSpacing.iconGrid,
                        color: colors.onPrimary,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          _NavItem(
            label: tabs[2].label,
            icon: tabs[2].icon,
            selected: currentIndex == 2,
            onTap: () => onTabSelected(2),
          ),
          _NavItem(
            label: tabs[3].label,
            icon: tabs[3].icon,
            selected: currentIndex == 3,
            onTap: () => onTabSelected(3),
          ),
          _NavItem(
            label: tabs[4].label,
            icon: tabs[4].icon,
            selected: currentIndex == 4,
            onTap: () => onTabSelected(4),
          ),
        ],
      ),
    );

    if (!useSafeArea) return content;

    return Container(
      color: colors.surface,
      child: SafeArea(top: false, child: content),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final AppIconType icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;
    final fg = selected ? colors.primary : colors.textSecondary;

    return Expanded(
      child: Semantics(
        button: true,
        selected: selected,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadii.control),
          child: Container(
            constraints: const BoxConstraints(minHeight: AppSpacing.touchTarget),
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AppIcon(
                  icon,
                  size: AppSpacing.iconGrid,
                  color: fg,
                  fillColor: selected ? colors.primaryTint : null,
                ),
                const SizedBox(height: AppSpacing.xxs),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxs),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      label,
                      maxLines: 1,
                      style: styles.caption.copyWith(
                        fontSize: 12.5,
                        color: fg,
                        fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
