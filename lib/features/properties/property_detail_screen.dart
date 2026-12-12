import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/l10n/l10n.dart';
import '../../core/router/app_routes.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/money_formatter.dart';
import '../../core/widgets/widgets.dart';
import '../../domain/entities/property.dart';
import '../../domain/entities/property_enums.dart';
import '../media/providers/media_providers.dart';
import '../media/widgets/media_sheets.dart';
import 'property_detail_tabs.dart';
import 'providers/property_providers.dart';
import 'utils/property_formatters.dart';

/// Property detail screen matching `#v-det` in `MY HOME batch 2_ properties.html`.
class PropertyDetailScreen extends ConsumerStatefulWidget {
  const PropertyDetailScreen({super.key, required this.propertyId});

  final String propertyId;

  @override
  ConsumerState<PropertyDetailScreen> createState() =>
      _PropertyDetailScreenState();
}

class _PropertyDetailScreenState extends ConsumerState<PropertyDetailScreen> {
  int _tabIndex = 0;
  int _carouselIndex = 0;

  Future<void> _openStatusSheet(
    BuildContext context,
    PropertyEntity property,
  ) async {
    final l10n = context.l10n;
    var selectedStatus = property.status;
    const statuses = <PropertyStatus>[
      PropertyStatus.available,
      PropertyStatus.reserved,
      PropertyStatus.sold,
      PropertyStatus.rented,
      PropertyStatus.onHold,
      PropertyStatus.withdrawn,
    ];

    final updated = await showAppBottomSheet<PropertyStatus>(
      context: context,
      title: l10n.galleryChangeStatus,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) => Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ...List.generate(statuses.length, (i) {
              final s = statuses[i];
              return AppListItem(
                title: PropertyFormatters.statusLabel(l10n, s),
                showChevron: false,
                showBottomBorder: i < statuses.length - 1,
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AppStatusChip(
                      label: PropertyFormatters.statusLabel(l10n, s),
                      tone: PropertyFormatters.statusTone(s),
                    ),
                    if (s == selectedStatus) ...[
                      const SizedBox(width: AppSpacing.unit),
                      AppIcon(
                        AppIconType.check,
                        size: AppSpacing.iconSmall,
                        color: ctx.colors.primary,
                      ),
                    ],
                  ],
                ),
                onTap: () => setSheetState(() => selectedStatus = s),
              );
            }),
            const SizedBox(height: AppSpacing.cardGap),
            AppButton(
              label: l10n.actionUpdateStatus,
              expanded: true,
              onPressed: () => Navigator.of(ctx).pop(selectedStatus),
            ),
          ],
        ),
      ),
    );

    if (updated != null && updated != property.status && context.mounted) {
      await ref.read(updatePropertyStatusUseCaseProvider)(property.id, updated);
      if (context.mounted) {
        showAppSnackBar(
          context: context,
          message: l10n.statusChangedTo(
            PropertyFormatters.statusLabel(l10n, updated),
          ),
          actionLabel: l10n.actionDismiss,
        );
      }
    }
  }

  Future<void> _handleOverflow(
    BuildContext context,
    PropertyEntity property,
    String action,
  ) async {
    final l10n = context.l10n;
    switch (action) {
      case 'edit':
        context.push(AppRoutes.editProperty(property.id));
      case 'shortlist':
        await ref.read(toggleShortlistedUseCaseProvider)(property.id);
      case 'dup':
        await ref.read(duplicatePropertyUseCaseProvider)(property.id);
        if (context.mounted) {
          showAppSnackBar(
            context: context,
            message: l10n.propertyDuplicated(property.code),
            actionLabel: l10n.actionDismiss,
          );
        }
      case 'unarch':
        await ref.read(unarchivePropertiesUseCaseProvider)([property.id]);
        if (context.mounted) {
          showAppSnackBar(
            context: context,
            message: l10n.propertyUnarchived(property.code),
            actionLabel: l10n.actionDismiss,
          );
        }
      case 'arch':
        final confirmed = await showAppConfirmDialog(
          context: context,
          title: l10n.archiveOneTitle(property.code),
          message: l10n.archiveOneBody(property.name),
          cancelLabel: l10n.actionCancel,
          confirmLabel: l10n.actionArchive,
        );
        if (!confirmed || !context.mounted) return;
        await ref.read(archivePropertiesUseCaseProvider)([property.id]);
        if (context.mounted) {
          context.pop();
          showAppSnackBar(
            context: context,
            message: l10n.propertyArchived(property.code),
            actionLabel: l10n.actionDismiss,
          );
        }
      case 'del':
        final confirmed = await showAppConfirmDialog(
          context: context,
          title: l10n.deletePropertyTitle(property.code),
          message: l10n.deletePropertyBody(
            property.name,
            property.locationDisplay,
          ),
          cancelLabel: l10n.actionCancel,
          confirmLabel: l10n.actionDeleteProperty,
          destructive: true,
        );
        if (!confirmed || !context.mounted) return;
        await ref.read(deletePropertyUseCaseProvider)(property.id);
        if (context.mounted) {
          context.pop();
          showAppSnackBar(
            context: context,
            message: l10n.propertyDeleted(property.code),
            actionLabel: l10n.actionDismiss,
          );
        }
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;
    final l10n = context.l10n;
    final propertyAsync = ref.watch(propertyDetailProvider(widget.propertyId));

    return propertyAsync.when(
      loading: () => Scaffold(
        backgroundColor: colors.bg,
        body: const SafeArea(child: Center(child: CircularProgressIndicator())),
      ),
      error: (_, _) => Scaffold(
        backgroundColor: colors.bg,
        body: SafeArea(
          child: Column(
            children: [
              AppTopBar(
                title: l10n.propertiesTitle,
                leadingIcon: AppIconType.back,
                leadingTooltip: l10n.actionBack,
                onLeadingPressed: () => context.pop(),
              ),
              AppErrorState(
                message: l10n.errorLoadPropertiesMessage,
                retryLabel: l10n.actionRetry,
                onRetry: () =>
                    ref.invalidate(propertyDetailProvider(widget.propertyId)),
              ),
            ],
          ),
        ),
      ),
      data: (property) {
        if (property == null) {
          return Scaffold(
            backgroundColor: colors.bg,
            body: SafeArea(
              child: Column(
                children: [
                  AppTopBar(
                    title: l10n.propertiesTitle,
                    leadingIcon: AppIconType.back,
                    leadingTooltip: l10n.actionBack,
                    onLeadingPressed: () => context.pop(),
                  ),
                  AppEmptyState(
                    icon: AppIconType.building,
                    message: l10n.emptyPropertiesMessage,
                  ),
                ],
              ),
            ),
          );
        }

        final mediaBundle =
            ref.watch(propertyMediaBundleProvider(property.id)).asData?.value;
        final photos = mediaBundle?.photos ?? const [];
        final slideCount = photos.isNotEmpty
            ? photos.length
            : (property.photoCount > 0 ? property.photoCount : 4);
        final tabLabels = [
          l10n.detailTabOverview,
          l10n.detailTabMedia,
          l10n.detailTabDocuments,
          l10n.detailTabVisits,
          l10n.detailTabPriceHistory,
          l10n.detailTabNotes,
          l10n.detailTabBrokerage,
        ];

        return Scaffold(
          backgroundColor: colors.bg,
          body: SafeArea(
            child: Column(
              children: [
                AppTopBar(
                  title: property.code,
                  titleStyle: styles.bodyStrong,
                  leadingIcon: AppIconType.back,
                  leadingTooltip: l10n.actionBack,
                  onLeadingPressed: () => context.pop(),
                  actions: [
                    AppIconButton(
                      icon: AppIconType.star,
                      tooltip: l10n.actionFavourite,
                      isActive: property.isFavorite,
                      iconColor: property.isFavorite
                          ? colors.warning
                          : colors.text,
                      fillColor: property.isFavorite ? colors.warning : null,
                      onPressed: () =>
                          ref.read(toggleFavoriteUseCaseProvider)(property.id),
                    ),
                    PopupMenuButton<String>(
                      color: colors.surface,
                      tooltip: l10n.moreOptions,
                      icon: AppIcon(
                        AppIconType.moreDots,
                        color: colors.text,
                      ),
                      onSelected: (v) => _handleOverflow(context, property, v),
                      itemBuilder: (ctx) => [
                        PopupMenuItem(
                          value: 'edit',
                          child: Text(l10n.actionEdit, style: styles.body),
                        ),
                        PopupMenuItem(
                          value: 'shortlist',
                          child: Text(
                            property.isShortlisted
                                ? l10n.actionShortlisted
                                : l10n.actionShortlist,
                            style: styles.body,
                          ),
                        ),
                        PopupMenuItem(
                          value: 'dup',
                          child: Text(l10n.actionDuplicate, style: styles.body),
                        ),
                        PopupMenuItem(
                          value: property.isArchived ? 'unarch' : 'arch',
                          child: Text(
                            property.isArchived
                                ? l10n.actionUnarchive
                                : l10n.actionArchive,
                            style: styles.body,
                          ),
                        ),
                        PopupMenuItem(
                          value: 'del',
                          child: Text(
                            l10n.actionDelete,
                            style: styles.body.copyWith(color: colors.error),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Expanded(
                  child: ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.only(bottom: AppSpacing.screenMargin),
                    children: [
                      SizedBox(
                        height: 220,
                        child: Stack(
                          children: [
                            PageView.builder(
                              itemCount: slideCount,
                              onPageChanged: (i) =>
                                  setState(() => _carouselIndex = i),
                              itemBuilder: (_, index) {
                                final placeholderSlide = Container(
                                  color: colors.placeholder,
                                  child: Center(
                                    child: AppIcon(
                                      AppIconType.photoPlaceholder,
                                      size: 64,
                                      color: colors.placeholderLine,
                                      strokeWidth: 1.25,
                                    ),
                                  ),
                                );
                                if (index < photos.length) {
                                  final photo = photos[index];
                                  final relPath = photo.relativePath.isNotEmpty
                                      ? photo.relativePath
                                      : photo.thumbnailRelativePath;
                                  if (!photo.isMissing && relPath.isNotEmpty) {
                                    return GestureDetector(
                                      onTap: () => context.push(
                                        AppRoutes.propertyPhotoViewer(
                                          property.id,
                                          index,
                                        ),
                                      ),
                                      child: MediaLocalFileImage(
                                        relativePath: relPath,
                                        fallback: placeholderSlide,
                                      ),
                                    );
                                  }
                                }
                                return placeholderSlide;
                              },
                            ),
                            Positioned(
                              right: AppSpacing.cardGap,
                              bottom: AppSpacing.cardGap,
                              child: AppStatusChip(
                                label: '${_carouselIndex + 1} / $slideCount',
                                tone: AppChipTone.sold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.screenMargin,
                          AppSpacing.screenMargin,
                          AppSpacing.screenMargin,
                          AppSpacing.unit,
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(property.name, style: styles.heading),
                                  const SizedBox(height: AppSpacing.xxs),
                                  Row(
                                    children: [
                                      AppIcon(
                                        AppIconType.pin,
                                        size: AppSpacing.iconInline,
                                        color: colors.textSecondary,
                                      ),
                                      const SizedBox(width: AppSpacing.xs),
                                      Expanded(
                                        child: Text(
                                          property.locationDisplay,
                                          style: styles.caption,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: AppSpacing.cardGap),
                            InkWell(
                              onTap: () => _openStatusSheet(context, property),
                              borderRadius: BorderRadius.circular(AppRadii.chip),
                              child: AppStatusChip(
                                label:
                                    '${PropertyFormatters.statusLabel(l10n, property.status)} ▾',
                                tone: PropertyFormatters.statusTone(
                                  property.status,
                                ),
                                minHeight: AppSpacing.iconEmpty,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.screenMargin,
                        ),
                        child: AppCard(
                          padding: const EdgeInsets.all(AppSpacing.screenMargin),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(l10n.detailAskingPrice, style: styles.caption),
                              Text(
                                MoneyFormatter.formatPaise(
                                  property.askingPricePaise,
                                ),
                                style: styles.title,
                              ),
                              Text(
                                '${PropertyFormatters.unitPriceSummary(l10n, property)} · ${PropertyFormatters.areaSummary(l10n, property)}',
                                style: styles.body.copyWith(
                                  color: colors.textSecondary,
                                ),
                              ),
                              if (property.negotiationPricePaise != null &&
                                  property.negotiationPricePaise! > 0) ...[
                                const SizedBox(height: AppSpacing.cardGap),
                                Divider(
                                  height: AppSpacing.borderWidth,
                                  color: colors.border,
                                ),
                                const SizedBox(height: AppSpacing.cardGap),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        AppIcon(
                                          AppIconType.lock,
                                          size: AppSpacing.iconAuto,
                                          color: colors.textSecondary,
                                        ),
                                        const SizedBox(width: AppSpacing.xs),
                                        Text(
                                          l10n.detailNegotiationPrice,
                                          style: styles.body.copyWith(
                                            color: colors.textSecondary,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Text(
                                      MoneyFormatter.formatPaise(
                                        property.negotiationPricePaise!,
                                      ),
                                      style: styles.body.copyWith(
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: AppSpacing.xs),
                                AppPrivacyLabel(
                                  text: l10n.detailInternalPdfNote,
                                  compact: true,
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.screenMargin),
                      AppTabs(
                        labels: tabLabels,
                        selectedIndex: _tabIndex,
                        onChanged: (i) => setState(() => _tabIndex = i),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(AppSpacing.screenMargin),
                        child: PropertyDetailTabContent(
                          tabIndex: _tabIndex,
                          property: property,
                        ),
                      ),
                    ],
                  ),
                ),
                _buildBottomActionBar(context, property),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildBottomActionBar(
    BuildContext context,
    PropertyEntity property,
  ) {
    final colors = context.colors;
    final l10n = context.l10n;

    return Container(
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
      child: Row(
        children: [
          Expanded(
            flex: 12,
            child: _CompactActionButton(
              icon: AppIconType.call,
              label: l10n.actionCall,
              primary: true,
              onPressed: () async {
                final clean = property.ownerPhone.replaceAll(RegExp(r'\D'), '');
                if (clean.isNotEmpty) {
                  final uri = Uri(scheme: 'tel', path: clean);
                  try {
                    if (await canLaunchUrl(uri) && await launchUrl(uri)) return;
                  } catch (_) {}
                }
                if (!context.mounted) return;
                showAppSnackBar(
                  context: context,
                  message: l10n.callingOwnerNotice(
                    property.ownerName.isEmpty
                        ? l10n.detailOwner
                        : property.ownerName,
                  ),
                  actionLabel: l10n.actionDismiss,
                );
              },
            ),
          ),
          const SizedBox(width: AppSpacing.unit),
          Expanded(
            flex: 10,
            child: _CompactActionButton(
              icon: AppIconType.chat,
              label: l10n.actionWhatsApp,
              onPressed: () async {
                final clean = property.ownerPhone.replaceAll(RegExp(r'\D'), '');
                if (clean.isNotEmpty) {
                  final num = clean.length == 10 ? '91$clean' : clean;
                  final uri = Uri.parse('https://wa.me/$num');
                  try {
                    if (await canLaunchUrl(uri) &&
                        await launchUrl(
                          uri,
                          mode: LaunchMode.externalApplication,
                        )) {
                      return;
                    }
                  } catch (_) {}
                }
                if (!context.mounted) return;
                showAppSnackBar(
                  context: context,
                  message: l10n.openingWhatsAppNotice,
                  actionLabel: l10n.actionDismiss,
                );
              },
            ),
          ),
          const SizedBox(width: AppSpacing.unit),
          Expanded(
            flex: 10,
            child: _CompactActionButton(
              icon: AppIconType.share,
              label: l10n.actionShareReport,
              onPressed: () => context.push(
                AppRoutes.pdfWizard(propertyId: property.id),
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.unit),
          Expanded(
            flex: 10,
            child: _CompactActionButton(
              icon: AppIconType.edit,
              label: l10n.actionEdit,
              onPressed: () =>
                  context.push(AppRoutes.editProperty(property.id)),
            ),
          ),
        ],
      ),
    );
  }
}

class _CompactActionButton extends StatelessWidget {
  const _CompactActionButton({
    required this.icon,
    required this.label,
    required this.onPressed,
    this.primary = false,
  });

  final AppIconType icon;
  final String label;
  final VoidCallback onPressed;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;
    final fg = primary ? colors.onPrimary : colors.primary;

    return Material(
      color: primary ? colors.primary : colors.surface,
      borderRadius: BorderRadius.circular(AppRadii.control),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(AppRadii.control),
        child: Container(
          constraints: const BoxConstraints(minHeight: AppSpacing.touchTarget),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.xs,
            vertical: AppSpacing.unit,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadii.control),
            border: Border.all(
              color: primary ? Colors.transparent : colors.border,
              width: AppSpacing.borderWidth,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppIcon(icon, size: AppSpacing.iconSmall, color: fg),
              const SizedBox(height: AppSpacing.xxs),
              Text(
                label,
                maxLines: 2,
                textAlign: TextAlign.center,
                style: styles.caption.copyWith(
                  color: fg,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
