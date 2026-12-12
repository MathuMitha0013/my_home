import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'app_button.dart';
import 'app_icon.dart';

/// Top bar matching `.bar` in `design/*.html`.
class AppTopBar extends StatelessWidget {
  const AppTopBar({
    super.key,
    required this.title,
    this.subtitle,
    this.leadingIcon,
    this.leadingTooltip,
    this.onLeadingPressed,
    this.actions = const <Widget>[],
    this.titleStyle,
  });

  final String title;
  final String? subtitle;
  final AppIconType? leadingIcon;
  final String? leadingTooltip;
  final VoidCallback? onLeadingPressed;
  final List<Widget> actions;
  final TextStyle? titleStyle;

  @override
  Widget build(BuildContext context) {
    final styles = context.textStyles;

    return Container(
      constraints: const BoxConstraints(minHeight: AppSpacing.topBarHeight),
      padding: EdgeInsets.only(
        left: leadingIcon != null ? AppSpacing.xs : AppSpacing.screenMargin,
        right: AppSpacing.unit,
      ),
      child: Row(
        children: [
          if (leadingIcon != null) ...[
            AppIconButton(
              icon: leadingIcon!,
              tooltip: leadingTooltip ?? title,
              onPressed: onLeadingPressed,
            ),
            const SizedBox(width: AppSpacing.xs),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: titleStyle ?? styles.heading,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (subtitle != null && subtitle!.isNotEmpty)
                  Text(
                    subtitle!,
                    style: styles.caption,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
              ],
            ),
          ),
          ...actions,
        ],
      ),
    );
  }
}
