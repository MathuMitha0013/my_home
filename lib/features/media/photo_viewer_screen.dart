import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/l10n.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/widgets.dart';
import '../../domain/entities/media.dart';
import '../properties/providers/property_providers.dart';
import '../properties/utils/property_formatters.dart';
import 'providers/media_providers.dart';
import 'widgets/media_sheets.dart';

/// Full-screen dark photo viewer matching `#vw` in `MY HOME batch 4_ media.html`.
class PhotoViewerScreen extends ConsumerStatefulWidget {
  const PhotoViewerScreen({
    super.key,
    required this.propertyId,
    this.initialIndex = 0,
  });

  final String propertyId;
  final int initialIndex;

  @override
  ConsumerState<PhotoViewerScreen> createState() => _PhotoViewerScreenState();
}

class _PhotoViewerScreenState extends ConsumerState<PhotoViewerScreen> {
  late final PageController _pageController;
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex < 0 ? 0 : widget.initialIndex;
    _pageController = PageController(initialPage: _currentIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _jumpTo(int index, int count) {
    final target = index.clamp(0, count - 1);
    _pageController.animateToPage(
      target,
      duration: AppDurations.motion,
      curve: Curves.easeOut,
    );
    setState(() => _currentIndex = target);
  }

  Future<void> _setAsCover(PropertyMediaItem photo) async {
    final l10n = context.l10n;
    if (_currentIndex == 0 && photo.isCover) {
      showAppSnackBar(
        context: context,
        message: l10n.mediaAlreadyCover,
        actionLabel: l10n.actionDismiss,
      );
      return;
    }

    await ref.read(setCoverPhotoUseCaseProvider)(widget.propertyId, photo.id);
    if (!mounted) return;
    _pageController.jumpToPage(0);
    setState(() => _currentIndex = 0);
    showAppSnackBar(
      context: context,
      message: l10n.mediaCoverUpdated,
      actionLabel: l10n.actionDismiss,
    );
  }

  Future<void> _sharePhoto(PropertyMediaItem photo) async {
    final l10n = context.l10n;
    final storage = ref.read(mediaStorageServiceProvider);
    if (photo.relativePath.isNotEmpty &&
        await storage.fileExists(photo.relativePath)) {
      await storage.shareRelativeFile(
        relativePath: photo.relativePath,
        title: photo.fileName,
      );
      return;
    }
    if (!mounted) return;
    showAppSnackBar(
      context: context,
      message: l10n.mediaShareNotice(photo.fileName),
      actionLabel: l10n.actionDismiss,
    );
  }

  Future<void> _deletePhoto(
    PropertyMediaItem photo,
    String propertyCode,
    int totalCount,
  ) async {
    final l10n = context.l10n;
    final confirmed = await showAppConfirmDialog(
      context: context,
      title: l10n.mediaDeletePhotoTitle(photo.fileName),
      message: l10n.mediaDeletePhotoBody(propertyCode),
      cancelLabel: l10n.actionCancel,
      confirmLabel: l10n.mediaDeletePhotoConfirm,
      destructive: true,
    );
    if (!confirmed || !mounted) return;

    await ref.read(deleteMediaItemUseCaseProvider)(widget.propertyId, photo.id);
    if (!mounted) return;

    if (totalCount <= 1) {
      context.pop();
    } else if (_currentIndex >= totalCount - 1) {
      final next = (totalCount - 2).clamp(0, totalCount - 2);
      setState(() => _currentIndex = next);
      _pageController.jumpToPage(next);
    }

    showAppSnackBar(
      context: context,
      message: l10n.mediaItemDeleted(photo.fileName),
      actionLabel: l10n.actionDismiss,
    );
  }

  Future<void> _editCaption(PropertyMediaItem photo) async {
    final next = await showEditCaptionSheet(
      context,
      initialCaption: photo.caption,
    );
    if (next == null || !mounted) return;
    await ref.read(updateMediaCaptionUseCaseProvider)(
      propertyId: widget.propertyId,
      mediaId: photo.id,
      caption: next,
    );
    if (!mounted) return;
    showAppSnackBar(
      context: context,
      message: context.l10n.mediaCaptionSaved,
      actionLabel: context.l10n.actionDismiss,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final styles = context.textStyles;
    final bundleAsync = ref.watch(propertyMediaBundleProvider(widget.propertyId));
    final propAsync = ref.watch(propertyDetailProvider(widget.propertyId));
    final propertyCode = propAsync.asData?.value?.code ?? '';

    return Scaffold(
      backgroundColor: AppMediaColors.bg,
      body: SafeArea(
        child: bundleAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (_, _) => Center(
            child: AppButton(
              label: l10n.actionClose,
              variant: AppButtonVariant.secondary,
              onPressed: () => context.pop(),
            ),
          ),
          data: (bundle) {
            final photos = bundle.photos;
            if (photos.isEmpty) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      l10n.mediaEmpty,
                      style: styles.body.copyWith(color: AppMediaColors.fg),
                    ),
                    const SizedBox(height: AppSpacing.screenMargin),
                    AppButton(
                      label: l10n.actionClose,
                      variant: AppButtonVariant.secondary,
                      onPressed: () => context.pop(),
                    ),
                  ],
                ),
              );
            }

            final safeIndex = _currentIndex.clamp(0, photos.length - 1);
            final current = photos[safeIndex];

            return Column(
              children: [
                SizedBox(
                  height: AppSpacing.topBarHeight,
                  child: Row(
                    children: [
                      const SizedBox(width: AppSpacing.xs),
                      AppIconButton(
                        icon: AppIconType.close,
                        tooltip: l10n.actionClose,
                        iconColor: AppMediaColors.fg,
                        onPressed: () => context.pop(),
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Text(
                        l10n.mediaViewerCounter(safeIndex + 1, photos.length),
                        style: styles.body.copyWith(color: AppMediaColors.fg),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Stack(
                    children: [
                      PageView.builder(
                        controller: _pageController,
                        itemCount: photos.length,
                        onPageChanged: (i) =>
                            setState(() => _currentIndex = i),
                        itemBuilder: (context, index) {
                          final item = photos[index];
                          final placeholderSlide = Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              AppIcon(
                                AppIconType.photoPlaceholder,
                                size: AppSpacing.iconViewerSlide,
                                color: AppMediaColors.icon,
                                strokeWidth: 1.0,
                              ),
                              const SizedBox(height: AppSpacing.cardGap),
                              Text(
                                '${item.fileName} · ${PropertyFormatters.formatDate(item.createdAtUtc)}',
                                style: styles.body.copyWith(
                                  color: AppMediaColors.fg,
                                ),
                              ),
                            ],
                          );

                          if (item.relativePath.isEmpty || item.isMissing) {
                            return Center(child: placeholderSlide);
                          }

                          return InteractiveViewer(
                            minScale: 1.0,
                            maxScale: 4.0,
                            child: Center(
                              child: MediaLocalFileImage(
                                relativePath: item.relativePath,
                                fit: BoxFit.contain,
                                fallback: placeholderSlide,
                              ),
                            ),
                          );
                        },
                      ),
                      if (photos.length > 1) ...[
                        Positioned(
                          left: AppSpacing.unit,
                          top: 0,
                          bottom: 0,
                          child: Center(
                            child: _ViewerArrowButton(
                              icon: AppIconType.chevronLeft,
                              tooltip: l10n.mediaPrevious,
                              onPressed: safeIndex > 0
                                  ? () => _jumpTo(safeIndex - 1, photos.length)
                                  : null,
                            ),
                          ),
                        ),
                        Positioned(
                          right: AppSpacing.unit,
                          top: 0,
                          bottom: 0,
                          child: Center(
                            child: _ViewerArrowButton(
                              icon: AppIconType.chevronRight,
                              tooltip: l10n.mediaNext,
                              onPressed: safeIndex < photos.length - 1
                                  ? () => _jumpTo(safeIndex + 1, photos.length)
                                  : null,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.screenMargin,
                    AppSpacing.cardGap,
                    AppSpacing.screenMargin,
                    AppSpacing.screenMargin,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (current.caption.isNotEmpty) ...[
                        Text(
                          current.caption,
                          style: styles.body.copyWith(color: AppMediaColors.fg),
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: AppSpacing.unit),
                      ],
                      Row(
                        children: [
                          Expanded(
                            child: _ViewerActionButton(
                              label: l10n.mediaSetAsCover,
                              textColor: AppMediaColors.fg,
                              onPressed: () => _setAsCover(current),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.unit),
                          Expanded(
                            child: _ViewerActionButton(
                              label: l10n.mediaEditCaption,
                              textColor: AppMediaColors.fg,
                              onPressed: () => _editCaption(current),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.unit),
                          Expanded(
                            child: _ViewerActionButton(
                              label: l10n.actionShare,
                              textColor: AppMediaColors.fg,
                              onPressed: () => _sharePhoto(current),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.unit),
                          Expanded(
                            child: _ViewerActionButton(
                              label: l10n.actionDelete,
                              textColor: AppMediaColors.errorText,
                              onPressed: () => _deletePhoto(
                                current,
                                propertyCode,
                                photos.length,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _ViewerArrowButton extends StatelessWidget {
  const _ViewerArrowButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  final AppIconType icon;
  final String tooltip;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Semantics(
        button: true,
        label: tooltip,
        child: Material(
          color: AppMediaColors.overlayBg,
          borderRadius: BorderRadius.circular(AppRadii.control),
          child: InkWell(
            onTap: onPressed,
            borderRadius: BorderRadius.circular(AppRadii.control),
            child: SizedBox(
              width: AppSpacing.touchTarget,
              height: AppSpacing.touchTarget,
              child: Center(
                child: AppIcon(
                  icon,
                  size: AppSpacing.iconGrid,
                  color: onPressed == null
                      ? AppMediaColors.line
                      : AppMediaColors.fg,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ViewerActionButton extends StatelessWidget {
  const _ViewerActionButton({
    required this.label,
    required this.textColor,
    required this.onPressed,
  });

  final String label;
  final Color textColor;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final styles = context.textStyles;
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(AppRadii.control),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(AppRadii.control),
        child: Container(
          constraints: const BoxConstraints(minHeight: AppSpacing.touchTarget),
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadii.control),
            border: Border.all(
              color: AppMediaColors.line,
              width: AppSpacing.borderWidth,
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: styles.button.copyWith(color: textColor),
          ),
        ),
      ),
    );
  }
}
