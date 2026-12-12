import 'dart:async';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme_provider.dart';
import '../../../data/database/database_providers.dart';
import '../../../data/services/backup_service.dart';
import '../../../data/services/security_and_storage_service.dart';
import '../../../domain/entities/property_enums.dart';
import '../../../domain/entities/settings.dart';

/// Selected backup file payload returned by [BackupFilePickerGateway].
class PickedBackupFile {
  const PickedBackupFile({
    required this.filename,
    required this.bytes,
  });

  final String filename;
  final Uint8List bytes;
}

/// Abstract file-picker wrapper so Restore can be unit/widget tested cleanly.
abstract class BackupFilePickerGateway {
  Future<PickedBackupFile?> pickBackupFile();
}

class PlatformBackupFilePicker implements BackupFilePickerGateway {
  @override
  Future<PickedBackupFile?> pickBackupFile() async {
    final file = await FilePicker.pickFile(type: FileType.any);
    if (file == null) return null;
    final bytes = await file.readAsBytes();
    return PickedBackupFile(filename: file.name, bytes: bytes);
  }
}

final pinSecurityServiceProvider = Provider<PinSecurityService>(
  (_) => PinSecurityService(),
);

final appStorageServiceProvider = Provider<AppStorageService>(
  (_) => AppStorageService(),
);

final backupServiceProvider = Provider<BackupService>(
  (_) => BackupService(),
);

final backupFilePickerProvider = Provider<BackupFilePickerGateway>(
  (_) => PlatformBackupFilePicker(),
);

/// Manages Batch 9 settings, custom categories, PDF branding, app lock, storage & backup metadata.
class SettingsController extends Notifier<AppSettingsState> {
  bool _hydrated = false;

  @override
  AppSettingsState build() {
    if (!_hydrated) {
      _hydrated = true;
      unawaited(_hydrateFromStore());
    }
    return const AppSettingsState();
  }

  Future<void> _hydrateFromStore() async {
    try {
      final loaded = await ref.read(driftSettingsStoreProvider).loadInitialState();
      if (!ref.mounted) return;
      state = loaded;
      ref.read(themeModeProvider.notifier).setThemeMode(loaded.themeMode);
      ref.read(localeProvider.notifier).setLocale(Locale(loaded.languageCode));
      if (loaded.appLock.enabled) {
        final security = ref.read(pinSecurityServiceProvider);
        final storedHash = await security.readStoredPinHash();
        final storedLength = await security.readStoredPinLength();
        if (!ref.mounted) return;
        state = state.copyWith(
          appLock: state.appLock.copyWith(
            pinHash: storedHash,
            pinLength: storedHash != null ? storedLength : state.appLock.pinLength,
          ),
        );
        unawaited(security.setSecureScreen(true));
      }
    } catch (_) {
      // Keep clean default state if store closes during disposal.
    }
  }

  Future<void> setAgentName(String name) async {
    final trimmed = name.trim();
    state = state.copyWith(agentName: trimmed);
    await ref.read(driftSettingsStoreProvider).setAgentName(trimmed);
  }

  Future<void> completeOnboarding({String? name}) async {
    final trimmed = (name ?? '').trim();
    state = state.copyWith(
      onboardingCompleted: true,
      agentName: trimmed.isNotEmpty ? trimmed : state.agentName,
    );
    final store = ref.read(driftSettingsStoreProvider);
    if (trimmed.isNotEmpty) {
      await store.setAgentName(trimmed);
    }
    await store.setOnboardingCompleted(true);
  }

  void setThemeMode(ThemeMode mode) {
    state = state.copyWith(themeMode: mode);
    ref.read(themeModeProvider.notifier).setThemeMode(mode);
    unawaited(ref.read(driftSettingsStoreProvider).setThemeMode(mode));
  }

  void setLanguageCode(String code) {
    state = state.copyWith(languageCode: code);
    ref.read(localeProvider.notifier).setLocale(Locale(code));
    unawaited(ref.read(driftSettingsStoreProvider).setLanguageCode(code));
  }

  void setCurrencyFormat(AppCurrencyFormat format) {
    state = state.copyWith(currencyFormat: format);
    unawaited(ref.read(driftSettingsStoreProvider).setCurrencyFormat(format));
  }

  void setDefaultAreaUnit(AreaUnit unit) {
    state = state.copyWith(defaultAreaUnit: unit);
    unawaited(ref.read(driftSettingsStoreProvider).setDefaultAreaUnit(unit));
  }

  void updateNotifications(NotificationPreferences next) {
    state = state.copyWith(notifications: next);
    unawaited(ref.read(driftSettingsStoreProvider).setNotifications(next));
  }

