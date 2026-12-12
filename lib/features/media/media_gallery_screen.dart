import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/l10n.dart';
import '../../core/router/app_routes.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/widgets.dart';
import '../../data/services/media_storage_service.dart';
import '../../domain/entities/media.dart';
import '../../domain/entities/property_enums.dart';
import '../properties/providers/property_providers.dart';
import '../properties/utils/property_formatters.dart';
import 'providers/media_providers.dart';
import 'widgets/media_sheets.dart';

/// Media gallery screen matching `#v-gal` in `MY HOME batch 4_ media.html`.
class MediaGalleryScreen extends ConsumerStatefulWidget {
  const MediaGalleryScreen({
    super.key,
    required this.propertyId,
    this.initialTab = 0,
  });

  final String propertyId;
  final int initialTab;

  @override
  ConsumerState<MediaGalleryScreen> createState() => _MediaGalleryScreenState();
}

class _MediaGalleryScreenState extends ConsumerState<MediaGalleryScreen> {
  late int _tabIndex;
  bool _permissionDenied = false;
  bool _uploading = false;
  bool _uploadCancelled = false;
  int _uploadingCount = 0;
  int _uploadPercent = 0;

  @override
  void initState() {
    super.initState();
    _tabIndex = widget.initialTab.clamp(0, 2);
  }

