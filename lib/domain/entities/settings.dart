import 'package:material_ui/material_ui.dart';

import 'property_enums.dart';

/// Money display format preference in Settings (`MASTER_SPEC.md` §19).
enum AppCurrencyFormat {
  indianGrouping,
  plainDigits,
}

/// Custom field value types matching Batch 9 HTML (`Text`, `Number`, `Date`, `Yes or no`, `Choice`).
enum CustomFieldType {
  text,
  number,
  date,
  yesNo,
  choice,
}

/// Auto-lock timeout duration options (`Immediately`, `1 minute`, `5 minutes`).
enum AppLockTimeout {
  immediately,
  oneMinute,
  fiveMinutes,
}

/// Verification step indicator during backup restore.
enum BackupCheckStatus {
  waiting,
  passed,
  failed,
}

/// Notification category preferences (`lib/features/settings/notifications_settings_screen.dart`).
@immutable
class NotificationPreferences {
  const NotificationPreferences({
    this.remindersEnabled = true,
    this.siteVisitsEnabled = true,
    this.overdueSummaryEnabled = false,
    this.brokerageWeeklyEnabled = true,
  });

  final bool remindersEnabled;
  final bool siteVisitsEnabled;
  final bool overdueSummaryEnabled;
  final bool brokerageWeeklyEnabled;

  NotificationPreferences copyWith({
    bool? remindersEnabled,
    bool? siteVisitsEnabled,
    bool? overdueSummaryEnabled,
    bool? brokerageWeeklyEnabled,
  }) {
    return NotificationPreferences(
      remindersEnabled: remindersEnabled ?? this.remindersEnabled,
      siteVisitsEnabled: siteVisitsEnabled ?? this.siteVisitsEnabled,
      overdueSummaryEnabled:
          overdueSummaryEnabled ?? this.overdueSummaryEnabled,
      brokerageWeeklyEnabled:
          brokerageWeeklyEnabled ?? this.brokerageWeeklyEnabled,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'remindersEnabled': remindersEnabled,
        'siteVisitsEnabled': siteVisitsEnabled,
        'overdueSummaryEnabled': overdueSummaryEnabled,
        'brokerageWeeklyEnabled': brokerageWeeklyEnabled,
      };

  factory NotificationPreferences.fromJson(Map<String, dynamic> json) {
    return NotificationPreferences(
      remindersEnabled: json['remindersEnabled'] as bool? ?? true,
      siteVisitsEnabled: json['siteVisitsEnabled'] as bool? ?? true,
      overdueSummaryEnabled: json['overdueSummaryEnabled'] as bool? ?? false,
      brokerageWeeklyEnabled: json['brokerageWeeklyEnabled'] as bool? ?? true,
    );
  }
}

/// Business branding settings rendered onto exported PDFs (`MASTER_SPEC.md` §14/§19).
@immutable
class PdfBrandingSettings {
  const PdfBrandingSettings({
    this.businessName = 'Karthik Raman Properties',
    this.tagline = 'Land and homes in Coimbatore and Erode',
    this.phone = '98400 12345',
    this.logoPath,
    this.showMyHomeMark = true,
  });

  final String businessName;
  final String tagline;
  final String phone;
  final String? logoPath;
  final bool showMyHomeMark;

  PdfBrandingSettings copyWith({
    String? businessName,
    String? tagline,
    String? phone,
    String? logoPath,
    bool clearLogoPath = false,
    bool? showMyHomeMark,
  }) {
    return PdfBrandingSettings(
      businessName: businessName ?? this.businessName,
      tagline: tagline ?? this.tagline,
      phone: phone ?? this.phone,
      logoPath: clearLogoPath ? null : (logoPath ?? this.logoPath),
      showMyHomeMark: showMyHomeMark ?? this.showMyHomeMark,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'businessName': businessName,
        'tagline': tagline,
        'phone': phone,
        'logoPath': logoPath,
        'showMyHomeMark': showMyHomeMark,
      };

  factory PdfBrandingSettings.fromJson(Map<String, dynamic> json) {
    return PdfBrandingSettings(
      businessName:
          json['businessName'] as String? ?? 'Karthik Raman Properties',
      tagline: json['tagline'] as String? ?? '',
      phone: json['phone'] as String? ?? '98400 12345',
      logoPath: json['logoPath'] as String?,
      showMyHomeMark: json['showMyHomeMark'] as bool? ?? true,
    );
  }
}

/// Field schema attached to a [CustomCategoryDefinition].
@immutable
class CustomFieldDefinition {
  const CustomFieldDefinition({
    required this.id,
    required this.name,
    this.type = CustomFieldType.text,
    this.required = false,
  });

