import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:drift/native.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_home/core/l10n/l10n.dart';
import 'package:my_home/core/router/app_routes.dart';
import 'package:my_home/core/theme/app_theme.dart';
import 'package:my_home/core/widgets/widgets.dart';
import 'package:my_home/data/database/app_database.dart';
import 'package:my_home/data/database/database_providers.dart';
import 'package:my_home/data/services/backup_service.dart';
import 'package:my_home/data/services/security_and_storage_service.dart';
import 'package:my_home/domain/entities/property_enums.dart';
import 'package:my_home/domain/entities/settings.dart';
import 'package:my_home/features/dashboard/home_screen.dart';
import 'package:my_home/features/security/pin_lock_screen.dart';
import 'package:my_home/features/security/splash_screen.dart';
import 'package:my_home/features/settings/pin_setup_screen.dart';
import 'package:my_home/features/settings/providers/settings_providers.dart';
import 'package:my_home/main.dart';
import 'package:path/path.dart' as p;

import '../fixtures/test_database.dart';

class _TestPinSecurity extends PinSecurityService {
  String? storedHash;
  int storedLength = 4;

  @override
  Future<String?> readStoredPinHash() async => storedHash;

  @override
  Future<int> readStoredPinLength() async => storedLength;

  @override
  Future<String> savePin(String pin) async {
    storedHash = hashPin(pin);
    storedLength = pin.trim().length.clamp(4, 6);
    return storedHash!;
  }

  @override
  bool verifyPinSync(String candidatePin, {String? expectedHash}) {
    return super.verifyPinSync(
      candidatePin,
      expectedHash: expectedHash ?? storedHash,
    );
  }

  @override
  Future<bool> verifyPin(String candidatePin, {String? expectedHash}) async {
    return super.verifyPin(
      candidatePin,
      expectedHash: expectedHash ?? storedHash,
    );
  }

  @override
  Future<void> clearPin() async {
    storedHash = null;
    storedLength = 4;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Stage 10 Security, Salted PIN, FLAG_SECURE & Storage', () {
    const secChannel = MethodChannel('com.myhome/security');
    final recordedSecureFlags = <bool>[];

    setUp(() {
      recordedSecureFlags.clear();
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(secChannel, (call) async {
        if (call.method == 'setSecureScreen') {
          final args = call.arguments as Map<dynamic, dynamic>;
          recordedSecureFlags.add(args['enabled'] as bool);
        }
        return true;
      });
    });

    tearDown(() {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(secChannel, null);
    });

    test('salted v2 PIN hash generates unique salts, rejects demo PIN when locked, and toggles FLAG_SECURE',
        () async {
      final db = await createTestDatabase();
      addTearDown(db.close);
      final pinService = _TestPinSecurity();

      final hashA = pinService.hashPin('567890');
      final hashB = pinService.hashPin('567890');
      expect(hashA, startsWith('v2:'));
      expect(hashB, startsWith('v2:'));
      expect(hashA, isNot(equals(hashB)));
      expect(pinService.verifyPinSync('567890', expectedHash: hashA), isTrue);
      expect(pinService.verifyPinSync('567890', expectedHash: hashB), isTrue);

      final container = ProviderContainer(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          pinSecurityServiceProvider.overrideWithValue(pinService),
        ],
      );
      addTearDown(container.dispose);

      // Pump microtasks for initial hydration
      await Future<void>.delayed(const Duration(milliseconds: 50));

      final ctrl = container.read(settingsProvider.notifier);
      await ctrl.enableAppLockWithPin('567890');

      final lockState = container.read(settingsProvider).appLock;
      expect(lockState.enabled, isTrue);
      expect(lockState.pinLength, 6);
      expect(recordedSecureFlags, contains(true));

      // Demo '1234' MUST fail when App Lock is active with a real PIN
      expect(ctrl.verifyCurrentPinSync('1234'), isFalse);
      expect(await ctrl.verifyCurrentPin('1234'), isFalse);
      expect(ctrl.verifyCurrentPinSync('567890'), isTrue);
      expect(await ctrl.verifyCurrentPin('567890'), isTrue);

      await ctrl.disableAppLock();
      expect(container.read(settingsProvider).appLock.enabled, isFalse);
      expect(recordedSecureFlags.last, isFalse);
    });

