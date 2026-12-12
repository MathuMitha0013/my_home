import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/l10n/l10n.dart';
import '../../core/router/app_routes.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/widgets.dart';
import '../../data/database/database_providers.dart';
import '../../data/services/backup_service.dart';
import '../customers/providers/contact_providers.dart';
import '../reminders/providers/schedule_providers.dart';
import '../settings/providers/settings_providers.dart';
import '../settings/widgets/settings_components.dart';

/// Backup creation screen matching `#backup` in Batch 9 HTML.
class BackupScreen extends ConsumerStatefulWidget {
  const BackupScreen({super.key});

  @override
  ConsumerState<BackupScreen> createState() => _BackupScreenState();
}

class _BackupScreenState extends ConsumerState<BackupScreen> {
  bool _protectPassword = false;
  final _passCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  String? _passErr;
  String? _confirmErr;

  bool _creating = false;
  bool _cancelled = false;
  double _progress = 0;
  CreatedBackupResult? _created;

  @override
  void dispose() {
    _passCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  Future<void> _createBackup() async {
    final l10n = context.l10n;
    if (_protectPassword) {
      final p1 = _passCtrl.text;
      final p2 = _confirmCtrl.text;
      String? e1;
      String? e2;
      var errs = 0;
      if (p1.length < 6) {
        e1 = l10n.backupErrPasswordLength;
        errs++;
      }
      if (p2 != p1) {
        e2 = l10n.backupErrPasswordMatch;
        errs++;
      }
      if (errs > 0) {
        setState(() {
          _passErr = e1;
          _confirmErr = e2;
        });
        showAppSnackBar(
          context: context,
          message: l10n.formFixFieldsToSave(errs),
        );
        return;
      }
    }

    setState(() {
      _creating = true;
      _cancelled = false;
      _created = null;
      _progress = 0.1;
    });

    final settings = ref.read(settingsProvider);
    final props = ref.read(allPropertiesForScheduleProvider).asData?.value ?? const [];
    final custs = ref.read(customersListProvider).asData?.value ?? const [];
    final owners = ref.read(ownersListProvider).asData?.value ?? const [];
    final reminders = ref.read(remindersListProvider).asData?.value ?? const [];

    final photoCount = props.fold<int>(0, (s, p) => s + p.photoCount);
    final reportedSizeMb = settings.backupIncludeMedia
        ? settings.storage.totalUsedMb
        : (settings.storage.documentsMb + settings.storage.databaseMb);

    final settingsSnapshot = <String, dynamic>{
      'agentName': settings.agentName,
      'themeMode': settings.themeMode.name,
      'languageCode': settings.languageCode,
      'currencyFormat': settings.currencyFormat.name,
      'defaultAreaUnit': settings.defaultAreaUnit.name,
      'customCategories':
          settings.customCategories.map((c) => c.toJson()).toList(),
      'branding': settings.branding.toJson(),
      'notifications': settings.notifications.toJson(),
    };

    final payload = <String, dynamic>{
      ...settingsSnapshot,
      'propertyCodes': props.map((p) => p.code).toList(),
      'customerIds': custs.map((c) => c.id).toList(),
      'ownerIds': owners.map((o) => o.id).toList(),
      'reminderCount': reminders.length,
    };

    File? vacuumSnapshot;
    Directory? mediaRootDir;
    if (!Platform.environment.containsKey('FLUTTER_TEST')) {
      try {
        final db = ref.read(appDatabaseProvider);
        final dbPath = await db.resolveMainDatabasePath();
        if (dbPath != null) {
          final tempDir = await getTemporaryDirectory();
          final snapPath = p.join(
            tempDir.path,
            'myhome_backup_snap_${DateTime.now().microsecondsSinceEpoch}.sqlite',
          );
          vacuumSnapshot = await db.exportVacuumSnapshot(File(snapPath));
          if (settings.backupIncludeMedia) {
            final docs = await getApplicationDocumentsDirectory();
            final filesDir = Directory(p.join(docs.path, 'MY HOME', 'files'));
            if (await filesDir.exists()) {
              mediaRootDir = filesDir;
            }
          }
        }
      } catch (_) {
        // Skip filesystem snapshot & media dir cleanly on unsupported targets.
      }
    }

    try {
      final result = await ref.read(backupServiceProvider).createBackup(
            payload: payload,
            propertyCount: props.length,
            customerCount: custs.length,
            ownerCount: owners.length,
            photoCount: photoCount,
            videoCount: settings.storage.largeVideoCount,
            documentCount: 0,
            includesMedia: settings.backupIncludeMedia,
            password: _protectPassword ? _passCtrl.text : null,
            reportedSizeMb: reportedSizeMb,
            databaseSnapshotFile: vacuumSnapshot,
            mediaRootDir: mediaRootDir,
            settingsJson: settingsSnapshot,
            isCancelled: () => _cancelled,
            onProgress: (p) {
              if (mounted) setState(() => _progress = p);
            },
          );

      if (!mounted) return;
      ref.read(settingsProvider.notifier).recordBackupCompleted(
            timestampUtc: result.manifest.createdAtUtc,
            sizeMb: result.reportedSizeMb,
          );

      setState(() {
        _progress = 1.0;
        _creating = false;
        _created = result;
      });
    } on BackupCancelledException {
      if (!mounted) return;
      setState(() {
        _creating = false;
        _progress = 0;
      });
      showAppSnackBar(context: context, message: l10n.backupCancelledToast);
    } finally {
      if (vacuumSnapshot != null && await vacuumSnapshot.exists()) {
        try {
          await vacuumSnapshot.delete();
        } catch (_) {}
      }
    }
  }

  Future<void> _shareBackup(CreatedBackupResult result) async {
    final l10n = context.l10n;
    try {
      final f = File(result.filePath);
      if (await f.exists()) {
        await SharePlus.instance.share(
          ShareParams(
            files: <XFile>[XFile(f.path)],
            text: result.filename,
          ),
        );
      }
    } catch (_) {
      // Ignore missing platform plugin in widget tests.
    }
    if (!mounted) return;
    showAppSnackBar(context: context, message: l10n.backupShareNotice);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final styles = context.textStyles;
    final settings = ref.watch(settingsProvider);

    final lastBackupStr = settings.lastBackupUtc != null
        ? DateFormat('d MMM yyyy, h:mm a')
            .format(settings.lastBackupUtc!.toLocal())
        : l10n.moreBackupNever;

    final withMediaMb = settings.storage.totalUsedMb;
    final noMediaMb =
        settings.storage.documentsMb + settings.storage.databaseMb;

    return Scaffold(
      backgroundColor: colors.bg,
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              title: l10n.moreBackupAndRestore,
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
                  SettingsNoteCard(
                    icon: AppIconType.alertCircle,
                    text: l10n.backupReminderWarn,
                    tone: SettingsNoteTone.warning,
                  ),
                  const SizedBox(height: AppSpacing.screenMargin),
                  AppCard(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.screenMargin,
                      vertical: AppSpacing.cardGap,
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              l10n.backupLastBackup,
                              style: styles.body.copyWith(
                                color: colors.textSecondary,
                              ),
                            ),
                            Text(lastBackupStr, style: styles.body),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.unit),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              l10n.backupSizeLabel,
                              style: styles.body.copyWith(
                                color: colors.textSecondary,
                              ),
                            ),
                            Text(
                              l10n.backupSizePhoneSuffix(
                                '${settings.lastBackupSizeMb} MB',
                              ),
                              style: styles.body,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.screenMargin),
                  SettingsGroup(
                    title: l10n.backupCreateSection,
                    children: [
                      SettingsToggleRow(
                        label: l10n.backupIncludeMedia,
                        subtitle: settings.backupIncludeMedia
                            ? l10n.backupEstimateWithMedia('$withMediaMb MB')
                            : l10n.backupEstimateNoMedia('$noMediaMb MB'),
                        value: settings.backupIncludeMedia,
                        onChanged: ref
                            .read(settingsProvider.notifier)
                            .setBackupIncludeMedia,
                      ),
                      SettingsToggleRow(
                        label: l10n.backupProtectPassword,
                        subtitle: l10n.backupOptional,
                        value: _protectPassword,
                        showDivider: false,
                        onChanged: (v) {
                          setState(() {
                            _protectPassword = v;
                            _passErr = null;
                            _confirmErr = null;
                          });
                        },
                      ),
                    ],
                  ),
                  if (_protectPassword) ...[
                    const SizedBox(height: AppSpacing.screenMargin),
                    AppTextField(
                      label: l10n.backupPasswordLabel,
                      controller: _passCtrl,
                      requiredField: true,
                      obscureText: true,
                      helperText: l10n.backupPasswordHelp,
                      errorText: _passErr,
                      onChanged: (_) => setState(() => _passErr = null),
                    ),
                    const SizedBox(height: AppSpacing.screenMargin),
                    AppTextField(
                      label: l10n.backupConfirmPasswordLabel,
                      controller: _confirmCtrl,
                      requiredField: true,
                      obscureText: true,
                      errorText: _confirmErr,
                      onChanged: (_) => setState(() => _confirmErr = null),
                    ),
                    const SizedBox(height: AppSpacing.cardGap),
                    SettingsNoteCard(
                      icon: AppIconType.alertCircle,
                      text: l10n.backupPasswordWarn,
                      tone: SettingsNoteTone.warning,
                    ),
                  ],
                  if (_creating) ...[
                    const SizedBox(height: AppSpacing.screenMargin),
                    AppCard(
                      padding: const EdgeInsets.all(AppSpacing.screenMargin),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(l10n.backupCreatingLabel, style: styles.body),
                              Text(
                                '${(_progress * 100).round()}%',
                                style: styles.body,
                              ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.unit),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(AppRadii.chip),
                            child: LinearProgressIndicator(
                              value: _progress,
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
                  if (_created != null) ...[
                    const SizedBox(height: AppSpacing.screenMargin),
                    SettingsNoteCard(
                      icon: AppIconType.check,
                      text: '',
                      tone: SettingsNoteTone.success,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(l10n.backupCreatedTitle, style: styles.bodyStrong),
                          const SizedBox(height: AppSpacing.xxs),
                          Text(
                            '${_created!.filename} · ${_created!.reportedSizeMb} MB'
                            '${_created!.manifest.encrypted ? ' · ${l10n.backupPasswordProtectedTag}' : ''}',
                            style: styles.body,
                          ),
                          const SizedBox(height: AppSpacing.xxs),
                          Text(l10n.backupSavedOnPhoneNote, style: styles.caption),
                          const SizedBox(height: AppSpacing.unit),
                          AppButton(
                            label: l10n.backupShareFileButton,
                            variant: AppButtonVariant.secondary,
                            minHeight: AppSpacing.filterChipMinHeight,
                            onPressed: () => _shareBackup(_created!),
                          ),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: AppSpacing.screenMargin),
                  AppButton(
                    label: l10n.backupRestoreFromButton,
                    leadingIcon: AppIconType.download,
                    variant: AppButtonVariant.secondary,
                    expanded: true,
                    onPressed: () => context.push(AppRoutes.settingsRestore),
                  ),
                ],
              ),
            ),
            Container(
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
              child: AppButton(
                label: l10n.backupCreateButton,
                leadingIcon: AppIconType.upload,
                expanded: true,
                isLoading: _creating,
                onPressed: _creating ? null : _createBackup,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