  final String id;
  final String name;
  final CustomFieldType type;
  final bool required;

  CustomFieldDefinition copyWith({
    String? id,
    String? name,
    CustomFieldType? type,
    bool? required,
  }) {
    return CustomFieldDefinition(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      required: required ?? this.required,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'name': name,
        'type': type.name,
        'required': required,
      };

  factory CustomFieldDefinition.fromJson(Map<String, dynamic> json) {
    return CustomFieldDefinition(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      type: CustomFieldType.values.firstWhere(
        (t) => t.name == json['type'],
        orElse: () => CustomFieldType.text,
      ),
      required: json['required'] as bool? ?? false,
    );
  }
}

/// User-defined property category & field list (min 1, max 12 fields).
@immutable
class CustomCategoryDefinition {
  const CustomCategoryDefinition({
    required this.id,
    required this.name,
    required this.fields,
  });

  static const int minFields = 1;
  static const int maxFields = 12;

  final String id;
  final String name;
  final List<CustomFieldDefinition> fields;

  CustomCategoryDefinition copyWith({
    String? id,
    String? name,
    List<CustomFieldDefinition>? fields,
  }) {
    return CustomCategoryDefinition(
      id: id ?? this.id,
      name: name ?? this.name,
      fields: fields ?? this.fields,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'name': name,
        'fields': fields.map((f) => f.toJson()).toList(),
      };

  factory CustomCategoryDefinition.fromJson(Map<String, dynamic> json) {
    final rawFields = (json['fields'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .map(CustomFieldDefinition.fromJson)
        .toList();
    return CustomCategoryDefinition(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      fields: rawFields,
    );
  }
}

/// Pure validation helper for custom category forms (`MASTER_SPEC.md` & Batch 9).
abstract final class CustomCategoryValidator {
  static String? validateCategoryName(
    String rawName,
    List<CustomCategoryDefinition> existing, {
    String? editingId,
  }) {
    final trimmed = rawName.trim();
    if (trimmed.isEmpty) return 'empty';
    final lower = trimmed.toLowerCase();
    for (final c in existing) {
      if (c.id != editingId && c.name.trim().toLowerCase() == lower) {
        return 'duplicate';
      }
    }
    return null;
  }

  static List<String?> validateFieldNames(List<CustomFieldDefinition> fields) {
    final counts = <String, int>{};
    for (final f in fields) {
      final key = f.name.trim().toLowerCase();
      if (key.isNotEmpty) {
        counts[key] = (counts[key] ?? 0) + 1;
      }
    }
    return fields.map((f) {
      final key = f.name.trim().toLowerCase();
      if (key.isEmpty) return 'empty';
      if ((counts[key] ?? 0) > 1) return 'duplicate';
      return null;
    }).toList();
  }
}

/// App lock configuration (`MASTER_SPEC.md` §19).
@immutable
class AppLockSettings {
  const AppLockSettings({
    this.enabled = false,
    this.pinHash,
    this.pinLength = 4,
    this.fingerprintEnabled = true,
    this.lockAfter = AppLockTimeout.oneMinute,
  });

  final bool enabled;
  final String? pinHash;
  final int pinLength;
  final bool fingerprintEnabled;
  final AppLockTimeout lockAfter;

  AppLockSettings copyWith({
    bool? enabled,
    String? pinHash,
    bool clearPinHash = false,
    int? pinLength,
    bool? fingerprintEnabled,
    AppLockTimeout? lockAfter,
  }) {
    return AppLockSettings(
      enabled: enabled ?? this.enabled,
      pinHash: clearPinHash ? null : (pinHash ?? this.pinHash),
      pinLength: pinLength ?? this.pinLength,
      fingerprintEnabled: fingerprintEnabled ?? this.fingerprintEnabled,
      lockAfter: lockAfter ?? this.lockAfter,
    );
  }
}

/// Storage breakdown displayed on Storage Usage screen (`#storage`).
@immutable
class StorageUsageBreakdown {
  const StorageUsageBreakdown({
    required this.photosMb,
    required this.videosMb,
    required this.documentsMb,
    required this.databaseMb,
    required this.cacheMb,
    required this.freeDeviceGbLabel,
    this.largeVideoCount = 3,
  });

  final int photosMb;
  final int videosMb;
  final int documentsMb;
  final int databaseMb;
  final int cacheMb;
  final String freeDeviceGbLabel;
  final int largeVideoCount;

  int get totalUsedMb => photosMb + videosMb + documentsMb + databaseMb;

  StorageUsageBreakdown copyWith({
    int? photosMb,
    int? videosMb,
    int? documentsMb,
    int? databaseMb,
    int? cacheMb,
    String? freeDeviceGbLabel,
    int? largeVideoCount,
  }) {
    return StorageUsageBreakdown(
      photosMb: photosMb ?? this.photosMb,
      videosMb: videosMb ?? this.videosMb,
      documentsMb: documentsMb ?? this.documentsMb,
      databaseMb: databaseMb ?? this.databaseMb,
      cacheMb: cacheMb ?? this.cacheMb,
      freeDeviceGbLabel: freeDeviceGbLabel ?? this.freeDeviceGbLabel,
      largeVideoCount: largeVideoCount ?? this.largeVideoCount,
    );
  }
}

/// Complete Batch 9 settings state managed by `SettingsController`.
@immutable
class AppSettingsState {
  const AppSettingsState({
    this.agentName = '',
    this.onboardingCompleted = false,
    this.themeMode = ThemeMode.light,
    this.languageCode = 'en',
    this.currencyFormat = AppCurrencyFormat.indianGrouping,
    this.defaultAreaUnit = AreaUnit.cents,
    this.notifications = const NotificationPreferences(),
    this.branding = const PdfBrandingSettings(),
    this.customCategories = const <CustomCategoryDefinition>[],
    this.appLock = const AppLockSettings(),
    this.storage = const StorageUsageBreakdown(
      photosMb: 248,
      videosMb: 121,
      documentsMb: 29,
      databaseMb: 14,
      cacheMb: 38,
      freeDeviceGbLabel: '4.2 GB',
    ),
    this.lastBackupUtc,
    this.lastBackupSizeMb = 412,
    this.backupIncludeMedia = true,
  });

  final String agentName;
  final bool onboardingCompleted;
  final ThemeMode themeMode;
  final String languageCode;
  final AppCurrencyFormat currencyFormat;
  final AreaUnit defaultAreaUnit;
  final NotificationPreferences notifications;
  final PdfBrandingSettings branding;
  final List<CustomCategoryDefinition> customCategories;
  final AppLockSettings appLock;
  final StorageUsageBreakdown storage;
  final DateTime? lastBackupUtc;
  final int lastBackupSizeMb;
  final bool backupIncludeMedia;

  AppSettingsState copyWith({
    String? agentName,
    bool? onboardingCompleted,
    ThemeMode? themeMode,
    String? languageCode,
    AppCurrencyFormat? currencyFormat,
    AreaUnit? defaultAreaUnit,
    NotificationPreferences? notifications,
    PdfBrandingSettings? branding,
    List<CustomCategoryDefinition>? customCategories,
    AppLockSettings? appLock,
    StorageUsageBreakdown? storage,
    DateTime? lastBackupUtc,
    int? lastBackupSizeMb,
    bool? backupIncludeMedia,
  }) {
    return AppSettingsState(
      agentName: agentName ?? this.agentName,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
      themeMode: themeMode ?? this.themeMode,
      languageCode: languageCode ?? this.languageCode,
      currencyFormat: currencyFormat ?? this.currencyFormat,
      defaultAreaUnit: defaultAreaUnit ?? this.defaultAreaUnit,
      notifications: notifications ?? this.notifications,
      branding: branding ?? this.branding,
      customCategories: customCategories ?? this.customCategories,
      appLock: appLock ?? this.appLock,
      storage: storage ?? this.storage,
      lastBackupUtc: lastBackupUtc ?? this.lastBackupUtc,
      lastBackupSizeMb: lastBackupSizeMb ?? this.lastBackupSizeMb,
      backupIncludeMedia: backupIncludeMedia ?? this.backupIncludeMedia,
    );
  }
}