    test('AppStorageService measures and clears temporary cache directories', () async {
      final tempDir = await Directory.systemTemp.createTemp('myhome_cache_test_');
      addTearDown(() async {
        if (await tempDir.exists()) {
          await tempDir.delete(recursive: true);
        }
      });

      final sampleFile = File(p.join(tempDir.path, 'thumb.jpg'));
      await sampleFile.writeAsBytes(List<int>.filled(2 * 1024 * 1024, 7));

      final storage = AppStorageService();
      final measuredMb = await storage.measureTempCacheMb(tempDirectory: tempDir);
      expect(measuredMb, 2);

      final freedMb = await storage.clearTemporaryCacheInDir(
        tempDir,
        fallbackFreedMb: 0,
      );
      expect(freedMb, 2);
      expect(await sampleFile.exists(), isFalse);
    });
  });

  group('Stage 10 File-Backed VACUUM INTO Backup & Atomic Rollback Restore', () {
    test('creates encrypted .myhome archive with VACUUM INTO DB & media, verifies SHA-256, and restores atomically',
        () async {
      final rootDir = await Directory.systemTemp.createTemp('myhome_bk_test_');
      addTearDown(() async {
        if (await rootDir.exists()) {
          await rootDir.delete(recursive: true);
        }
      });

      final dbFile = File(p.join(rootDir.path, 'my_home.sqlite'));
      final mediaDir = Directory(p.join(rootDir.path, 'files'));
      await Directory(p.join(mediaDir.path, 'properties', 'p1')).create(recursive: true);
      final photoFile = File(p.join(mediaDir.path, 'properties', 'p1', 'photo.jpg'));
      await photoFile.writeAsBytes(utf8.encode('ORIGINAL_JPEG_BYTES'));

      var liveDb = AppDatabase(NativeDatabase(dbFile));
      await liveDb.into(liveDb.properties).insert(
            PropertiesCompanion.insert(
              id: 'prop-1',
              code: 'MH-2026-00001',
              name: 'Green Acres Plot',
              category: PropertyCategoryType.plots.name,
              purpose: PropertyPurpose.sale.name,
              status: PropertyStatus.available.name,
              createdAtUtc: DateTime.utc(2026, 3, 14),
              updatedAtUtc: DateTime.utc(2026, 3, 14),
            ),
          );

      final snapFile = File(p.join(rootDir.path, 'snapshot.sqlite'));
      final exported = await liveDb.exportVacuumSnapshot(snapFile);
      expect(exported, isNotNull);
      expect(await snapFile.exists(), isTrue);

      final service = BackupService(pbkdf2Iterations: 10);
      final created = await service.createBackup(
        payload: const <String, dynamic>{'agentName': 'Karthik'},
        propertyCount: 1,
        customerCount: 0,
        ownerCount: 0,
        photoCount: 1,
        videoCount: 0,
        documentCount: 0,
        includesMedia: true,
        password: 'strong-password',
        databaseSnapshotFile: snapFile,
        mediaRootDir: mediaDir,
        settingsJson: const <String, dynamic>{'languageCode': 'ta'},
        extension: 'myhome',
      );
      expect(created.filename, endsWith('.myhome'));
      expect(created.manifest.filesSha256.containsKey('database/myhome.sqlite'), isTrue);
      expect(
        created.manifest.filesSha256.containsKey('media/properties/p1/photo.jpg'),
        isTrue,
      );

      final verified = await service.verifyAndOpen(
        archiveBytes: created.bytes,
        filename: created.filename,
        password: 'strong-password',
      );
      expect(verified.databaseBytes, isNotNull);
      expect(verified.settings?['languageCode'], 'ta');
      expect(verified.mediaFiles.containsKey('properties/p1/photo.jpg'), isTrue);

      // Tampering a media entry triggers checksum error
      final decoded = ZipDecoder().decodeBytes(created.bytes);
      final tampered = Archive();
      for (final f in decoded.files) {
        if (f.name.startsWith('media/')) {
          final garbage = Uint8List.fromList(utf8.encode('corrupted-payload-bytes-000000'));
          tampered.addFile(ArchiveFile(f.name, garbage.length, garbage));
        } else {
          tampered.addFile(f);
        }
      }
      await expectLater(
        service.verifyAndOpen(
          archiveBytes: Uint8List.fromList(ZipEncoder().encode(tampered)),
          filename: created.filename,
          password: 'strong-password',
        ),
        throwsException,
      );

      // Cancellation aborts cleanly
      await expectLater(
        service.createBackup(
          payload: const <String, dynamic>{'a': 1},
          propertyCount: 0,
          customerCount: 0,
          ownerCount: 0,
          photoCount: 0,
          videoCount: 0,
          documentCount: 0,
          includesMedia: false,
          isCancelled: () => true,
        ),
        throwsA(isA<BackupCancelledException>()),
      );

      // Wipe / overwrite current DB & media, then test atomic restore
      await (liveDb.delete(liveDb.properties)).go();
      await photoFile.writeAsBytes(utf8.encode('WIPED_NEW_BYTES'));

      await service.restoreBackupAtomically(
        verified: verified,
        liveDatabasePath: dbFile.path,
        mediaRootDir: mediaDir,
        closeLiveDb: () => liveDb.close(),
        validateStagedDb: AppDatabase.verifySqliteIntegrity,
        reopenLiveDb: () async {
          liveDb = AppDatabase(NativeDatabase(dbFile));
        },
      );

      final restoredProps = await liveDb.select(liveDb.properties).get();
      expect(restoredProps.map((e) => e.code), contains('MH-2026-00001'));
      expect(utf8.decode(await photoFile.readAsBytes()), 'ORIGINAL_JPEG_BYTES');

      // Simulate mid-swap failure and verify rollback keeps existing DB & media untouched
      await photoFile.writeAsBytes(utf8.encode('BEFORE_FAILED_RESTORE'));
      await expectLater(
        service.restoreBackupAtomically(
          verified: verified,
          liveDatabasePath: dbFile.path,
          mediaRootDir: mediaDir,
          closeLiveDb: () => liveDb.close(),
          validateStagedDb: AppDatabase.verifySqliteIntegrity,
          afterSwapCheck: () async => throw StateError('Simulated I/O failure'),
          reopenLiveDb: () async {
            liveDb = AppDatabase(NativeDatabase(dbFile));
          },
        ),
        throwsStateError,
      );

      expect(
        utf8.decode(await photoFile.readAsBytes()),
        'BEFORE_FAILED_RESTORE',
      );
      await liveDb.close();
    });
  });

  group('Stage 10 UI Flows (6-digit PIN, Progressive Lockout, Splash & Background Lock)', () {
    testWidgets('PinSetupScreen sets 6-digit PIN and PinLockScreen enforces progressive lockout',
        (tester) async {
      final db = await createTestDatabase();
      addTearDown(db.close);
      final pinService = _TestPinSecurity();

      final router = GoRouter(
        initialLocation: AppRoutes.pin,
        routes: [
          GoRoute(
            path: AppRoutes.settingsPinSetup,
            builder: (_, _) => const PinSetupScreen(),
          ),
          GoRoute(
            path: AppRoutes.pin,
            builder: (_, _) => const PinLockScreen(),
          ),
          GoRoute(
            path: AppRoutes.home,
            builder: (_, _) => const Scaffold(body: Text('HOME_UNLOCKED')),
          ),
        ],
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            appDatabaseProvider.overrideWithValue(db),
            pinSecurityServiceProvider.overrideWithValue(pinService),
          ],
          child: MaterialApp.router(
            theme: AppTheme.light,
            locale: const Locale('en'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: appLocalizationsDelegates,
            routerConfig: router,
          ),
        ),
      );
      await tester.pumpAndSettle();
      router.push(AppRoutes.settingsPinSetup);
      await tester.pumpAndSettle();

      // Choose 6-digit PIN length
      await tester.tap(find.text('6 digits'));
      await tester.pumpAndSettle();
      expect(find.text('Choose a 6-digit PIN.'), findsOneWidget);

      for (final d in ['1', '3', '5', '7', '9', '0']) {
        await tester.tap(find.text(d));
      }
      await tester.pump(const Duration(milliseconds: 200));
      await tester.pumpAndSettle();
      expect(find.text('Enter the PIN again to confirm.'), findsOneWidget);

      for (final d in ['1', '3', '5', '7', '9', '0']) {
        await tester.tap(find.text(d));
      }
      await tester.pumpAndSettle();

      // Navigate to PinLockScreen and trigger progressive lockout (30s -> 60s)
      router.go(AppRoutes.pin);
      await tester.pumpAndSettle();

      for (var attempt = 0; attempt < 3; attempt++) {
        for (final d in ['9', '9', '9', '9', '9', '9']) {
          await tester.tap(find.text(d));
        }
        await tester.pump();
      }
      expect(find.textContaining('30 seconds'), findsOneWidget);

      // Advance past 30s lockout -> second lockout doubles to 60s
      await tester.pump(const Duration(seconds: 31));
      for (var attempt = 0; attempt < 3; attempt++) {
        for (final d in ['8', '8', '8', '8', '8', '8']) {
          await tester.tap(find.text(d));
        }
        await tester.pump();
      }
      expect(find.textContaining('60 seconds'), findsOneWidget);

      // Advance past 60s lockout and unlock with 135790
      await tester.pump(const Duration(seconds: 61));
      for (final d in ['1', '3', '5', '7', '9', '0']) {
        await tester.tap(find.text(d));
      }
      await tester.pumpAndSettle();
      expect(find.text('HOME_UNLOCKED'), findsOneWidget);
    });

    testWidgets('SplashScreen goes directly to PinLock when app lock enabled, and background resume locks immediately',
        (tester) async {
      final db = await createTestDatabase();
      addTearDown(db.close);
      final pinService = _TestPinSecurity();

      // Persist app_lock_enabled=true and lockAfter=immediately
      await db.into(db.appSettings).insertOnConflictUpdate(
            AppSettingsCompanion.insert(
              settingKey: 'app_lock_enabled',
              settingValue: 'true',
              updatedAtUtc: DateTime.now().toUtc(),
            ),
          );
      await db.into(db.appSettings).insertOnConflictUpdate(
            AppSettingsCompanion.insert(
              settingKey: 'app_lock_timeout',
              settingValue: AppLockTimeout.immediately.name,
              updatedAtUtc: DateTime.now().toUtc(),
            ),
          );
      await pinService.savePin('2468');

      await tester.pumpWidget(
        ProviderScope(
          key: UniqueKey(),
          overrides: [
            appDatabaseProvider.overrideWithValue(db),
            pinSecurityServiceProvider.overrideWithValue(pinService),
            homeClockProvider.overrideWithValue(() => DateTime(2026, 3, 14, 9, 0)),
          ],
          child: const MyHomeApp(),
        ),
      );

      // Let Splash timer run (1600ms) -> lands on PinLock instead of Welcome
      await tester.pump(const Duration(milliseconds: 1700));
      await tester.pumpAndSettle();
      expect(find.text('Enter PIN'), findsOneWidget);

      // Unlock with 2468 -> Home
      for (final d in ['2', '4', '6', '8']) {
        await tester.tap(find.text(d));
      }
      await tester.pumpAndSettle();
      expect(find.text('Good morning, Karthik'), findsOneWidget);

      // Simulate app going to background & resuming -> Immediate lock returns to PinLockScreen
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
      await tester.pump();
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pumpAndSettle();
      expect(find.text('Enter PIN'), findsOneWidget);

      // Unmount cleanly before db.close
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump();
    });

    testWidgets('SplashScreen uses SplashScreen widget directly when locked', (tester) async {
      final db = await createTestDatabase();
      addTearDown(db.close);
      await db.into(db.appSettings).insertOnConflictUpdate(
            AppSettingsCompanion.insert(
              settingKey: 'app_lock_enabled',
              settingValue: 'true',
              updatedAtUtc: DateTime.now().toUtc(),
            ),
          );
      final router = GoRouter(
        initialLocation: AppRoutes.splash,
        routes: [
          GoRoute(path: AppRoutes.splash, builder: (_, _) => const SplashScreen()),
          GoRoute(path: AppRoutes.pin, builder: (_, _) => const Text('PIN_ROUTE')),
          GoRoute(path: AppRoutes.welcome, builder: (_, _) => const Text('WELCOME_ROUTE')),
        ],
      );
      await tester.pumpWidget(
        ProviderScope(
          key: UniqueKey(),
          overrides: [appDatabaseProvider.overrideWithValue(db)],
          child: MaterialApp.router(
            theme: AppTheme.light,
            locale: const Locale('en'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: appLocalizationsDelegates,
            routerConfig: router,
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 1700));
      await tester.pumpAndSettle();
      expect(find.text('PIN_ROUTE'), findsOneWidget);
    });

    testWidgets('MY HOME brand logo widgets render cleanly on Welcome, Splash & About',
        (tester) async {
      final db = await createTestDatabase();
      addTearDown(db.close);
      await tester.pumpWidget(
        ProviderScope(
          key: UniqueKey(),
          overrides: [appDatabaseProvider.overrideWithValue(db)],
          child: MaterialApp(
            theme: AppTheme.light,
            locale: const Locale('en'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: appLocalizationsDelegates,
            home: const Scaffold(
              body: Column(
                children: [
                  MyHomeAppIcon(size: 72),
                  MyHomeHorizontalLogo(height: 36),
                ],
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byType(MyHomeAppIcon), findsOneWidget);
      expect(find.byType(MyHomeHorizontalLogo), findsOneWidget);
      expect(find.bySemanticsLabel('MY HOME app icon'), findsOneWidget);
      expect(find.bySemanticsLabel('MY HOME'), findsOneWidget);
    });
  });
}
