import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../../domain/entities/media.dart';
import '../providers/media_providers.dart';

/// Source choices in the Batch 4 "Add media" bottom sheet.
enum MediaSourceOption {
  takePhoto,
  chooseGallery,
  recordVideo,
  chooseVideo,
  attachPdf,
}

/// Shows the Batch 4 "Add media" bottom sheet returning the chosen source.
Future<MediaSourceOption?> showAddMediaSourceSheet(BuildContext context) {
  final l10n = context.l10n;
  final items = <(MediaSourceOption, AppIconType, String)>[
    (MediaSourceOption.takePhoto, AppIconType.camera, l10n.mediaSrcTakePhoto),
    (
      MediaSourceOption.chooseGallery,
      AppIconType.photoPlaceholder,
      l10n.mediaSrcChooseGallery,
    ),
    (MediaSourceOption.recordVideo, AppIconType.video, l10n.mediaSrcRecordVideo),
    (MediaSourceOption.chooseVideo, AppIconType.video, l10n.mediaSrcChooseVideo),
    (MediaSourceOption.attachPdf, AppIconType.document, l10n.mediaSrcAttachPdf),
  ];

  return showAppBottomSheet<MediaSourceOption>(
    context: context,
    title: l10n.mediaAdd,
    builder: (ctx) => Column(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(items.length, (i) {
        final item = items[i];
        return AppListItem(
          leadingIcon: item.$2,
          title: item.$3,
          showBottomBorder: i < items.length - 1,
          onTap: () => Navigator.of(ctx).pop(item.$1),
        );
      }),
    ),
  );
}

/// Shows the permission explanation bottom sheet with "Open settings".
Future<void> showMediaPermissionSheet(
  BuildContext context, {
  required String actionLabel,
  required VoidCallback onOpenSettings,
}) {
  final l10n = context.l10n;
  final styles = context.textStyles;
  final colors = context.colors;

  return showAppBottomSheet<void>(
    context: context,
    title: l10n.mediaPermSheetTitle,
    builder: (ctx) => Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.mediaPermSheetBody(actionLabel.toLowerCase()),
          style: styles.body.copyWith(color: colors.textSecondary),
        ),
        const SizedBox(height: AppSpacing.screenMargin),
        Wrap(
          spacing: AppSpacing.unit,
          runSpacing: AppSpacing.unit,
          children: [
            AppButton(
              label: l10n.mediaOpenSettings,
              onPressed: () {
                Navigator.of(ctx).pop();
                onOpenSettings();
              },
            ),
            AppButton(
              label: l10n.mediaNotNow,
              variant: AppButtonVariant.secondary,
              onPressed: () => Navigator.of(ctx).pop(),
            ),
          ],
        ),
      ],
    ),
  );
}

/// Shows the Batch 4 "File not found" bottom sheet with Locate / Remove actions.
Future<void> showMissingFileSheet(
  BuildContext context, {
  required PropertyMediaItem item,
  required VoidCallback onLocateFile,
  required VoidCallback onRemoveRecord,
}) {
  final l10n = context.l10n;
  final styles = context.textStyles;
  final colors = context.colors;

  return showAppBottomSheet<void>(
    context: context,
    title: l10n.mediaFileNotFoundTitle,
    builder: (ctx) => Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.mediaFileNotFoundBody(item.fileName),
          style: styles.body.copyWith(color: colors.textSecondary),
        ),
        const SizedBox(height: AppSpacing.screenMargin),
        Wrap(
          spacing: AppSpacing.unit,
          runSpacing: AppSpacing.unit,
          children: [
            AppButton(
              label: l10n.mediaLocateFile,
              variant: AppButtonVariant.secondary,
              onPressed: () {
                Navigator.of(ctx).pop();
                onLocateFile();
              },
            ),
            AppButton(
              label: l10n.mediaRemoveFromRecord,
              variant: AppButtonVariant.destructive,
              onPressed: () {
                Navigator.of(ctx).pop();
                onRemoveRecord();
              },
            ),
          ],
        ),
      ],
    ),
  );
}

/// Alert or progress banner card displayed above gallery content.
class MediaBannerCard extends StatelessWidget {
  const MediaBannerCard({
    super.key,
    required this.title,
    required this.subtitle,
    this.icon,
    this.isError = false,
    this.isWarning = false,
    this.progress,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String subtitle;
  final AppIconType? icon;
  final bool isError;
  final bool isWarning;
  final double? progress;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;

    final Color bgColor;
    final Color borderColor;
    final Color accentColor;
    if (isError) {
      bgColor = colors.errorTint;
      borderColor = colors.error;
      accentColor = colors.error;
    } else if (isWarning) {
      bgColor = colors.warningTint;
      borderColor = colors.warning;
      accentColor = colors.warning;
    } else {
      bgColor = colors.surface;
      borderColor = colors.border;
      accentColor = colors.primary;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.screenMargin),
      padding: const EdgeInsets.all(AppSpacing.cardGap),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(AppRadii.card),
        border: Border.all(color: borderColor, width: AppSpacing.borderWidth),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (icon != null) ...[
            AppIcon(icon!, size: AppSpacing.iconGrid, color: accentColor),
            const SizedBox(width: AppSpacing.cardGap),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: styles.bodyStrong),
                const SizedBox(height: AppSpacing.xxs),
                Text(
                  subtitle,
                  style: styles.body.copyWith(color: colors.textSecondary),
                ),
                if (progress != null) ...[
                  const SizedBox(height: AppSpacing.unit),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(AppRadii.chip),
                    child: LinearProgressIndicator(
                      value: progress!.clamp(0.0, 1.0),
                      minHeight: AppSpacing.progressBarHeight,
                      backgroundColor: colors.neutralTint,
                      valueColor: AlwaysStoppedAnimation<Color>(accentColor),
                    ),
                  ),
                ],
                if (actionLabel != null && icon != null)
                  Padding(
                    padding: const EdgeInsets.only(top: AppSpacing.xs),
                    child: AppButton(
                      label: actionLabel!,
                      variant: AppButtonVariant.text,
                      minHeight: AppSpacing.filterChipMinHeight,
                      onPressed: onAction,
                    ),
                  ),
              ],
            ),
          ),
          if (actionLabel != null && icon == null) ...[
            const SizedBox(width: AppSpacing.unit),
            AppButton(
              label: actionLabel!,
              variant: AppButtonVariant.text,
              minHeight: AppSpacing.filterChipMinHeight,
              onPressed: onAction,
            ),
          ],
        ],
      ),
    );
  }
}