  void updateBranding(PdfBrandingSettings next) {
    state = state.copyWith(branding: next);
    unawaited(ref.read(driftSettingsStoreProvider).setBranding(next));
  }

  void saveCustomCategory(CustomCategoryDefinition category) {
    final list = List<CustomCategoryDefinition>.from(state.customCategories);
    final idx = list.indexWhere((c) => c.id == category.id);
    if (idx >= 0) {
      list[idx] = category;
    } else {
      list.add(category);
    }
    state = state.copyWith(customCategories: List.unmodifiable(list));
    unawaited(ref.read(driftSettingsStoreProvider).saveCustomCategory(category));
  }

  void deleteCustomCategory(String id) {
    final next = state.customCategories.where((c) => c.id != id).toList();
    state = state.copyWith(customCategories: List.unmodifiable(next));
    unawaited(ref.read(driftSettingsStoreProvider).deleteCustomCategory(id));
  }

  Future<void> enableAppLockWithPin(String pin) async {
    final security = ref.read(pinSecurityServiceProvider);
    final length = pin.trim().length.clamp(4, 6);
    final hash = await security.savePin(pin);
    state = state.copyWith(
      appLock: state.appLock.copyWith(
        enabled: true,
        pinHash: hash,
        pinLength: length,
      ),
    );
    final store = ref.read(driftSettingsStoreProvider);
    await store.setAppLockEnabled(true);
    await store.setPinLength(length);
    unawaited(security.setSecureScreen(true));
  }

  Future<void> disableAppLock() async {
    final security = ref.read(pinSecurityServiceProvider);
    await security.clearPin();
    state = state.copyWith(
      appLock: state.appLock.copyWith(
        enabled: false,
        pinLength: 4,
        clearPinHash: true,
      ),
    );
    await ref.read(driftSettingsStoreProvider).setAppLockEnabled(false);
    unawaited(security.setSecureScreen(false));
  }

  bool verifyCurrentPinSync(String candidatePin) {
    final lock = state.appLock;
    if (lock.enabled && (lock.pinHash == null || lock.pinHash!.isEmpty)) {
      return false;
    }
    return ref.read(pinSecurityServiceProvider).verifyPinSync(
          candidatePin,
          expectedHash: lock.pinHash,
        );
  }

  Future<bool> verifyCurrentPin(String candidatePin) async {
    final lock = state.appLock;
    final security = ref.read(pinSecurityServiceProvider);
    if (lock.enabled) {
      final targetHash = lock.pinHash ?? await security.readStoredPinHash();
      if (targetHash == null || targetHash.isEmpty) {
        return false;
      }
      return security.verifyPin(candidatePin, expectedHash: targetHash);
    }
    return security.verifyPin(
      candidatePin,
      expectedHash: lock.pinHash,
    );
  }

  void setFingerprintUnlock(bool enabled) {
    state = state.copyWith(
      appLock: state.appLock.copyWith(fingerprintEnabled: enabled),
    );
    unawaited(ref.read(driftSettingsStoreProvider).setFingerprintUnlock(enabled));
  }

  void setLockAfter(AppLockTimeout timeout) {
    state = state.copyWith(
      appLock: state.appLock.copyWith(lockAfter: timeout),
    );
    unawaited(ref.read(driftSettingsStoreProvider).setLockAfter(timeout));
  }

  Future<void> refreshStorageUsage() async {
    try {
      final loaded = await ref.read(driftSettingsStoreProvider).loadInitialState();
      if (!ref.mounted) return;
      state = state.copyWith(storage: loaded.storage);
    } catch (_) {}
  }

  Future<int> clearCache() async {
    final currentCache = state.storage.cacheMb;
    await ref
        .read(appStorageServiceProvider)
        .clearTemporaryCache(fallbackFreedMb: currentCache);
    state = state.copyWith(
      storage: state.storage.copyWith(cacheMb: 0),
    );
    await ref.read(driftSettingsStoreProvider).setCacheCleared();
    return currentCache;
  }

  void setBackupIncludeMedia(bool includeMedia) {
    state = state.copyWith(backupIncludeMedia: includeMedia);
    unawaited(
      ref.read(driftSettingsStoreProvider).setBackupIncludeMedia(includeMedia),
    );
  }

  void recordBackupCompleted({
    required DateTime timestampUtc,
    required int sizeMb,
  }) {
    state = state.copyWith(
      lastBackupUtc: timestampUtc,
      lastBackupSizeMb: sizeMb,
    );
    unawaited(
      ref.read(driftSettingsStoreProvider).recordBackupCompleted(
            timestampUtc,
            sizeMb,
          ),
    );
  }
}

final settingsProvider =
    NotifierProvider<SettingsController, AppSettingsState>(
  SettingsController.new,
);