  Future<void> _openAddMediaSheet(PropertyMediaBundle bundle) async {
    final choice = await showAddMediaSourceSheet(context);
    if (choice == null || !mounted) return;

    final l10n = context.l10n;
    final storage = ref.read(mediaStorageServiceProvider);
    final liveAvailableMb = await storage.getAvailableStorageMb();
    if (!mounted) return;
    final effectiveLowStorage = bundle.isLowStorage ||
        liveAvailableMb < MediaStorageService.lowStorageThresholdMb;

    if (effectiveLowStorage &&
        (choice == MediaSourceOption.recordVideo ||
            choice == MediaSourceOption.chooseVideo)) {
      showAppSnackBar(
        context: context,
        message: l10n.mediaLowSpaceVideoErr,
        actionLabel: l10n.actionDismiss,
      );
      return;
    }

    if (effectiveLowStorage) {
      showAppSnackBar(
        context: context,
        message: l10n.mediaLowStorageAddWarn,
        actionLabel: l10n.actionDismiss,
      );
    }

    String? documentLabel;
    if (choice == MediaSourceOption.attachPdf) {
      documentLabel = await showDocumentLabelSheet(context);
      if (documentLabel == null || !mounted) return;
    }

    final actionName = switch (choice) {
      MediaSourceOption.takePhoto => l10n.mediaSrcTakePhoto,
      MediaSourceOption.chooseGallery => l10n.mediaSrcChooseGallery,
      MediaSourceOption.recordVideo => l10n.mediaSrcRecordVideo,
      MediaSourceOption.chooseVideo => l10n.mediaSrcChooseVideo,
      MediaSourceOption.attachPdf => l10n.mediaSrcAttachPdf,
    };

    try {
      setState(() {
        _uploading = true;
        _uploadCancelled = false;
        _uploadingCount = 1;
        _uploadPercent = 25;
      });

      final imported = <PropertyMediaItem>[];
      var isLargeVideo = false;
      var largeMb = 0;

      switch (choice) {
        case MediaSourceOption.takePhoto:
          final photo = await storage.capturePhoto(
            widget.propertyId,
            sortOrder: bundle.photos.length,
          );
          if (photo != null) imported.add(photo);
          if (mounted) setState(() => _tabIndex = 0);
        case MediaSourceOption.chooseGallery:
          final list = await storage.pickGalleryPhotos(
            widget.propertyId,
            startSortOrder: bundle.photos.length,
          );
          imported.addAll(list);
          if (mounted && list.isNotEmpty) {
            setState(() {
              _uploadingCount = list.length;
              _uploadPercent = 65;
              _tabIndex = 0;
            });
          }
        case MediaSourceOption.recordVideo:
        case MediaSourceOption.chooseVideo:
          final res = await storage.pickVideo(
            widget.propertyId,
            source: choice == MediaSourceOption.recordVideo
                ? ImageSource.camera
                : ImageSource.gallery,
            sortOrder: bundle.videos.length,
          );
          if (res != null) {
            imported.add(res.item);
            isLargeVideo = res.isLargeVideo;
            largeMb = (res.item.sizeBytes / (1024 * 1024)).round();
            if (mounted) setState(() => _tabIndex = 1);
          }
        case MediaSourceOption.attachPdf:
          final doc = await storage.pickPdfDocument(
            widget.propertyId,
            sortOrder: bundle.documents.length,
            documentLabel: documentLabel ?? '',
          );
          if (doc != null) {
            imported.add(doc);
            if (mounted) setState(() => _tabIndex = 2);
          }
      }

      if (!mounted) return;
      if (_uploadCancelled || imported.isEmpty) {
        setState(() {
          _uploading = false;
          _uploadPercent = 0;
        });
        return;
      }

      setState(() => _uploadPercent = 90);
      await ref.read(addPropertyMediaUseCaseProvider)(
        widget.propertyId,
        imported,
      );
      if (!mounted) return;

      setState(() {
        _uploading = false;
        _uploadPercent = 100;
        _permissionDenied = false;
      });

      showAppSnackBar(
        context: context,
        message: isLargeVideo
            ? l10n.mediaLargeVideoWarn(largeMb)
            : l10n.mediaItemsAdded(imported.length),
        actionLabel: l10n.actionDismiss,
      );
    } on PlatformException catch (e) {
      if (!mounted) return;
      setState(() {
        _uploading = false;
        _uploadPercent = 0;
      });
      final code = e.code.toLowerCase();
      if (code.contains('denied') || code.contains('permission')) {
        setState(() => _permissionDenied = true);
        await showMediaPermissionSheet(
          context,
          actionLabel: actionName,
          onOpenSettings: () => storage.openDeviceSettings(),
        );
      } else {
        showAppSnackBar(
          context: context,
          message: l10n.mediaPickerFailed,
          actionLabel: l10n.actionDismiss,
        );
      }
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _uploading = false;
        _uploadPercent = 0;
      });
      showAppSnackBar(
        context: context,
        message: l10n.mediaPickerFailed,
        actionLabel: l10n.actionDismiss,
      );
    }
  }

  Future<void> _handleMissingItem(
    PropertyMediaItem item,
    String propertyCode,
  ) async {
    final l10n = context.l10n;
    final storage = ref.read(mediaStorageServiceProvider);

    await showMissingFileSheet(
      context,
      item: item,
      onLocateFile: () async {
        final replacement = await storage.pickReplacementFile(item);
        if (replacement == null || !mounted) return;
        await ref.read(relinkMissingMediaUseCaseProvider)(
          propertyId: widget.propertyId,
          mediaId: item.id,
          relativePath: replacement.relativePath,
          sizeBytes: replacement.sizeBytes,
          fileName: replacement.fileName,
        );
        if (!mounted) return;
        showAppSnackBar(
          context: context,
          message: l10n.mediaFileRelinked(replacement.fileName),
          actionLabel: l10n.actionDismiss,
        );
      },
      onRemoveRecord: () async {
        final confirmed = await showAppConfirmDialog(
          context: context,
          title: l10n.mediaRemovePhotoTitle(item.fileName),
          message: l10n.mediaRemovePhotoBody(propertyCode),
          cancelLabel: l10n.actionCancel,
          confirmLabel: l10n.mediaRemoveConfirm,
          destructive: true,
        );
        if (!confirmed || !mounted) return;
        await ref.read(deleteMediaItemUseCaseProvider)(
          widget.propertyId,
          item.id,
        );
        if (!mounted) return;
        showAppSnackBar(
          context: context,
          message: l10n.mediaItemRemoved(item.fileName),
          actionLabel: l10n.actionDismiss,
        );
      },
    );
  }

  Future<void> _handleDocumentTap(
    PropertyMediaItem doc,
    String propertyCode,
  ) async {
    final l10n = context.l10n;
    if (doc.isMissing) {
      await _handleMissingItem(doc, propertyCode);
      return;
    }

    final storage = ref.read(mediaStorageServiceProvider);
    if (doc.relativePath.isNotEmpty &&
        await storage.fileExists(doc.relativePath)) {
      await storage.shareRelativeFile(
        relativePath: doc.relativePath,
        title: doc.fileName,
      );
      return;
    }

    if (!mounted) return;
    showAppSnackBar(
      context: context,
      message: l10n.mediaOpensPdfNotice(doc.fileName),
      actionLabel: l10n.actionDismiss,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = context.l10n;
    final bundleAsync = ref.watch(propertyMediaBundleProvider(widget.propertyId));
    final propAsync = ref.watch(propertyDetailProvider(widget.propertyId));
    final property = propAsync.asData?.value;
    final propertyCode = property?.code ?? '';
    final subtitle = property == null
        ? null
        : '${property.code} · ${property.name}';

    final bundleData = bundleAsync.asData?.value;
    final isEmpty = bundleData?.isEmpty ?? false;
    final photoCount = isEmpty ? 0 : (bundleData?.photos.length ?? 0);
    final videoCount = isEmpty ? 0 : (bundleData?.videos.length ?? 0);
    final docCount = isEmpty ? 0 : (bundleData?.documents.length ?? 0);

    return Scaffold(
      backgroundColor: colors.bg,
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              title: l10n.mediaTitle,
              subtitle: subtitle,
              leadingIcon: AppIconType.back,
              leadingTooltip: l10n.actionBack,
              onLeadingPressed: () => context.pop(),
            ),
            AppTabs(
              labels: <String>[
                l10n.mediaTabPhotos(photoCount),
                l10n.mediaTabVideos(videoCount),
                l10n.mediaTabDocuments(docCount),
              ],
              selectedIndex: _tabIndex,
              onChanged: (i) => setState(() => _tabIndex = i),
            ),
            Expanded(
              child: bundleAsync.when(
                loading: () => _buildLoadingGrid(),
                error: (_, _) => Padding(
                  padding: const EdgeInsets.all(AppSpacing.screenMargin),
                  child: Align(
                    alignment: Alignment.topCenter,
                    child: AppCard(
                      child: AppErrorState(
                        message: l10n.mediaLoadError,
                        retryLabel: l10n.actionRetry,
                        onRetry: () => ref.invalidate(
                          propertyMediaBundleProvider(widget.propertyId),
                        ),
                      ),
                    ),
                  ),
                ),
                data: (bundle) => _buildBody(
                  context,
                  bundle,
                  propertyCode: propertyCode,
                ),
              ),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.screenMargin,
                vertical: AppSpacing.cardGap,
              ),
              decoration: BoxDecoration(
                color: colors.bg,
                border: Border(
                  top: BorderSide(
                    color: colors.border,
                    width: AppSpacing.borderWidth,
                  ),
                ),
              ),
              child: AppButton(
                label: l10n.mediaAdd,
                expanded: true,
                onPressed: bundleData == null
                    ? null
                    : () => _openAddMediaSheet(bundleData),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingGrid() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screenMargin,
        AppSpacing.screenMargin,
        AppSpacing.screenMargin,
        AppSpacing.section,
      ),
      child: GridView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: 9,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: AppSpacing.unit,
          mainAxisSpacing: AppSpacing.unit,
        ),
        itemBuilder: (_, _) => const AppSkeletonBox(
          width: double.infinity,
          height: double.infinity,
          borderRadius: AppRadii.chip,
        ),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    PropertyMediaBundle bundle, {
    required String propertyCode,
  }) {
    final l10n = context.l10n;
    final storage = ref.read(mediaStorageServiceProvider);

    if (_permissionDenied) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(AppSpacing.screenMargin),
        children: [
          AppCard(
            child: AppEmptyState(
              icon: AppIconType.lock,
              message: l10n.mediaPermissionMsg,
              actionLabel: l10n.mediaOpenSettings,
              onAction: () => storage.openDeviceSettings(),
            ),
          ),
        ],
      );
    }

    if (bundle.isEmpty && !_uploading) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(AppSpacing.screenMargin),
        children: [
          AppCard(
            child: AppEmptyState(
              icon: AppIconType.camera,
              message: l10n.mediaEmpty,
              actionLabel: l10n.mediaAdd,
              onAction: () => _openAddMediaSheet(bundle),
            ),
          ),
        ],
      );
    }

    final banners = <Widget>[
      if (bundle.isLowStorage)
        MediaBannerCard(
          icon: AppIconType.alertCircle,
          isWarning: true,
          title: l10n.mediaLowStorageTitle,
          subtitle: l10n.mediaLowStorageBody(bundle.availableStorageMb ?? 0),
          progress: 0.99,
          actionLabel: l10n.mediaManageStorage,
          onAction: () => context.push(AppRoutes.settingsStorage),
        ),
      if (bundle.missingCount > 0)
        MediaBannerCard(
          icon: AppIconType.alertCircle,
          isError: true,
          title: l10n.mediaMissingBannerTitle(bundle.missingCount),
          subtitle: l10n.mediaMissingBannerBody,
          actionLabel: l10n.mediaReview,
          onAction: () => _handleMissingItem(
            bundle.missingItems.first,
            propertyCode,
          ),
        ),
      if (_uploading)
        MediaBannerCard(
          title: l10n.mediaUploadingTitle(_uploadingCount),
          subtitle: l10n.mediaUploadingPct(_uploadPercent),
          progress: _uploadPercent / 100.0,
          actionLabel: l10n.actionCancel,
          onAction: () {
            setState(() {
              _uploadCancelled = true;
              _uploading = false;
              _uploadPercent = 0;
            });
            showAppSnackBar(
              context: context,
              message: l10n.mediaUploadCancelled,
              actionLabel: l10n.actionDismiss,
            );
          },
        ),
    ];

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screenMargin,
        AppSpacing.screenMargin,
        AppSpacing.screenMargin,
        AppSpacing.section,
      ),
      children: [
        ...banners,
        if (_tabIndex == 0) _buildPhotosGrid(context, bundle, propertyCode),
        if (_tabIndex == 1) _buildVideosList(context, bundle, propertyCode),
        if (_tabIndex == 2) _buildDocumentsList(context, bundle, propertyCode),
      ],
    );
  }

  Widget _buildPhotosGrid(
    BuildContext context,
    PropertyMediaBundle bundle,
    String propertyCode,
  ) {
    final colors = context.colors;
    final styles = context.textStyles;
    final l10n = context.l10n;
    final photos = bundle.photos;

    if (photos.isEmpty) {
      return AppCard(
        child: AppEmptyState(
          icon: AppIconType.camera,
          message: l10n.mediaEmpty,
          actionLabel: l10n.mediaAdd,
          onAction: () => _openAddMediaSheet(bundle),
        ),
      );
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: photos.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: AppSpacing.unit,
        mainAxisSpacing: AppSpacing.unit,
      ),
      itemBuilder: (context, index) {
        final photo = photos[index];
        if (photo.isMissing) {
          return Material(
            color: colors.errorTint,
            borderRadius: BorderRadius.circular(AppRadii.chip),
            child: InkWell(
              onTap: () => _handleMissingItem(photo, propertyCode),
              borderRadius: BorderRadius.circular(AppRadii.chip),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppRadii.chip),
                  border: Border.all(
                    color: colors.error,
                    width: AppSpacing.borderWidth,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AppIcon(
                      AppIconType.alertCircle,
                      size: AppSpacing.iconEmpty,
                      color: colors.error,
                      strokeWidth: AppSpacing.placeholderStroke,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      l10n.mediaMissingBadge,
                      style: styles.caption.copyWith(color: colors.error),
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        final placeholderIcon = Center(
          child: AppIcon(
            AppIconType.photoPlaceholder,
            size: AppSpacing.iconEmpty,
            color: colors.placeholderLine,
            strokeWidth: AppSpacing.placeholderStroke,
          ),
        );

        final thumbPath = photo.thumbnailRelativePath.isNotEmpty
            ? photo.thumbnailRelativePath
            : photo.relativePath;

        return Semantics(
          button: true,
          label: photo.fileName,
          child: Material(
            color: colors.placeholder,
            borderRadius: BorderRadius.circular(AppRadii.chip),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () => context.push(
                AppRoutes.propertyPhotoViewer(widget.propertyId, index),
              ),
              onLongPress: () => _editItemCaption(photo),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppRadii.chip),
                  border: Border.all(
                    color: colors.border,
                    width: AppSpacing.borderWidth,
                  ),
                ),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    thumbPath.isEmpty
                        ? placeholderIcon
                        : MediaLocalFileImage(
                            relativePath: thumbPath,
                            fallback: placeholderIcon,
                          ),
                    if (index == 0 || photo.isCover)
                      Positioned(
                        left: AppSpacing.xs,
                        bottom: AppSpacing.xs,
                        child: AppStatusChip(
                          label: l10n.mediaCoverChip,
                          tone: AppChipTone.primary,
                          minHeight: 20,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildVideosList(
    BuildContext context,
    PropertyMediaBundle bundle,
    String propertyCode,
  ) {
    final colors = context.colors;
    final styles = context.textStyles;
    final l10n = context.l10n;
    final videos = bundle.videos;

    if (videos.isEmpty) {
      return AppCard(
        child: AppEmptyState(
          icon: AppIconType.video,
          message: l10n.mediaEmpty,
          actionLabel: l10n.mediaAdd,
          onAction: () => _openAddMediaSheet(bundle),
        ),
      );
    }

    return AppCard(
      child: Column(
        children: List.generate(videos.length, (i) {
          final v = videos[i];
          return Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: v.isMissing
                  ? () => _handleMissingItem(v, propertyCode)
                  : () => context.push(
                        AppRoutes.propertyVideoPlayer(widget.propertyId, v.id),
                      ),
              onLongPress: v.isMissing ? null : () => _editItemCaption(v),
              child: Container(
                constraints: const BoxConstraints(
                  minHeight: AppSpacing.listItemMinHeight,
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.cardGap,
                  vertical: AppSpacing.unit,
                ),
                decoration: i < videos.length - 1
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
                    ClipRRect(
                      borderRadius: BorderRadius.circular(AppRadii.chip),
                      child: SizedBox(
                        width: AppSpacing.videoThumbWidth,
                        height: AppSpacing.videoThumbHeight,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            Container(
                              color: v.isMissing
                                  ? colors.errorTint
                                  : colors.placeholder,
                            ),
                            if (!v.isMissing &&
                                v.thumbnailRelativePath.isNotEmpty)
                              MediaLocalFileImage(
                                relativePath: v.thumbnailRelativePath,
                                fallback: const SizedBox.shrink(),
                              ),
                            Center(
                              child: AppIcon(
                                v.isMissing
                                    ? AppIconType.alertCircle
                                    : AppIconType.play,
                                size: AppSpacing.iconGrid,
                                color: v.isMissing
                                    ? colors.error
                                    : (!v.isMissing &&
                                            v.thumbnailRelativePath.isNotEmpty
                                        ? AppMediaColors.fg
                                        : colors.placeholderLine),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.cardGap),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            v.fileName,
                            style: styles.bodyStrong,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: AppSpacing.xxs),
                          Text(
                            v.caption.isNotEmpty
                                ? '${v.caption} · ${v.formattedDuration} · ${v.formattedSize}'
                                : '${v.formattedDuration} · ${v.formattedSize}',
                            style: styles.caption,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    AppIcon(
                      AppIconType.chevronRight,
                      size: AppSpacing.iconSmall,
                      color: colors.textSecondary,
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildDocumentsList(
    BuildContext context,
    PropertyMediaBundle bundle,
    String propertyCode,
  ) {
    final l10n = context.l10n;
    final docs = bundle.documents;

    if (docs.isEmpty) {
      return AppCard(
        child: AppEmptyState(
          icon: AppIconType.document,
          message: l10n.mediaEmpty,
          actionLabel: l10n.mediaAdd,
          onAction: () => _openAddMediaSheet(bundle),
        ),
      );
    }

    return AppCard(
      child: Column(
        children: List.generate(docs.length, (i) {
          final d = docs[i];
          final (String chipLabel, AppChipTone chipTone) = d.isMissing
              ? (l10n.mediaFileMissingChip, AppChipTone.error)
              : switch (d.documentStatus ?? DocumentStatus.available) {
                  DocumentStatus.verified => (
                      l10n.docVerified,
                      AppChipTone.success,
                    ),
                  DocumentStatus.pending => (
                      l10n.docPending,
                      AppChipTone.warning,
                    ),
                  DocumentStatus.available => (
                      l10n.docAvailable,
                      AppChipTone.primary,
                    ),
                  DocumentStatus.missing => (
                      l10n.docMissing,
                      AppChipTone.error,
                    ),
                  DocumentStatus.notAvailable => (
                      l10n.docNotAvailable,
                      AppChipTone.neutral,
                    ),
                };

          return GestureDetector(
            onLongPress: d.isMissing ? null : () => _editItemCaption(d),
            child: AppListItem(
              leadingIcon: AppIconType.document,
              title: d.fileName,
              subtitle: d.caption.isNotEmpty
                  ? '${d.caption} · ${l10n.mediaPdfBadge} · ${d.formattedSize} · ${PropertyFormatters.formatDate(d.createdAtUtc)}'
                  : '${l10n.mediaPdfBadge} · ${d.formattedSize} · ${PropertyFormatters.formatDate(d.createdAtUtc)}',
              showChevron: false,
              showBottomBorder: i < docs.length - 1,
              trailing: AppStatusChip(label: chipLabel, tone: chipTone),
              onTap: () => _handleDocumentTap(d, propertyCode),
            ),
          );
        }),
      ),
    );
  }

  Future<void> _editItemCaption(PropertyMediaItem item) async {
    final next = await showEditCaptionSheet(
      context,
      initialCaption: item.caption,
    );
    if (next == null || !mounted) return;
    await ref.read(updateMediaCaptionUseCaseProvider)(
      propertyId: widget.propertyId,
      mediaId: item.id,
      caption: next,
    );
    if (!mounted) return;
    showAppSnackBar(
      context: context,
      message: context.l10n.mediaCaptionSaved,
      actionLabel: context.l10n.actionDismiss,
    );
  }
}
