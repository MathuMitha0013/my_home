import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../core/l10n/l10n.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/widgets.dart';
import '../../data/database/app_database.dart';
import '../../data/database/database_providers.dart';
import '../../data/services/backup_service.dart';
import '../../domain/entities/settings.dart';
import '../customers/providers/contact_providers.dart';
import '../reminders/providers/schedule_providers.dart';
import '../settings/providers/settings_providers.dart';
import '../settings/widgets/settings_components.dart';

enum _RestoreStage {
  chooseFile,
  enterPassword,
  verifying,
  failed,
  readyToConfirm,
  restoring,
  complete,
}

/// Restore wizard screen matching `#restore` in Batch 9 HTML.
class RestoreScreen extends ConsumerStatefulWidget {
  const RestoreScreen({super.key});

  @override
  ConsumerState<RestoreScreen> createState() => _RestoreScreenState();
}

class _RestoreScreenState extends ConsumerState<RestoreScreen> {
  _RestoreStage _stage = _RestoreStage.chooseFile;

  String? _filename;
  Uint8List? _bytes;
  final _passwordCtrl = TextEditingController();
  String? _passwordErr;

  BackupCheckStatus _formatStatus = BackupCheckStatus.waiting;
  BackupCheckStatus _checksumStatus = BackupCheckStatus.waiting;
  BackupCheckStatus _versionStatus = BackupCheckStatus.waiting;
  String? _failureBody;

  VerifiedBackup? _verified;
  double _restoreProgress = 0;
  bool _cancelled = false;

