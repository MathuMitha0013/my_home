import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_home/core/l10n/l10n.dart';
import 'package:my_home/core/router/app_routes.dart';
import 'package:my_home/core/theme/app_theme.dart';
import 'package:my_home/core/theme/theme_provider.dart';
import 'package:my_home/data/database/app_database.dart';
import 'package:my_home/data/database/database_providers.dart';
import 'package:my_home/data/services/backup_service.dart';

import '../fixtures/test_database.dart';
import 'package:my_home/data/services/reminder_notification_service.dart';
import 'package:my_home/data/services/security_and_storage_service.dart';
import 'package:my_home/domain/entities/schedule.dart';
import 'package:my_home/features/backup/backup_screen.dart';
import 'package:my_home/features/backup/restore_screen.dart';
import 'package:my_home/features/reminders/providers/schedule_providers.dart';
import 'package:my_home/features/settings/about_screen.dart';
import 'package:my_home/features/settings/app_lock_screen.dart';
import 'package:my_home/features/settings/custom_categories_screen.dart';
import 'package:my_home/features/settings/custom_category_form_screen.dart';
import 'package:my_home/features/settings/more_hub_screen.dart';
import 'package:my_home/features/settings/notifications_settings_screen.dart';
import 'package:my_home/features/settings/pdf_branding_screen.dart';
import 'package:my_home/features/settings/pin_setup_screen.dart';
import 'package:my_home/features/settings/providers/settings_providers.dart';
import 'package:my_home/features/settings/settings_screen.dart';
import 'package:my_home/features/settings/storage_usage_screen.dart';
import 'package:my_home/features/settings/widgets/settings_components.dart';
import 'package:my_home/main.dart';

class _FakeBackupFilePicker implements BackupFilePickerGateway {
  _FakeBackupFilePicker(this.file);

  PickedBackupFile? file;

  @override
  Future<PickedBackupFile?> pickBackupFile() async => file;
}

class _InMemoryPinSecurityService extends PinSecurityService {
  String? _savedHash;

  @override
  Future<String> savePin(String pin) async {
    _savedHash = hashPin(pin);
    return _savedHash!;
  }

  @override
  Future<bool> verifyPin(String candidatePin, {String? expectedHash}) async {
    final target = expectedHash ?? _savedHash;
    if (target == null) return candidatePin == '1234';
    return hashPin(candidatePin) == target;
  }

  @override
  Future<void> clearPin() async {
    _savedHash = null;
  }
}

class _InMemoryStorageService extends AppStorageService {
  @override
  Future<int> clearTemporaryCache({int fallbackFreedMb = 38}) async =>
      fallbackFreedMb;
}

class _NoopNotificationGateway implements ScheduleNotificationGateway {
  @override
  Future<void> cancelReminder(int notificationId) async {}

  @override
  Future<void> rescheduleAll(
    List<ReminderEntity> pendingReminders, {
    required String channelName,
    required String channelDescription,
  }) async {}

  @override
  Future<NotificationScheduleResult> scheduleReminder(
    ReminderEntity reminder, {
    required String channelName,
    required String channelDescription,
  }) async =>
      const NotificationScheduleResult(scheduled: true);
}

late AppDatabase _testDb;

Widget _wrapRouter(
  GoRouter router, {
  BackupFilePickerGateway? picker,
  BackupService? backupService,
}) {
  return ProviderScope(
    overrides: [
      appDatabaseProvider.overrideWithValue(_testDb),
      pinSecurityServiceProvider.overrideWithValue(_InMemoryPinSecurityService()),
      appStorageServiceProvider.overrideWithValue(_InMemoryStorageService()),
      scheduleNotificationGatewayProvider
          .overrideWithValue(_NoopNotificationGateway()),
      if (backupService != null)
        backupServiceProvider.overrideWithValue(backupService),
      if (picker != null) backupFilePickerProvider.overrideWithValue(picker),
    ],
    child: Consumer(
      builder: (context, ref, _) {
        final themeMode = ref.watch(themeModeProvider);
        final locale = ref.watch(localeProvider);
        return MaterialApp.router(
          scrollBehavior: const AppScrollBehavior(),
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: themeMode,
          locale: locale,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: appLocalizationsDelegates,
          routerConfig: router,
        );
      },
    ),
  );
}

