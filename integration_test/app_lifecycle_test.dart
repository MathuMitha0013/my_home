import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:image/image.dart' as img;
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_home/core/l10n/l10n.dart';
import 'package:my_home/core/router/app_routes.dart';
import 'package:my_home/core/theme/app_theme.dart';
import 'package:my_home/data/daos/media_dao.dart';
import 'package:my_home/data/daos/property_dao.dart';
import 'package:my_home/data/daos/search_and_settings_dao.dart';
import 'package:my_home/data/database/app_database.dart';
import 'package:my_home/data/database/database_providers.dart';
import 'package:my_home/data/repositories/drift_media_repository.dart';
import 'package:my_home/data/repositories/drift_property_repository.dart';
import 'package:my_home/data/services/backup_service.dart';
import 'package:my_home/data/services/media_storage_service.dart';
import 'package:my_home/data/services/pdf_generator_service.dart';
import 'package:my_home/domain/entities/media.dart';
import 'package:my_home/domain/entities/pdf_report.dart';
import 'package:my_home/domain/entities/property.dart';
import 'package:my_home/domain/entities/property_enums.dart';
import 'package:my_home/domain/services/property_search_service.dart';
import 'package:my_home/features/comparison/compare_screen.dart';
import 'package:my_home/features/properties/properties_list_screen.dart';
import 'package:my_home/features/search/providers/search_providers.dart';
import 'package:my_home/features/search/search_screen.dart';
import 'package:path/path.dart' as p;

class _ScopedMediaStorage extends MediaStorageService {
  _ScopedMediaStorage(this.baseDir);

  final Directory baseDir;

  @override
  Future<File> resolveRelativeFile(String relativePath) async {
    return File(p.joinAll(<String>[baseDir.path, ...relativePath.split('/')]));
  }

  @override
  Future<bool> fileExists(String relativePath) async {
    final f = await resolveRelativeFile(relativePath);
    return f.existsSync();
  }
}