  @override
  void dispose() {
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _chooseFile() async {
    final picked =
        await ref.read(backupFilePickerProvider).pickBackupFile();
    if (picked == null || !mounted) return;

    _filename = picked.filename;
    _bytes = picked.bytes;
    _passwordCtrl.clear();
    _passwordErr = null;

    try {
      final manifest = ref.read(backupServiceProvider).readManifest(picked.bytes);
      if (manifest.encrypted) {
        setState(() => _stage = _RestoreStage.enterPassword);
      } else {
        await _runVerification(password: null);
      }
    } on BackupCorruptedException {
      setState(() {
        _formatStatus = BackupCheckStatus.failed;
        _checksumStatus = BackupCheckStatus.waiting;
        _versionStatus = BackupCheckStatus.waiting;
        _failureBody = context.l10n.restoreDamagedBody;
        _stage = _RestoreStage.failed;
      });
    }
  }

  Future<void> _submitPassword() async {
    final l10n = context.l10n;
    final pw = _passwordCtrl.text;
    if (pw.isEmpty) {
      setState(() => _passwordErr = l10n.restoreErrPasswordEmpty);
      return;
    }
    await _runVerification(password: pw);
  }

  Future<void> _runVerification({required String? password}) async {
    final l10n = context.l10n;
    setState(() {
      _stage = _RestoreStage.verifying;
      _formatStatus = BackupCheckStatus.waiting;
      _checksumStatus = BackupCheckStatus.waiting;
      _versionStatus = BackupCheckStatus.waiting;
      _failureBody = null;
    });

    try {
      final verified = await ref.read(backupServiceProvider).verifyAndOpen(
            archiveBytes: _bytes!,
            filename: _filename ?? 'backup.mhb',
            password: password,
          );
      if (!mounted) return;
      setState(() {
        _formatStatus = BackupCheckStatus.passed;
        _checksumStatus = BackupCheckStatus.passed;
        _versionStatus = BackupCheckStatus.passed;
        _verified = verified;
        _stage = _RestoreStage.readyToConfirm;
      });
    } on BackupWrongPasswordException {
      if (!mounted) return;
      setState(() {
        _passwordErr = l10n.restoreErrPasswordWrong;
        _stage = _RestoreStage.enterPassword;
      });
    } on BackupNewerSchemaException {
      if (!mounted) return;
      setState(() {
        _formatStatus = BackupCheckStatus.passed;
        _checksumStatus = BackupCheckStatus.passed;
        _versionStatus = BackupCheckStatus.failed;
        _failureBody = l10n.restoreNewerVersionBody;
        _stage = _RestoreStage.failed;
      });
    } on BackupCorruptedException {
      if (!mounted) return;
      setState(() {
        _formatStatus = BackupCheckStatus.passed;
        _checksumStatus = BackupCheckStatus.failed;
        _versionStatus = BackupCheckStatus.waiting;
        _failureBody = l10n.restoreDamagedBody;
        _stage = _RestoreStage.failed;
      });
    }
  }

  Future<void> _confirmAndRestore() async {
    final verified = _verified;
    if (verified == null) return;
    final l10n = context.l10n;
    final props = ref.read(allPropertiesForScheduleProvider).asData?.value ?? const [];
    final custs = ref.read(customersListProvider).asData?.value ?? const [];

    final ok = await showAppConfirmDialog(
      context: context,
      title: l10n.restoreDialogTitle(verified.filename),
      message: l10n.restoreDialogBody(props.length, custs.length),
      cancelLabel: l10n.actionCancel,
      confirmLabel: l10n.restoreDialogConfirm,
      destructive: true,
    );
    if (ok != true || !mounted) return;

    setState(() {
      _cancelled = false;
      _stage = _RestoreStage.restoring;
      _restoreProgress = 0.15;
    });

    try {
      if (verified.databaseBytes != null) {
        final liveDb = ref.read(appDatabaseProvider);
        final liveDbPath = await liveDb.resolveMainDatabasePath();
        Directory? mediaRootDir;
        if (verified.mediaFiles.isNotEmpty) {
          try {
            final docs = await getApplicationDocumentsDirectory();
            mediaRootDir = Directory(p.join(docs.path, 'MY HOME', 'files'));
          } catch (_) {}
        }
        await ref.read(backupServiceProvider).restoreBackupAtomically(
              verified: verified,
              liveDatabasePath: liveDbPath,
              mediaRootDir: mediaRootDir,
              closeLiveDb: liveDbPath != null ? () => liveDb.close() : null,
              validateStagedDb: AppDatabase.verifySqliteIntegrity,
              reopenLiveDb: () async {
                ref.invalidate(appDatabaseProvider);
              },
              isCancelled: () => _cancelled,
              onProgress: (p) {
                if (mounted) setState(() => _restoreProgress = p);
              },
            );
      }

      // Apply settings & custom categories snapshot cleanly if present
      final settingsData = verified.settings ?? verified.payload;
      final rawCats = settingsData['customCategories'];
      if (rawCats is List) {
        final ctrl = ref.read(settingsProvider.notifier);
        for (final item in rawCats.whereType<Map<String, dynamic>>()) {
          ctrl.saveCustomCategory(CustomCategoryDefinition.fromJson(item));
        }
      }
      final rawNotif = settingsData['notifications'];
      if (rawNotif is Map<String, dynamic>) {
        ref.read(settingsProvider.notifier).updateNotifications(
              NotificationPreferences.fromJson(rawNotif),
            );
      }
      final rawBrand = settingsData['branding'];
      if (rawBrand is Map<String, dynamic>) {
        ref.read(settingsProvider.notifier).updateBranding(
              PdfBrandingSettings.fromJson(rawBrand),
            );
      }

      // Reschedule pending local notifications after restore (`MASTER_SPEC.md` §16/§18)
      await ref.read(scheduleActionsProvider).rescheduleAllPending(
            channelName: l10n.scheduleNotificationChannelName,
            channelDescription: l10n.scheduleNotificationChannelDesc,
          );

      ref.invalidate(allPropertiesForScheduleProvider);
      ref.invalidate(customersListProvider);

      if (!mounted) return;
      setState(() {
        _restoreProgress = 1.0;
        _stage = _RestoreStage.complete;
      });
    } on BackupCancelledException {
      if (!mounted) return;
      setState(() {
        _stage = _RestoreStage.readyToConfirm;
        _restoreProgress = 0;
      });
      showAppSnackBar(context: context, message: l10n.restoreCancelledToast);
    } on BackupCorruptedException {
      if (!mounted) return;
      setState(() {
        _failureBody = l10n.restoreRollbackFailed;
        _stage = _RestoreStage.failed;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _failureBody = l10n.restoreRollbackFailed;
        _stage = _RestoreStage.failed;
      });
    }
  }

  Widget _statusChip(AppLocalizations l10n, BackupCheckStatus status) {
    return switch (status) {
      BackupCheckStatus.waiting => AppStatusChip(
          label: l10n.restoreStatusWaiting,
          tone: AppChipTone.neutral,
        ),
      BackupCheckStatus.passed => AppStatusChip(
          label: l10n.restoreStatusPassed,
          tone: AppChipTone.success,
        ),
      BackupCheckStatus.failed => AppStatusChip(
          label: l10n.restoreStatusFailed,
          tone: AppChipTone.error,
        ),
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final styles = context.textStyles;

    return Scaffold(
      backgroundColor: colors.bg,
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              title: l10n.restoreTitle,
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
                  if (_stage == _RestoreStage.chooseFile) ...[
                    SettingsNoteCard(
                      icon: AppIconType.alertCircle,
                      text: l10n.restoreWarnBanner,
                      tone: SettingsNoteTone.warning,
                    ),
                    const SizedBox(height: AppSpacing.screenMargin),
                    AppCard(
                      child: AppEmptyState(
                        icon: AppIconType.document,
                        message: l10n.restoreChooseCardPrompt,
                        actionLabel: l10n.restoreChooseFileButton,
                        onAction: _chooseFile,
                      ),
                    ),
                  ],
                  if (_stage == _RestoreStage.enterPassword) ...[
                    AppCard(
                      padding: const EdgeInsets.all(AppSpacing.cardGap),
                      child: Row(
                        children: [
                          AppIcon(
                            AppIconType.lock,
                            size: AppSpacing.iconGrid,
                            color: colors.textSecondary,
                          ),
                          const SizedBox(width: AppSpacing.cardGap),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _filename ?? '',
                                  style: styles.bodyStrong,
                                ),
                                Text(
                                  l10n.restorePasswordPrompt,
                                  style: styles.caption,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.screenMargin),
                    AppTextField(
                      label: l10n.restorePasswordField,
                      controller: _passwordCtrl,
                      requiredField: true,
                      obscureText: true,
                      errorText: _passwordErr,
                      onChanged: (_) => setState(() => _passwordErr = null),
                    ),
                    const SizedBox(height: AppSpacing.screenMargin),
                    AppButton(
                      label: l10n.restoreContinueButton,
                      expanded: true,
                      onPressed: _submitPassword,
                    ),
                  ],
                  if (_stage == _RestoreStage.verifying ||
                      _stage == _RestoreStage.failed ||
                      _stage == _RestoreStage.readyToConfirm) ...[
                    Text(_filename ?? '', style: styles.bodyStrong),
                    const SizedBox(height: AppSpacing.unit),
                    AppCard(
                      child: Column(
                        children: [
                          SettingsRow(
                            label: l10n.restoreCheckFormat,
                            trailingWidget: _statusChip(l10n, _formatStatus),
                            showChevron: false,
                          ),
                          SettingsRow(
                            label: l10n.restoreCheckChecksum,
                            trailingWidget: _statusChip(l10n, _checksumStatus),
                            showChevron: false,
                          ),
                          SettingsRow(
                            label: l10n.restoreCheckVersion,
                            trailingWidget: _statusChip(l10n, _versionStatus),
                            showChevron: false,
                            showDivider: false,
                          ),
                        ],
                      ),
                    ),
                  ],
                  if (_stage == _RestoreStage.failed) ...[
                    const SizedBox(height: AppSpacing.screenMargin),
                    SettingsNoteCard(
                      icon: AppIconType.alertCircle,
                      text: '',
                      tone: SettingsNoteTone.error,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.restoreDamagedTitle,
                            style: styles.bodyStrong,
                          ),
                          const SizedBox(height: AppSpacing.xxs),
                          Text(
                            _failureBody ?? l10n.restoreDamagedBody,
                            style: styles.body,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.screenMargin),
                    AppButton(
                      label: l10n.restoreChooseAnotherButton,
                      variant: AppButtonVariant.secondary,
                      expanded: true,
                      onPressed: () =>
                          setState(() => _stage = _RestoreStage.chooseFile),
                    ),
                  ],
                  if (_stage == _RestoreStage.readyToConfirm &&
                      _verified != null) ...[
                    const SizedBox(height: AppSpacing.screenMargin),
                    Text(
                      l10n.restoreContainsHeading,
                      style: styles.bodyStrong,
                    ),
                    const SizedBox(height: AppSpacing.unit),
                    AppCard(
                      child: Column(
                        children: [
                          SettingsRow(
                            label: l10n.navProperties,
                            valueText:
                                _verified!.manifest.propertyCount.toString(),
                            showChevron: false,
                          ),
                          SettingsRow(
                            label: l10n.navCustomers,
                            valueText:
                                _verified!.manifest.customerCount.toString(),
                            showChevron: false,
                          ),
                          SettingsRow(
                            label: l10n.contactsOwnersTab,
                            valueText:
                                _verified!.manifest.ownerCount.toString(),
                            showChevron: false,
                          ),
                          SettingsRow(
                            label: l10n.storagePhotos,
                            valueText:
                                _verified!.manifest.photoCount.toString(),
                            showChevron: false,
                          ),
                          SettingsRow(
                            label: l10n.storageVideos,
                            valueText:
                                _verified!.manifest.videoCount.toString(),
                            showChevron: false,
                          ),
                          SettingsRow(
                            label: l10n.storageDocuments,
                            valueText:
                                _verified!.manifest.documentCount.toString(),
                            showChevron: false,
                          ),
                          SettingsRow(
                            label: l10n.restoreCreatedLabel,
                            valueText: DateFormat('d MMM yyyy, h:mm a').format(
                              _verified!.manifest.createdAtUtc.toLocal(),
                            ),
                            showChevron: false,
                          ),
                          SettingsRow(
                            label: l10n.restoreAppVersionLabel,
                            valueText: _verified!.manifest.appVersion,
                            showChevron: false,
                            showDivider: false,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.screenMargin),
                    SettingsNoteCard(
                      icon: AppIconType.alertCircle,
                      text: l10n.restoreReplaceWarn,
                      tone: SettingsNoteTone.warning,
                    ),
                    const SizedBox(height: AppSpacing.screenMargin),
                    AppButton(
                      label: l10n.restoreConfirmButton,
                      variant: AppButtonVariant.destructive,
                      expanded: true,
                      onPressed: _confirmAndRestore,
                    ),
                  ],
                  if (_stage == _RestoreStage.restoring) ...[
                    AppCard(
                      padding: const EdgeInsets.all(AppSpacing.screenMargin),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(l10n.restoreRestoringLabel, style: styles.body),
                              Text(
                                '${(_restoreProgress * 100).round()}%',
                                style: styles.body,
                              ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.unit),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(AppRadii.chip),
                            child: LinearProgressIndicator(
                              value: _restoreProgress,
                              minHeight: AppSpacing.brokerageProgressHeight,
                              backgroundColor: colors.neutralTint,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                colors.primary,
                              ),
                            ),
                          ),
                          const SizedBox(height: AppSpacing.unit),
                          Align(
                            alignment: Alignment.centerRight,
                            child: AppButton(
                              label: l10n.actionCancel,
                              variant: AppButtonVariant.secondary,
                              minHeight: AppSpacing.filterChipMinHeight,
                              onPressed: () => setState(() => _cancelled = true),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  if (_stage == _RestoreStage.complete &&
                      _verified != null) ...[
                    SettingsNoteCard(
                      icon: AppIconType.check,
                      text: '',
                      tone: SettingsNoteTone.success,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.restoreCompleteTitle,
                            style: styles.bodyStrong,
                          ),
                          const SizedBox(height: AppSpacing.xxs),
                          Text(
                            l10n.restoreCompleteBody(
                              _verified!.manifest.propertyCount,
                              _verified!.manifest.customerCount,
                              _verified!.manifest.ownerCount,
                            ),
                            style: styles.body,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.screenMargin),
                    AppButton(
                      label: l10n.restoreDoneButton,
                      expanded: true,
                      onPressed: () => context.pop(),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
