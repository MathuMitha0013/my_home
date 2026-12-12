import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';

/// Semantic tone for [SettingsNoteCard].
enum SettingsNoteTone {
  neutral,
  warning,
  error,
  success,
}

/// 48x48 rounded-square avatar matching `.av` in Batch 9 HTML.
class SettingsAvatar extends StatelessWidget {
  const SettingsAvatar({super.key, required this.letter});

  final String letter;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;

    return Container(
      width: AppSpacing.avatarSize,
      height: AppSpacing.avatarSize,
      decoration: BoxDecoration(
        color: colors.primaryTint,
        borderRadius: BorderRadius.circular(AppRadii.control),
      ),
      alignment: Alignment.center,
      child: Text(
        letter,
        style: styles.heading.copyWith(color: colors.primary),
      ),
    );
  }
}

/// Section header + card wrapper matching `.grp` in Batch 9 HTML.
class SettingsGroup extends StatelessWidget {
  const SettingsGroup({
    super.key,
    required this.title,
    required this.children,
  });

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final styles = context.textStyles;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.xs,
            0,
            AppSpacing.xs,
            AppSpacing.unit,
          ),
          child: Text(
            title,
            style: styles.caption.copyWith(fontWeight: FontWeight.w600),
          ),
        ),
        AppCard(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: children,
          ),
        ),
      ],
    );
  }
}

/// Navigation or detail row inside a [SettingsGroup] matching `.row` in Batch 9.
class SettingsRow extends StatelessWidget {
  const SettingsRow({
    super.key,
    required this.label,
    this.subtitle,
    this.valueText,
    this.trailingWidget,
    this.leadingIcon,
    this.onTap,
    this.showChevron = true,
    this.showDivider = true,
  });

  final String label;
  final String? subtitle;
  final String? valueText;
  final Widget? trailingWidget;
  final AppIconType? leadingIcon;
  final VoidCallback? onTap;
  final bool showChevron;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;

    final content = Container(
      constraints: const BoxConstraints(minHeight: AppSpacing.listItemMinHeight),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.cardGap,
        vertical: AppSpacing.unit,
      ),
      decoration: showDivider
          ? BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: colors.border,
                  width: AppSpacing.borderWidth,
                ),
              ),
            )
          : null,
      child: Row(
        children: [
          if (leadingIcon != null) ...[
            Container(
              width: AppSpacing.listIconBoxSize,
              height: AppSpacing.listIconBoxSize,
              decoration: BoxDecoration(
                color: colors.neutralTint,
                borderRadius: BorderRadius.circular(AppRadii.control),
              ),
              child: Center(
                child: AppIcon(
                  leadingIcon!,
                  size: AppSpacing.iconGrid,
                  color: colors.textSecondary,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.cardGap),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(label, style: styles.body),
                if (subtitle != null && subtitle!.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.xxs),
                  Text(subtitle!, style: styles.caption),
                ],
              ],
            ),
          ),
          if (trailingWidget != null) ...[
            const SizedBox(width: AppSpacing.unit),
            trailingWidget!,
          ] else if (valueText != null && valueText!.isNotEmpty) ...[
            const SizedBox(width: AppSpacing.unit),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 160),
              child: Text(
                valueText!,
                textAlign: TextAlign.right,
                overflow: TextOverflow.ellipsis,
                style: styles.body.copyWith(color: colors.textSecondary),
              ),
            ),
          ],
          if (onTap != null && showChevron) ...[
            const SizedBox(width: AppSpacing.unit),
            AppIcon(
              AppIconType.chevronRight,
              size: AppSpacing.iconSmall,
              color: colors.textSecondary,
            ),
          ],
        ],
      ),
    );

    if (onTap == null) return content;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        hoverColor: colors.primaryTint,
        highlightColor: colors.primaryTint,
        child: content,
      ),
    );
  }
}