/// Renders a local image file from [relativePath] when available, or [fallback].
class MediaLocalFileImage extends ConsumerStatefulWidget {
  const MediaLocalFileImage({
    super.key,
    required this.relativePath,
    required this.fallback,
    this.fit = BoxFit.cover,
  });

  final String relativePath;
  final Widget fallback;
  final BoxFit fit;

  @override
  ConsumerState<MediaLocalFileImage> createState() =>
      _MediaLocalFileImageState();
}

class _MediaLocalFileImageState extends ConsumerState<MediaLocalFileImage> {
  Future<File?>? _resolvedFuture;
  String? _cachedPath;

  void _ensureFuture() {
    final trimmed = widget.relativePath.trim();
    if (trimmed.isEmpty) {
      _cachedPath = '';
      _resolvedFuture = null;
      return;
    }
    if (_cachedPath == trimmed && _resolvedFuture != null) return;
    _cachedPath = trimmed;
    final storage = ref.read(mediaStorageServiceProvider);
    _resolvedFuture = storage.resolveRelativeFile(trimmed).then((f) {
      return f.existsSync() ? f : null;
    });
  }

  @override
  Widget build(BuildContext context) {
    _ensureFuture();
    final future = _resolvedFuture;
    if (future == null) return widget.fallback;

    return FutureBuilder<File?>(
      future: future,
      builder: (context, snapshot) {
        final file = snapshot.data;
        if (file == null) return widget.fallback;
        return Image.file(
          file,
          fit: widget.fit,
          errorBuilder: (_, _, _) => widget.fallback,
        );
      },
    );
  }
}

/// Lets the user pick a standard real-estate PDF document type label.
Future<String?> showDocumentLabelSheet(BuildContext context) {
  final l10n = context.l10n;
  final labels = <String>[
    l10n.docPatta,
    l10n.docChitta,
    l10n.docAdangal,
    l10n.docEc,
    l10n.docFmb,
    l10n.docParent,
    l10n.docSaleDeed,
    l10n.docApprovals,
    l10n.docOther,
  ];
  return showModalBottomSheet<String>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (ctx) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.screenMargin,
          AppSpacing.xs,
          AppSpacing.screenMargin,
          AppSpacing.screenMargin,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.mediaChooseDocType, style: ctx.textStyles.title),
              const SizedBox(height: AppSpacing.cardGap),
              ...List.generate(labels.length, (i) {
                final label = labels[i];
                return AppListItem(
                  leadingIcon: AppIconType.document,
                  title: label,
                  showChevron: false,
                  showBottomBorder: i < labels.length - 1,
                  onTap: () => Navigator.of(ctx).pop(label),
                );
              }),
            ],
          ),
        ),
      ),
    ),
  );
}

/// Opens a bottom sheet to edit a media caption or document label.
Future<String?> showEditCaptionSheet(
  BuildContext context, {
  required String initialCaption,
}) {
  return showModalBottomSheet<String>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (ctx) => _EditCaptionSheetBody(initialCaption: initialCaption),
  );
}

class _EditCaptionSheetBody extends StatefulWidget {
  const _EditCaptionSheetBody({required this.initialCaption});

  final String initialCaption;

  @override
  State<_EditCaptionSheetBody> createState() => _EditCaptionSheetBodyState();
}

class _EditCaptionSheetBodyState extends State<_EditCaptionSheetBody> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialCaption);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.screenMargin,
          AppSpacing.xs,
          AppSpacing.screenMargin,
          AppSpacing.screenMargin + bottomInset,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.mediaEditCaption, style: context.textStyles.title),
            const SizedBox(height: AppSpacing.cardGap),
            TextField(
              controller: _controller,
              autofocus: true,
              maxLength: 80,
              decoration: InputDecoration(
                hintText: l10n.mediaCaptionHint,
              ),
            ),
            const SizedBox(height: AppSpacing.cardGap),
            Row(
              children: [
                Expanded(
                  child: AppButton(
                    label: l10n.actionCancel,
                    variant: AppButtonVariant.secondary,
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ),
                const SizedBox(width: AppSpacing.unit),
                Expanded(
                  child: AppButton(
                    label: l10n.actionSave,
                    onPressed: () =>
                        Navigator.of(context).pop(_controller.text.trim()),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
