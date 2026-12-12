import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/l10n.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/widgets.dart';
import 'providers/settings_providers.dart';

/// Storage usage breakdown and cache clearing screen matching `#storage` in Batch 9 HTML.
class StorageUsageScreen extends ConsumerStatefulWidget {
  const StorageUsageScreen({super.key});

  @override
  ConsumerState<StorageUsageScreen> createState() => _StorageUsageScreenState();
}

class _StorageUsageScreenState extends ConsumerState<StorageUsageScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        unawaited(ref.read(settingsProvider.notifier).refreshStorageUsage());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final styles = context.textStyles;
    final storage = ref.watch(settingsProvider).storage;
    final total = storage.totalUsedMb > 0 ? storage.totalUsedMb : 1;

    final segments = <({String label, int mb, Color color})>[
      (label: l10n.storagePhotos, mb: storage.photosMb, color: colors.primary),
      (
        label: l10n.storageVideos,
        mb: storage.videosMb,
        color: colors.textSecondary,
      ),
      (
        label: l10n.storageDocuments,
        mb: storage.documentsMb,
        color: colors.disabled,
      ),
      (
        label: l10n.storageDatabase,
        mb: storage.databaseMb,
        color: colors.border,
      ),
    ];

    return Scaffold(
      backgroundColor: colors.bg,
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              title: l10n.moreStorageUsage,
              leadingIcon: AppIconType.back,
              leadingTooltip: l10n.actionBack,
              onLeadingPressed: () => context.pop(),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  0,
                  AppSpacing.screenMargin,
                  AppSpacing.section,
                ),
                children: [
                  AppCard(
                    padding: const EdgeInsets.all(AppSpacing.screenMargin),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l10n.storageUsingLabel, style: styles.caption),
                        const SizedBox(height: AppSpacing.xxs),
                        Text(
                          '${storage.totalUsedMb} MB',
                          style: styles.title,
                        ),
                        const SizedBox(height: AppSpacing.unit),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(AppRadii.skeleton),
                          child: SizedBox(
                            height: AppSpacing.storageBarHeight,
                            child: Row(
                              children: segments.map((s) {
                                final flex = ((s.mb / total) * 1000).round();
                                return Expanded(
                                  flex: flex > 0 ? flex : 1,
                                  child: Container(color: s.color),
                                );
                              }).toList(),
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.cardGap),
                        for (final seg in segments)
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              vertical: AppSpacing.unit,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      width: AppSpacing.legendDotSize,
                                      height: AppSpacing.legendDotSize,
                                      decoration: BoxDecoration(
                                        color: seg.color,
                                        borderRadius: BorderRadius.circular(3),
                                      ),
                                    ),
                                    const SizedBox(width: AppSpacing.unit),
                                    Text(seg.label, style: styles.body),
                                  ],
                                ),
                                Text(
                                  '${seg.mb} MB',
                                  style: styles.body.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.screenMargin),
                  AppCard(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.screenMargin,
                      vertical: AppSpacing.cardGap,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          l10n.storageFreeOnPhone,
                          style: styles.body.copyWith(
                            color: colors.textSecondary,
                          ),
                        ),
                        Text(
                          storage.freeDeviceGbLabel,
                          style: styles.body.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.screenMargin),
                  Wrap(
                    spacing: AppSpacing.unit,
                    runSpacing: AppSpacing.unit,
                    children: [
                      AppButton(
                        label: l10n.storageReviewLargeVideos,
                        variant: AppButtonVariant.secondary,
                        onPressed: () => showAppSnackBar(
                          context: context,
                          message: l10n.storageLargeVideosInfo(
                            storage.largeVideoCount,
                          ),
                        ),
                      ),
                      AppButton(
                        label: storage.cacheMb > 0
                            ? l10n.storageClearCache(storage.cacheMb)
                            : l10n.storageClearCacheZero,
                        variant: AppButtonVariant.secondary,
                        onPressed: storage.cacheMb <= 0
                            ? null
                            : () async {
                                final confirmed = await showAppConfirmDialog(
                                  context: context,
                                  title: l10n.storageClearCacheTitle,
                                  message: l10n.storageClearCacheBody(
                                    storage.cacheMb,
                                  ),
                                  cancelLabel: l10n.actionCancel,
                                  confirmLabel: l10n.storageClearCacheConfirm,
                                );
                                if (confirmed != true || !context.mounted) {
                                  return;
                                }
                                final freed = await ref
                                    .read(settingsProvider.notifier)
                                    .clearCache();
                                if (!context.mounted) return;
                                showAppSnackBar(
                                  context: context,
                                  message: l10n.storageCacheClearedToast(freed),
                                );
                              },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