/// Accessible 48x28 pill switch matching `.tg` in Batch 9 HTML.
class AppToggleSwitch extends StatelessWidget {
  const AppToggleSwitch({
    super.key,
    required this.value,
    required this.onChanged,
    this.semanticLabel,
  });

  final bool value;
  final ValueChanged<bool> onChanged;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Semantics(
      toggled: value,
      label: semanticLabel,
      child: GestureDetector(
        onTap: () => onChanged(!value),
        behavior: HitTestBehavior.opaque,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.unit),
          child: AnimatedContainer(
            duration: AppDurations.motion,
            width: AppSpacing.switchWidth,
            height: AppSpacing.switchHeight,
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              color: value ? colors.primary : colors.neutralTint,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: value ? colors.primary : colors.border,
                width: AppSpacing.borderWidth,
              ),
            ),
            alignment: value ? Alignment.centerRight : Alignment.centerLeft,
            child: Container(
              width: AppSpacing.switchThumbSize,
              height: AppSpacing.switchThumbSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: colors.surface,
                border: Border.all(
                  color: value ? colors.surface : colors.border,
                  width: AppSpacing.borderWidth,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Switch row inside a [SettingsGroup].
class SettingsToggleRow extends StatelessWidget {
  const SettingsToggleRow({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.subtitle,
    this.leadingIcon,
    this.showDivider = true,
  });

  final String label;
  final String? subtitle;
  final AppIconType? leadingIcon;
  final bool value;
  final ValueChanged<bool> onChanged;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    return SettingsRow(
      label: label,
      subtitle: subtitle,
      leadingIcon: leadingIcon,
      showChevron: false,
      showDivider: showDivider,
      trailingWidget: AppToggleSwitch(
        value: value,
        semanticLabel: label,
        onChanged: onChanged,
      ),
    );
  }
}

/// Alert/note banner card matching `.note`, `.note.w`, and `.note.e` in Batch 9 HTML.
class SettingsNoteCard extends StatelessWidget {
  const SettingsNoteCard({
    super.key,
    required this.icon,
    required this.text,
    this.tone = SettingsNoteTone.neutral,
    this.child,
  });

  final AppIconType icon;
  final String text;
  final SettingsNoteTone tone;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;

    final (bg, border, iconColor) = switch (tone) {
      SettingsNoteTone.neutral => (colors.surface, colors.border, colors.textSecondary),
      SettingsNoteTone.warning => (colors.warningTint, colors.warning, colors.warning),
      SettingsNoteTone.error => (colors.errorTint, colors.error, colors.error),
      SettingsNoteTone.success => (colors.successTint, colors.success, colors.success),
    };

    return Container(
      padding: const EdgeInsets.all(AppSpacing.cardGap),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppRadii.card),
        border: Border.all(color: border, width: AppSpacing.borderWidth),
        boxShadow: AppShadows.forCard(colors),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppIcon(icon, size: AppSpacing.iconGrid, color: iconColor),
          const SizedBox(width: AppSpacing.cardGap),
          Expanded(
            child: child ?? Text(text, style: styles.body),
          ),
        ],
      ),
    );
  }
}

/// Shows a single-choice bottom sheet matching `pick()` in Batch 9 HTML.
Future<T?> showSettingsOptionPicker<T>({
  required BuildContext context,
  required String title,
  required List<({T value, String label})> options,
  required T selectedValue,
}) {
  return showAppBottomSheet<T>(
    context: context,
    title: title,
    builder: (sheetCtx) => Column(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(options.length, (i) {
        final opt = options[i];
        final isSelected = opt.value == selectedValue;
        return AppListItem(
          title: opt.label,
          showChevron: false,
          showBottomBorder: i < options.length - 1,
          trailing: isSelected
              ? AppIcon(
                  AppIconType.check,
                  size: AppSpacing.iconSmall,
                  color: sheetCtx.colors.primary,
                )
              : null,
          onTap: () => Navigator.of(sheetCtx).pop(opt.value),
        );
      }),
    ),
  );
}