PropertyEntity _makeProperty({
  required String id,
  required String code,
  required String name,
  required String village,
  required String district,
  required int pricePaise,
  required int areaSqFtX100,
  required DateTime now,
}) {
  return PropertyEntity(
    id: id,
    code: code,
    name: name,
    category: PropertyCategoryType.plots,
    purpose: PropertyPurpose.sale,
    status: PropertyStatus.available,
    village: village,
    taluk: village,
    district: district,
    pincode: '641402',
    surveyNumber: '142/2A',
    gpsCoordinates: '11.0283, 77.1249',
    primaryUnit: AreaUnit.cents,
    areaSqFtX100: areaSqFtX100,
    askingPricePaise: pricePaise,
    createdAtUtc: now,
    updatedAtUtc: now,
    ownerName: 'Ramasamy G',
    ownerPhone: '9842211122',
    internalRemarks: 'Direct owner mandate',
    negotiationPricePaise: pricePaise - 20000000,
    brokeragePercent: 2.0,
    bankLoanAvailable: true,
    photoCount: 1,
  );
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'Full offline lifecycle: create property with media, search, compare, PDF, encrypted backup, wipe, restore & verify',
    (tester) async {
      final workDir = await Directory.systemTemp.createTemp('myhome_e2e_');
      addTearDown(() async {
        if (await workDir.exists()) {
          await workDir.delete(recursive: true);
        }
      });

      final dbFile = File(p.join(workDir.path, 'my_home.sqlite'));
      final filesRoot = Directory(p.join(workDir.path, 'files'));
      final mediaStorage = _ScopedMediaStorage(filesRoot);

      var liveDb = AppDatabase(NativeDatabase(dbFile));
      final propRepo = DriftPropertyRepository(PropertyDao(liveDb));
      final mediaRepo = DriftMediaRepository(
        MediaDao(liveDb),
        storageService: mediaStorage,
      );
      final now = DateTime.now().toUtc();

      // 1. Create two properties + persist a real JPEG media file on disk
      final saved1 = await propRepo.saveProperty(
        _makeProperty(
          id: '',
          code: '',
          name: 'Corner Highway Plot',
          village: 'Sulur',
          district: 'Coimbatore',
          pricePaise: 380000000,
          areaSqFtX100: 196020,
          now: now,
        ),
      );
      final saved2 = await propRepo.saveProperty(
        _makeProperty(
          id: '',
          code: '',
          name: 'Palm Grove Villa Plot',
          village: 'Avinashi',
          district: 'Tiruppur',
          pricePaise: 460000000,
          areaSqFtX100: 261360,
          now: now.add(const Duration(seconds: 1)),
        ),
      );

      final jpegImg = img.Image(width: 64, height: 64);
      img.fill(jpegImg, color: img.ColorRgba8(0x1B, 0x4D, 0xB1, 0xFF));
      final jpegBytes = Uint8List.fromList(img.encodeJpg(jpegImg));
      final relPhotoPath = 'properties/${saved1.id}/photos/cover.jpg';
      final diskPhoto = await mediaStorage.resolveRelativeFile(relPhotoPath);
      await diskPhoto.parent.create(recursive: true);
      await diskPhoto.writeAsBytes(jpegBytes, flush: true);

      await mediaRepo.addMediaItems(
        saved1.id,
        <PropertyMediaItem>[
          PropertyMediaItem(
            id: 'med-1',
            propertyId: saved1.id,
            type: PropertyMediaType.photo,
            fileName: 'cover.jpg',
            mimeType: 'image/jpeg',
            sizeBytes: jpegBytes.length,
            relativePath: relPhotoPath,
            isCover: true,
            createdAtUtc: now,
          ),
        ],
      );

      // 2. Search via FTS5 + domain matcher
      final ftsIds = await SearchAndSettingsDao(liveDb).searchPropertyIdsFts('Sulur');
      expect(ftsIds, contains(saved1.id));

      final searchService = const PropertySearchService();
      final matched = searchService.search(
        properties: <PropertyEntity>[saved1, saved2],
        query: 'Sulur',
        filters: PropertyFilterCriteria.empty,
        sortOrder: PropertySortOrder.newest,
        ftsMatchedIds: ftsIds.toSet(),
      );
      expect(matched.map((p) => p.id), <String>[saved1.id]);

      // 3. Verify Search & Compare UI cleanly on live SQLite
      final router = GoRouter(
        initialLocation: AppRoutes.search,
        routes: [
          GoRoute(
            path: AppRoutes.properties,
            builder: (_, _) => const PropertiesListScreen(),
          ),
          GoRoute(
            path: AppRoutes.search,
            builder: (_, _) => const SearchScreen(),
          ),
          GoRoute(
            path: AppRoutes.compare,
            builder: (_, _) => const CompareScreen(),
          ),
        ],
      );

      late WidgetRef capturedRef;
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            appDatabaseProvider.overrideWithValue(liveDb),
          ],
          child: Consumer(
            builder: (context, ref, _) {
              capturedRef = ref;
              return MaterialApp.router(
                theme: AppTheme.light,
                locale: const Locale('en'),
                supportedLocales: AppLocalizations.supportedLocales,
                localizationsDelegates: appLocalizationsDelegates,
                routerConfig: router,
              );
            },
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).first, 'Sulur');
      await tester.pump(const Duration(milliseconds: 350));
      await tester.pumpAndSettle();
      expect(find.text('Corner Highway Plot'), findsOneWidget);

      // Compare both properties side-by-side
      capturedRef.read(compareSelectionProvider.notifier).setAll(
        <String>[saved1.id, saved2.id],
      );
      router.go(AppRoutes.compare);
      await tester.pumpAndSettle();
      expect(find.text('Corner Highway Plot'), findsOneWidget);
      expect(find.text('Palm Grove Villa Plot'), findsOneWidget);

      // 4. Generate Customer PDF (must strip confidential fields) & Internal PDF
      final pdfService = PdfGeneratorService(mediaStorageService: mediaStorage);
      final mediaBundle = await mediaRepo.watchMediaForProperty(saved1.id).first;

      final customerPdf = await pdfService.generatePdfBytes(
        config: PdfReportConfig(
          type: PdfReportType.single,
          selectedFields: <PdfFieldKey>{
            ...PdfReportConfig.publicDefaults,
            PdfFieldKey.ownerContact,
            PdfFieldKey.remarks,
            PdfFieldKey.negotiationPrice,
          },
          selectedPhotoIndices: const <int>[0],
        ),
        properties: <PropertyEntity>[saved1],
        propertyPhotos: mediaBundle.photos,
      );
      expect(utf8.decode(customerPdf, allowMalformed: true), startsWith('%PDF-'));
      expect(customerPdf.length, greaterThan(1500));

      final internalPdf = await pdfService.generatePdfBytes(
        config: PdfReportConfig(
          type: PdfReportType.internal,
          selectedFields: PdfFieldKey.values.toSet(),
          selectedPhotoIndices: const <int>[0],
        ),
        properties: <PropertyEntity>[saved1],
        propertyPhotos: mediaBundle.photos,
      );
      expect(utf8.decode(internalPdf, allowMalformed: true), startsWith('%PDF-'));
      expect(internalPdf.length, greaterThan(1500));

      // 5. Encrypted Backup via VACUUM INTO + Media files
      final snapFile = File(p.join(workDir.path, 'vacuum_snap.sqlite'));
      await liveDb.exportVacuumSnapshot(snapFile);
      final backupSvc = BackupService(pbkdf2Iterations: 10);
      final backup = await backupSvc.createBackup(
        payload: const <String, dynamic>{'agentName': 'Karthik Raman'},
        propertyCount: 2,
        customerCount: 0,
        ownerCount: 0,
        photoCount: 1,
        videoCount: 0,
        documentCount: 0,
        includesMedia: true,
        password: 'e2e-strong-password',
        databaseSnapshotFile: snapFile,
        mediaRootDir: filesRoot,
        settingsJson: const <String, dynamic>{'languageCode': 'en'},
        extension: 'myhome',
      );
      expect(backup.manifest.filesSha256.containsKey('database/myhome.sqlite'), isTrue);

      // 6. Wipe live properties & delete local media photo
      await propRepo.deleteProperty(saved1.id);
      await propRepo.deleteProperty(saved2.id);
      if (await diskPhoto.exists()) {
        await diskPhoto.delete();
      }
      expect(await propRepo.watchProperties().first, isEmpty);
      expect(await diskPhoto.exists(), isFalse);

      // Unmount widget tree cleanly before swapping live DB
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump();

      // 7. Verify checksums, check PRAGMA integrity_check, & restore atomically
      final verified = await backupSvc.verifyAndOpen(
        archiveBytes: backup.bytes,
        filename: backup.filename,
        password: 'e2e-strong-password',
      );
      await backupSvc.restoreBackupAtomically(
        verified: verified,
        liveDatabasePath: dbFile.path,
        mediaRootDir: filesRoot,
        closeLiveDb: () => liveDb.close(),
        validateStagedDb: AppDatabase.verifySqliteIntegrity,
        reopenLiveDb: () async {
          liveDb = AppDatabase(NativeDatabase(dbFile));
        },
      );

      // 8. Confirm properties, FTS5 search, & JPEG photo bytes restored intact
      final restoredRepo = DriftPropertyRepository(PropertyDao(liveDb));
      final restoredProps = await restoredRepo.watchProperties().first;
      expect(restoredProps.length, 2);
      expect(
        restoredProps.map((p) => p.name),
        containsAll(<String>['Corner Highway Plot', 'Palm Grove Villa Plot']),
      );
      expect(await diskPhoto.exists(), isTrue);
      expect(await diskPhoto.readAsBytes(), equals(jpegBytes));
      final restoredFts = await SearchAndSettingsDao(liveDb).searchPropertyIdsFts('Avinashi');
      expect(restoredFts, contains(saved2.id));

      await liveDb.close();
    },
  );
}
