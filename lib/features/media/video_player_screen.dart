import 'dart:async';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:video_player/video_player.dart';

import '../../core/l10n/l10n.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/widgets.dart';
import '../../domain/entities/media.dart';
import '../properties/providers/property_providers.dart';
import '../properties/utils/property_formatters.dart';
import 'providers/media_providers.dart';

/// Offline video player screen matching `#v-vid` in `MY HOME batch 4_ media.html`.
class VideoPlayerScreen extends ConsumerStatefulWidget {
  const VideoPlayerScreen({
    super.key,
    required this.propertyId,
    required this.mediaId,
  });

  final String propertyId;
  final String mediaId;

  @override
  ConsumerState<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends ConsumerState<VideoPlayerScreen> {
  static const List<double> _speeds = <double>[1.0, 1.5, 2.0];

  VideoPlayerController? _controller;
  bool _controllerReady = false;
  bool _controllerInitAttempted = false;
  Timer? _simTimer;
  double _simPositionSec = 0;
  bool _simPlaying = false;
  int _speedIndex = 0;

  @override
  void dispose() {
    _simTimer?.cancel();
    _controller?.removeListener(_onVideoTick);
    _controller?.dispose();
    super.dispose();
  }

  void _onVideoTick() {
    if (!mounted) return;
    setState(() {});
  }

  Future<void> _initRealControllerIfPresent(PropertyMediaItem video) async {
    if (_controllerInitAttempted) return;
    _controllerInitAttempted = true;
    if (video.relativePath.trim().isEmpty || video.isMissing) return;

    final storage = ref.read(mediaStorageServiceProvider);
    final File file = await storage.resolveRelativeFile(video.relativePath);
    if (!await file.exists() || !mounted) return;

    try {
      final ctrl = VideoPlayerController.file(file);
      await ctrl.initialize();
      ctrl.addListener(_onVideoTick);
      if (!mounted) {
        await ctrl.dispose();
        return;
      }
      setState(() {
        _controller = ctrl;
        _controllerReady = true;
      });
    } catch (_) {
      // Fall back cleanly to simulated transport state if codec unsupported in emulator.
    }
  }

  double _totalSeconds(PropertyMediaItem video) {
    if (_controllerReady && _controller != null) {
      final secs = _controller!.value.duration.inMilliseconds / 1000.0;
      if (secs > 0) return secs;
    }
    return (video.durationSeconds ?? 30).toDouble().clamp(1.0, 86400.0);
  }

  double get _currentSeconds {
    if (_controllerReady && _controller != null) {
      return _controller!.value.position.inMilliseconds / 1000.0;
    }
    return _simPositionSec;
  }

  bool get _isPlaying {
    if (_controllerReady && _controller != null) {
      return _controller!.value.isPlaying;
    }
    return _simPlaying;
  }

  double get _speed => _speeds[_speedIndex];

  void _togglePlay(PropertyMediaItem video) {
    final total = _totalSeconds(video);
    if (_controllerReady && _controller != null) {
      if (_controller!.value.isPlaying) {
        _controller!.pause();
      } else {
        if (_currentSeconds >= total) {
          _controller!.seekTo(Duration.zero);
        }
        _controller!.play();
      }
      setState(() {});
      return;
    }

    if (_simPlaying) {
      _simTimer?.cancel();
      setState(() => _simPlaying = false);
      return;
    }

    if (_simPositionSec >= total) {
      _simPositionSec = 0;
    }
    _simTimer?.cancel();
    setState(() => _simPlaying = true);
    _simTimer = Timer.periodic(const Duration(milliseconds: 250), (t) {
      if (!mounted) {
        t.cancel();
        return;
      }
      setState(() {
        _simPositionSec += 0.25 * _speed;
        if (_simPositionSec >= total) {
          _simPositionSec = total;
          _simPlaying = false;
          t.cancel();
        }
      });
    });
  }

  void _seekTo(double seconds, PropertyMediaItem video) {
    final clamped = seconds.clamp(0.0, _totalSeconds(video));
    if (_controllerReady && _controller != null) {
      _controller!.seekTo(Duration(milliseconds: (clamped * 1000).round()));
    } else {
      setState(() => _simPositionSec = clamped);
    }
  }

  void _cycleSpeed() {
    setState(() => _speedIndex = (_speedIndex + 1) % _speeds.length);
    if (_controllerReady && _controller != null) {
      _controller!.setPlaybackSpeed(_speed);
    }
  }

  Future<void> _shareVideo(PropertyMediaItem video) async {
    final l10n = context.l10n;
    final storage = ref.read(mediaStorageServiceProvider);
    if (video.relativePath.isNotEmpty &&
        await storage.fileExists(video.relativePath)) {
      await storage.shareRelativeFile(
        relativePath: video.relativePath,
        title: video.fileName,
      );
      return;
    }
    if (!mounted) return;
    showAppSnackBar(
      context: context,
      message: l10n.mediaShareNotice(video.fileName),
      actionLabel: l10n.actionDismiss,
    );
  }

  Future<void> _deleteVideo(
    PropertyMediaItem video,
    String propertyCode,
  ) async {
    final l10n = context.l10n;
    final confirmed = await showAppConfirmDialog(
      context: context,
      title: l10n.mediaDeleteVideoTitle(video.fileName),
      message: l10n.mediaDeleteVideoBody(propertyCode),
      cancelLabel: l10n.actionCancel,
      confirmLabel: l10n.mediaDeleteVideoConfirm,
      destructive: true,
    );
    if (!confirmed || !mounted) return;

    _simTimer?.cancel();
    await ref.read(deleteMediaItemUseCaseProvider)(widget.propertyId, video.id);
    if (!mounted) return;
    context.pop();
    showAppSnackBar(
      context: context,
      message: l10n.mediaItemDeleted(video.fileName),
      actionLabel: l10n.actionDismiss,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;
    final l10n = context.l10n;
    final bundleAsync = ref.watch(propertyMediaBundleProvider(widget.propertyId));
    final propAsync = ref.watch(propertyDetailProvider(widget.propertyId));
    final propertyCode = propAsync.asData?.value?.code ?? '';

    return Scaffold(
      backgroundColor: colors.bg,
      body: SafeArea(
        child: bundleAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (_, _) => AppErrorState(
            message: l10n.mediaLoadError,
            retryLabel: l10n.actionRetry,
            onRetry: () =>
                ref.invalidate(propertyMediaBundleProvider(widget.propertyId)),
          ),
          data: (bundle) {
            PropertyMediaItem? video;
            for (final v in bundle.videos) {
              if (v.id == widget.mediaId) {
                video = v;
                break;
              }
            }
            if (video == null) {
              return Column(
                children: [
                  AppTopBar(
                    title: l10n.mediaTitle,
                    leadingIcon: AppIconType.back,
                    leadingTooltip: l10n.actionBack,
                    onLeadingPressed: () => context.pop(),
                  ),
                  AppEmptyState(
                    icon: AppIconType.video,
                    message: l10n.mediaEmpty,
                  ),
                ],
              );
            }

            final item = video;
            _initRealControllerIfPresent(item);
            final totalSec = _totalSeconds(item);
            final currentSec = _currentSeconds.clamp(0.0, totalSec);
            final speedText =
                _speed % 1 == 0 ? '${_speed.toInt()}x' : '${_speed}x';

            return Column(
              children: [
                AppTopBar(
                  title: item.fileName,
                  titleStyle: styles.bodyStrong,
                  leadingIcon: AppIconType.back,
                  leadingTooltip: l10n.actionBack,
                  onLeadingPressed: () => context.pop(),
                ),
                Expanded(
                  child: ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.only(bottom: AppSpacing.section),
                    children: [
                      AspectRatio(
                        aspectRatio: AppSpacing.mediaAspectRatio,
                        child: Container(
                          color: AppMediaColors.bg,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              if (_controllerReady && _controller != null)
                                Center(
                                  child: AspectRatio(
                                    aspectRatio:
                                        _controller!.value.aspectRatio > 0
                                            ? _controller!.value.aspectRatio
                                            : AppSpacing.mediaAspectRatio,
                                    child: VideoPlayer(_controller!),
                                  ),
                                )
                              else
                                AppIcon(
                                  AppIconType.video,
                                  size: AppSpacing.iconMediaLarge,
                                  color: AppMediaColors.icon,
                                  strokeWidth: 1.25,
                                ),
                              AnimatedOpacity(
                                opacity: _isPlaying ? 0.0 : 1.0,
                                duration: AppDurations.motion,
                                child: IgnorePointer(
                                  ignoring: _isPlaying,
                                  child: Semantics(
                                    button: true,
                                    label: l10n.mediaPlay,
                                    child: Material(
                                      color: AppMediaColors.overlayBg,
                                      borderRadius: BorderRadius.circular(
                                        AppRadii.card,
                                      ),
                                      child: InkWell(
                                        onTap: () => _togglePlay(item),
                                        borderRadius: BorderRadius.circular(
                                          AppRadii.card,
                                        ),
                                        child: Container(
                                          width: AppSpacing.playOverlaySize,
                                          height: AppSpacing.playOverlaySize,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              AppRadii.card,
                                            ),
                                            border: Border.all(
                                              color: AppMediaColors.line,
                                              width: AppSpacing.borderWidth,
                                            ),
                                          ),
                                          child: Center(
                                            child: AppIcon(
                                              _isPlaying
                                                  ? AppIconType.pause
                                                  : AppIconType.play,
                                              size: 28,
                                              color: AppMediaColors.fg,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.screenMargin,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SliderTheme(
                              data: SliderTheme.of(context).copyWith(
                                activeTrackColor: colors.primary,
                                inactiveTrackColor: colors.neutralTint,
                                thumbColor: colors.primary,
                              ),
                              child: Slider(
                                value: currentSec,
                                min: 0,
                                max: totalSec,
                                semanticFormatterCallback: (v) =>
                                    PropertyMediaItem.formatSeconds(v.floor()),
                                onChanged: (v) => _seekTo(v, item),
                              ),
                            ),
                            Transform.translate(
                              offset: const Offset(0, -8),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    PropertyMediaItem.formatSeconds(
                                      currentSec.floor(),
                                    ),
                                    style: styles.caption,
                                  ),
                                  Text(
                                    PropertyMediaItem.formatSeconds(
                                      totalSec.round(),
                                    ),
                                    style: styles.caption,
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                top: AppSpacing.unit,
                                bottom: AppSpacing.screenMargin,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  AppIconButton(
                                    icon: AppIconType.rewind,
                                    tooltip: l10n.mediaRewind10,
                                    onPressed: () =>
                                        _seekTo(currentSec - 10, item),
                                  ),
                                  const SizedBox(width: AppSpacing.unit),
                                  AppIconButton(
                                    icon: _isPlaying
                                        ? AppIconType.pause
                                        : AppIconType.play,
                                    tooltip: _isPlaying
                                        ? l10n.mediaPause
                                        : l10n.mediaPlay,
                                    onPressed: () => _togglePlay(item),
                                  ),
                                  const SizedBox(width: AppSpacing.unit),
                                  AppIconButton(
                                    icon: AppIconType.forward,
                                    tooltip: l10n.mediaForward10,
                                    onPressed: () =>
                                        _seekTo(currentSec + 10, item),
                                  ),
                                  const SizedBox(width: AppSpacing.unit),
                                  AppFilterChip(
                                    label: speedText,
                                    selected: _speedIndex != 0,
                                    onTap: _cycleSpeed,
                                  ),
                                ],
                              ),
                            ),
                            Text(item.baseTitle, style: styles.heading),
                            const SizedBox(height: AppSpacing.xxs),
                            Text(
                              '${propertyCode.isEmpty ? '' : '$propertyCode · '}${PropertyMediaItem.formatSeconds(totalSec.round())} · ${item.formattedSize} · ${PropertyFormatters.formatDate(item.createdAtUtc)}',
                              style: styles.caption,
                            ),
                            const SizedBox(height: AppSpacing.screenMargin),
                            Wrap(
                              spacing: AppSpacing.unit,
                              runSpacing: AppSpacing.unit,
                              children: [
                                AppButton(
                                  label: l10n.actionShare,
                                  leadingIcon: AppIconType.share,
                                  variant: AppButtonVariant.secondary,
                                  onPressed: () => _shareVideo(item),
                                ),
                                AppButton(
                                  label: l10n.actionDelete,
                                  leadingIcon: AppIconType.trash,
                                  variant: AppButtonVariant.secondary,
                                  foregroundOverride: colors.error,
                                  onPressed: () =>
                                      _deleteVideo(item, propertyCode),
                                ),
                              ],
                            ),
                          ],
                        ),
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