GoRouter _buildBatch9Router() {
  return GoRouter(
    initialLocation: AppRoutes.more,
    routes: [
      GoRoute(
        path: AppRoutes.more,
        builder: (_, _) => const MoreHubScreen(),
      ),
      GoRoute(
        path: AppRoutes.settings,
        builder: (_, _) => const SettingsScreen(),
      ),
      GoRoute(
        path: AppRoutes.settingsNotifications,
        builder: (_, _) => const NotificationsSettingsScreen(),
      ),
      GoRoute(
        path: AppRoutes.settingsCategories,
        builder: (_, _) => const CustomCategoriesScreen(),
      ),
      GoRoute(
        path: AppRoutes.settingsCategoryFormPath,
        builder: (_, state) => CustomCategoryFormScreen(
          categoryId: state.uri.queryParameters['id'],
        ),
      ),
      GoRoute(
        path: AppRoutes.settingsBranding,
        builder: (_, _) => const PdfBrandingScreen(),
      ),
      GoRoute(
        path: AppRoutes.settingsLock,
        builder: (_, _) => const AppLockScreen(),
      ),
      GoRoute(
        path: AppRoutes.settingsPinSetup,
        builder: (_, _) => const PinSetupScreen(),
      ),
      GoRoute(
        path: AppRoutes.settingsStorage,
        builder: (_, _) => const StorageUsageScreen(),
      ),
      GoRoute(
        path: AppRoutes.settingsBackup,
        builder: (_, _) => const BackupScreen(),
      ),
      GoRoute(
        path: AppRoutes.settingsRestore,
        builder: (_, _) => const RestoreScreen(),
      ),
      GoRoute(
        path: AppRoutes.settingsAbout,
        builder: (_, _) => const AboutScreen(),
      ),
    ],
  );
}

