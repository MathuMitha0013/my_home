import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../theme/app_theme.dart';
import 'app_card.dart';
import 'app_chip.dart';
import 'app_icon.dart';

/// Property summary card supporting list and grid modes, selection checkbox, and favourite toggle.
class AppPropertyCard extends StatelessWidget {
  const AppPropertyCard({
    super.key,
    required this.code,
    required this.title,
    required this.location,
    required this.areaText,
    required this.priceText,
    required this.unitPriceText,
    required this.statusLabel,
    required this.statusTone,
    this.isFavorite = false,
    this.onFavoriteToggle,
    this.onTap,
    this.isGrid = false,
    this.selectionMode = false,
    this.selected = false,
    this.compactPhoto = false,
    this.showLocationPin = true,
    this.photoWidget,
  });

  final String code;
  final String title;
  final String location;
  final String areaText;
  final String priceText;
  final String unitPriceText;
  final String statusLabel;
  final AppChipTone statusTone;
  final bool isFavorite;
  final VoidCallback? onFavoriteToggle;
  final VoidCallback? onTap;
  final bool isGrid;
  final bool selectionMode;
  final bool selected;
  final bool compactPhoto;
  final bool showLocationPin;
  final Widget? photoWidget;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;
    final l10n = context.l10n;

    final photo = Container(
      width: isGrid
          ? double.infinity
          : (compactPhoto ? AppSpacing.compactPhotoWidth : AppSpacing.photoThumbWidth),
      height: isGrid
          ? AppSpacing.gridPhotoMinHeight
          : (compactPhoto ? AppSpacing.compactPhotoMinHeight : AppSpacing.photoThumbMinHeight),
      decoration: BoxDecoration(
        color: colors.placeholder,
        borderRadius: BorderRadius.circular(AppRadii.chip),
      ),
      clipBehavior: Clip.antiAlias,
      child: photoWidget ??
          Center(
            child: AppIcon(
              AppIconType.photoPlaceholder,
              size: AppSpacing.iconPlaceholder,
              color: colors.placeholderLine,
              strokeWidth: AppSpacing.placeholderStroke,
            ),
          ),
    );

    final leadingHeader = selectionMode
        ? AnimatedContainer(
            duration: AppDurations.motion,
            width: AppSpacing.checkboxSize,
            height: AppSpacing.checkboxSize,
            decoration: BoxDecoration(
              color: selected ? colors.primary : colors.surface,
              borderRadius: BorderRadius.circular(AppRadii.checkbox),
              border: Border.all(
                color: selected ? colors.primary : colors.border,
                width: AppSpacing.checkboxBorderWidth,
              ),
            ),
            child: selected
                ? Center(
                    child: AppIcon(
                      AppIconType.check,
                      size: AppSpacing.iconAuto,
                      color: colors.onPrimary,
                      strokeWidth: AppSpacing.checkboxStroke,
                    ),
                  )
                : null,
          )
        : Text(code, style: styles.caption);

    final starButton = Semantics(
      button: true,
      toggled: isFavorite,
      label: l10n.actionFavourite,
      child: InkWell(
        onTap: onFavoriteToggle,
        borderRadius: BorderRadius.circular(AppRadii.control),
        child: SizedBox(
          width: AppSpacing.starButtonSize,
          height: AppSpacing.starButtonSize,
          child: Center(
            child: AppIcon(
              AppIconType.star,
              size: AppSpacing.iconGrid,
              color: isFavorite ? colors.warning : colors.textSecondary,
              fillColor: isFavorite ? colors.warning : null,
            ),
          ),
        ),
      ),
    );

    final details = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            leadingHeader,
            starButton,
          ],
        ),
        Text(
          title,
          style: styles.bodyStrong,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: AppSpacing.xxs),
        Row(
          children: [
            if (showLocationPin) ...[
              AppIcon(
                AppIconType.pin,
                size: AppSpacing.iconInline,
                color: colors.textSecondary,
              ),
              const SizedBox(width: AppSpacing.xs),
            ],
            Expanded(
              child: Text(
                location,
                style: styles.caption,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xxs),
        Text(
          areaText,
          style: styles.body,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: AppSpacing.xxs),
        Text(priceText, style: styles.price),
        const SizedBox(height: AppSpacing.xxs),
        if (isGrid) ...[
          Text(
            unitPriceText,
            style: styles.caption,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: AppSpacing.xs),
          AppStatusChip(label: statusLabel, tone: statusTone),
        ] else
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  unitPriceText,
                  style: styles.caption,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: AppSpacing.unit),
              AppStatusChip(label: statusLabel, tone: statusTone),
            ],
          ),
      ],
    );

    return AppCard(
      onTap: onTap,
      selected: selected,
      padding: const EdgeInsets.all(AppSpacing.cardGap),
      child: isGrid
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                photo,
                const SizedBox(height: AppSpacing.cardGap),
                details,
              ],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                photo,
                const SizedBox(width: AppSpacing.cardGap),
                Expanded(child: details),
              ],
            ),
    );
  }
}
