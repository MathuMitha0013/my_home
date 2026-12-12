import 'dart:convert';

import 'package:material_ui/material_ui.dart';

import '../../domain/entities/property_enums.dart';
import '../../domain/entities/settings.dart';
import '../daos/search_and_settings_dao.dart';
import '../services/media_storage_service.dart';
import '../services/security_and_storage_service.dart';

/// Persists [AppSettingsState] & custom categories inside SQLite (`app_settings` & `property_categories`).
class DriftSettingsStore {
  DriftSettingsStore(
    this._dao, [
    MediaStorageService? storageService,
    AppStorageService? appStorageService,
  ])  : _storageService = storageService ?? MediaStorageService(),
        _appStorageService = appStorageService ?? AppStorageService();

  final SearchAndSettingsDao _dao;
  final MediaStorageService _storageService;
  final AppStorageService _appStorageService;

  static const String _keyAgentName = 'agent_name';
  static const String _keyOnboardingCompleted = 'onboarding_completed';
  static const String _keyTheme = 'theme_mode';
  static const String _keyLang = 'language_code';
  static const String _keyCurrency = 'currency_format';
  static const String _keyAreaUnit = 'default_area_unit';
  static const String _keyNotifications = 'notifications_json';
  static const String _keyBranding = 'pdf_branding_json';
  static const String _keyLockEnabled = 'app_lock_enabled';
  static const String _keyLockPinLength = 'app_lock_pin_length';
  static const String _keyLockFingerprint = 'app_lock_fp';
  static const String _keyLockTimeout = 'app_lock_timeout';
  static const String _keyBackupLastUtc = 'backup_last_utc';
  static const String _keyBackupLastSizeMb = 'backup_last_size_mb';
  static const String _keyBackupIncludeMedia = 'backup_include_media';
  static const String _keyCacheMb = 'storage_cache_mb';

  Future<AppSettingsState> loadInitialState() async {
    final map = await _dao.loadAllSettings();
    final categories = await _dao.loadCustomCategories();

    final theme = ThemeMode.values.firstWhere(
      (t) => t.name == map[_keyTheme],
      orElse: () => ThemeMode.light,
    );
    final currency = AppCurrencyFormat.values.firstWhere(
      (c) => c.name == map[_keyCurrency],
      orElse: () => AppCurrencyFormat.indianGrouping,
    );
    final areaUnit = AreaUnit.values.firstWhere(
      (u) => u.name == map[_keyAreaUnit],
      orElse: () => AreaUnit.cents,
    );
    final lockTimeout = AppLockTimeout.values.firstWhere(
      (t) => t.name == map[_keyLockTimeout],
      orElse: () => AppLockTimeout.oneMinute,
    );

    NotificationPreferences notifications = const NotificationPreferences();
    if (map[_keyNotifications] != null) {
      try {
        notifications = NotificationPreferences.fromJson(
          jsonDecode(map[_keyNotifications]!) as Map<String, dynamic>,
        );
      } catch (_) {}
    }

    PdfBrandingSettings branding = const PdfBrandingSettings();
    if (map[_keyBranding] != null) {
      try {
        branding = PdfBrandingSettings.fromJson(
          jsonDecode(map[_keyBranding]!) as Map<String, dynamic>,
        );
      } catch (_) {}
    }

    final disk = await _storageService.calculateDiskUsage();
    final measuredCacheMb = await _appStorageService.measureTempCacheMb();

    return AppSettingsState(
      agentName: map[_keyAgentName] ?? '',
      onboardingCompleted: map[_keyOnboardingCompleted] == 'true',
      themeMode: theme,
      languageCode: map[_keyLang] ?? 'en',
      currencyFormat: currency,
      defaultAreaUnit: areaUnit,
      notifications: notifications,
      branding: branding,
      customCategories: categories,
      appLock: AppLockSettings(
        enabled: map[_keyLockEnabled] == 'true',
        pinLength: (int.tryParse(map[_keyLockPinLength] ?? '') ?? 4).clamp(4, 6),
        fingerprintEnabled: map[_keyLockFingerprint] != 'false',
        lockAfter: lockTimeout,
      ),
      storage: StorageUsageBreakdown(
        photosMb: disk.photosMb,
        videosMb: disk.videosMb,
        documentsMb: disk.documentsMb,
        databaseMb: disk.databaseMb,
        cacheMb: measuredCacheMb ?? (int.tryParse(map[_keyCacheMb] ?? '') ?? 38),
        freeDeviceGbLabel: disk.freeDeviceGbLabel,
        largeVideoCount: disk.largeVideoCount,
      ),
      lastBackupUtc: map[_keyBackupLastUtc] != null
          ? DateTime.tryParse(map[_keyBackupLastUtc]!)
          : null,
      lastBackupSizeMb: int.tryParse(map[_keyBackupLastSizeMb] ?? '') ?? 0,
      backupIncludeMedia: map[_keyBackupIncludeMedia] != 'false',
    );
  }

  Future<void> setAgentName(String name) =>
      _dao.setSetting(_keyAgentName, name.trim());

  Future<void> setOnboardingCompleted(bool completed) =>
      _dao.setSetting(_keyOnboardingCompleted, completed.toString());

  Future<void> setThemeMode(ThemeMode mode) =>
      _dao.setSetting(_keyTheme, mode.name);

  Future<void> setLanguageCode(String code) => _dao.setSetting(_keyLang, code);

  Future<void> setCurrencyFormat(AppCurrencyFormat fmt) =>
      _dao.setSetting(_keyCurrency, fmt.name);

  Future<void> setDefaultAreaUnit(AreaUnit unit) =>
      _dao.setSetting(_keyAreaUnit, unit.name);

  Future<void> setNotifications(NotificationPreferences prefs) =>
      _dao.setSetting(_keyNotifications, jsonEncode(prefs.toJson()));

  Future<void> setBranding(PdfBrandingSettings branding) =>
      _dao.setSetting(_keyBranding, jsonEncode(branding.toJson()));

  Future<void> saveCustomCategory(CustomCategoryDefinition cat) =>
      _dao.saveCustomCategory(cat);

  Future<void> deleteCustomCategory(String id) =>
      _dao.deleteCustomCategory(id);

  Future<void> setAppLockEnabled(bool enabled) =>
      _dao.setSetting(_keyLockEnabled, enabled.toString());

  Future<void> setPinLength(int length) =>
      _dao.setSetting(_keyLockPinLength, length.clamp(4, 6).toString());

  Future<void> setFingerprintUnlock(bool enabled) =>
      _dao.setSetting(_keyLockFingerprint, enabled.toString());

  Future<void> setLockAfter(AppLockTimeout timeout) =>
      _dao.setSetting(_keyLockTimeout, timeout.name);

  Future<void> setCacheCleared() => _dao.setSetting(_keyCacheMb, '0');

  Future<void> setBackupIncludeMedia(bool includeMedia) =>
      _dao.setSetting(_keyBackupIncludeMedia, includeMedia.toString());

  Future<void> recordBackupCompleted(DateTime utc, int sizeMb) async {
    await _dao.setSetting(_keyBackupLastUtc, utc.toIso8601String());
    await _dao.setSetting(_keyBackupLastSizeMb, sizeMb.toString());
  }
}