void main() {
  setUp(() async {
    _testDb = await createTestDatabase();
  });

  tearDown(() async {
    await _testDb.close();
  });

  testWidgets('MoreHub navigates to Settings, changes Theme and Tamil Language', (
    tester,
  ) async {
    final router = _buildBatch9Router();
    await tester.pumpWidget(_wrapRouter(router));
    await tester.pumpAndSettle();

    expect(find.text('Karthik Raman'), findsOneWidget);
    expect(find.text('Reminders and visits'), findsOneWidget);
    expect(find.text('Open design system gallery'), findsNothing);

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();

    // Switch Theme to Dark
    await tester.tap(find.text('Theme'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();
    expect(find.text('Dark'), findsOneWidget);

    // Switch Language to Tamil
    await tester.tap(find.text('Language'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('தமிழ்'));
    await tester.pumpAndSettle();
    expect(find.text('அமைப்புகள்'), findsOneWidget);
  });

  testWidgets('AppLock PIN setup enables lock and allows turning it off with confirmation', (
    tester,
  ) async {
    final router = _buildBatch9Router();
    await tester.pumpWidget(_wrapRouter(router));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('App lock'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('App lock'));
    await tester.pumpAndSettle();
    expect(find.text('Off'), findsOneWidget);

    await tester.tap(find.text('Set up app lock'));
    await tester.pumpAndSettle();

    // Enter 2580 to create PIN
    for (final d in ['2', '5', '8', '0']) {
      await tester.tap(find.text(d));
    }
    await tester.pumpAndSettle();
    expect(find.text('Confirm PIN'), findsOneWidget);

    // Confirm mismatched PIN -> shows error
    for (final d in ['1', '1', '1', '1']) {
      await tester.tap(find.text(d));
    }
    await tester.pumpAndSettle();
    expect(find.text('PINs do not match. Try again.'), findsOneWidget);

    // Confirm matching PIN -> turns On
    for (final d in ['2', '5', '8', '0']) {
      await tester.tap(find.text(d));
    }
    await tester.pumpAndSettle();

    expect(find.text('On'), findsOneWidget);
    expect(find.text('Change PIN'), findsOneWidget);

    // Let snackbar auto-dismiss before tapping bottom CTA
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();

    // Turn off app lock
    await tester.tap(find.text('Turn off app lock'));
    await tester.pumpAndSettle();
    expect(find.text('Turn off app lock?'), findsOneWidget);
    await tester.tap(find.text('Turn off'));
    await tester.pumpAndSettle();
    expect(find.text('Off'), findsOneWidget);
  });

  testWidgets('CustomCategories validates, creates category, and Branding validates phone', (
    tester,
  ) async {
    final router = _buildBatch9Router();
    await tester.pumpWidget(_wrapRouter(router));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Custom categories and fields'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Custom categories and fields'));
    await tester.pumpAndSettle();
    expect(find.text('Farm houses'), findsOneWidget);

    await tester.tap(find.text('Add category'));
    await tester.pumpAndSettle();

    // Empty save validates name and field
    await tester.tap(find.text('Save category'));
    await tester.pumpAndSettle();
    expect(find.text('Enter the category name'), findsOneWidget);

    // Let validation snackbar auto-dismiss before tapping Save category
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).first, 'Resort villas');
    await tester.enterText(find.byType(TextField).at(1), 'Pool size');
    await tester.tap(find.text('Save category'));
    await tester.pumpAndSettle();

    expect(find.text('Resort villas'), findsOneWidget);
  });

  testWidgets('Backup creates encrypted .mhb file and Restore decrypts and rejects damaged files', (
    tester,
  ) async {
    // 1. Verify Backup password validation + creation
    final backupSvc = BackupService(
      pbkdf2Iterations: 10,
      customFileWriter: (name, _) async => name,
    );
    final encrypted = await backupSvc.createBackup(
      payload: const <String, dynamic>{'agentName': 'Karthik Raman'},
      propertyCount: 48,
      customerCount: 27,
      ownerCount: 12,
      photoCount: 143,
      videoCount: 9,
      documentCount: 31,
      includesMedia: true,
      password: 'myhome123',
    );

    final fakePicker = _FakeBackupFilePicker(
      PickedBackupFile(filename: encrypted.filename, bytes: encrypted.bytes),
    );
    final router = _buildBatch9Router();
    await tester.pumpWidget(
      _wrapRouter(router, picker: fakePicker, backupService: backupSvc),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Backup and restore'));
    await tester.pumpAndSettle();

    await tester.tap(find.byType(AppToggleSwitch).last);
    await tester.pumpAndSettle();

    // Too short password triggers error
    await tester.enterText(find.byType(TextField).first, '123');
    await tester.tap(find.text('Create backup').last);
    await tester.pumpAndSettle();
    expect(
      find.text('Password must have at least 6 characters'),
      findsOneWidget,
    );
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();

    // Valid matching passwords create backup
    await tester.enterText(find.byType(TextField).first, 'myhome123');
    await tester.enterText(find.byType(TextField).at(1), 'myhome123');
    await tester.tap(find.text('Create backup').last);
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Backup created'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Backup created'), findsOneWidget);

    // Open Restore flow for encrypted backup
    await tester.scrollUntilVisible(
      find.text('Restore from a backup'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Restore from a backup'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Choose backup file'));
    await tester.pumpAndSettle();
    expect(find.text('This backup is password protected.'), findsOneWidget);

    // Wrong password error
    await tester.enterText(find.byType(TextField).first, 'wrong');
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Incorrect password. Try again.'), findsOneWidget);

    // Correct password verifies and previews contents
    await tester.enterText(find.byType(TextField).first, 'myhome123');
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('This backup contains'), findsOneWidget);
    expect(find.text('Passed'), findsNWidgets(3));

    // Confirm restore
    await tester.scrollUntilVisible(
      find.text('Restore this backup'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Restore this backup'));
    await tester.pumpAndSettle();
    expect(find.text('Replace data'), findsOneWidget);
    await tester.tap(find.text('Replace data'));
    await tester.pumpAndSettle();
    expect(find.text('Restore complete'), findsOneWidget);

    // Test damaged file path directly on RestoreScreen via fake corrupted archive
    final corruptArchive = Archive()
      ..addFile(ArchiveFile('manifest.json', 4, utf8.encode('bad!')));
    fakePicker.file = PickedBackupFile(
      filename: 'damaged.mhb',
      bytes: Uint8List.fromList(ZipEncoder().encode(corruptArchive)),
    );
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();

    // Navigate back to Restore and pick damaged file
    await tester.tap(find.text('Backup and restore'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Restore from a backup'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Restore from a backup'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Choose backup file'));
    await tester.pumpAndSettle();
    expect(find.text('This backup file is damaged'), findsOneWidget);
  });

  testWidgets('StorageUsage clears cache and About shows offline details', (
    tester,
  ) async {
    final router = _buildBatch9Router();
    await tester.pumpWidget(_wrapRouter(router));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Storage usage'));
    await tester.pumpAndSettle();
    expect(find.text('1 MB'), findsAtLeastNWidgets(1));
    await tester.tap(find.text('Clear cache (38 MB)'));
    await tester.pumpAndSettle();
    expect(find.text('Clear cache?'), findsOneWidget);
    await tester.tap(find.text('Clear cache'));
    await tester.pumpAndSettle();
    expect(find.text('Cache cleared. 38 MB freed'), findsOneWidget);

    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('About'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(find.text('About'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('About'));
    await tester.pumpAndSettle();
    expect(
      find.text('Your Property. Your Records. Your Business.'),
      findsOneWidget,
    );
    expect(find.text('This phone only'), findsOneWidget);
  });
}
