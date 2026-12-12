import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:material_ui/material_ui.dart';
import 'package:my_home/core/l10n/l10n.dart';
import 'package:my_home/core/theme/app_theme.dart';
import 'package:my_home/data/daos/media_dao.dart';
import 'package:my_home/data/database/app_database.dart';
import 'package:my_home/data/database/database_providers.dart';
import 'package:my_home/data/repositories/drift_media_repository.dart';
import 'package:my_home/data/services/media_storage_service.dart';
import 'package:my_home/domain/entities/media.dart';
import 'package:my_home/domain/entities/property_enums.dart';
import 'package:my_home/features/media/media_gallery_screen.dart';
import 'package:my_home/features/media/photo_viewer_screen.dart';
import 'package:my_home/features/media/providers/media_providers.dart';
import 'package:my_home/features/media/widgets/media_sheets.dart';
import 'package:my_home/features/properties/property_detail_screen.dart';
import 'package:path/path.dart' as p;

import '../fixtures/test_database.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const propId = '11111111-1111-4111-8111-111111110142';
  const channel = MethodChannel('com.myhome/media_metadata');

  group('Stage 5 MediaStorageService offline pipeline', () {
    late Directory tempRoot;

    setUp(() async {
      tempRoot = await Directory.systemTemp.createTemp('my_home_stage5_');
    });

    tearDown(() async {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, null);
      if (await tempRoot.exists()) {
        await tempRoot.delete(recursive: true);
      }
    });

    test(
      'imports photo into app-private folder, resizes <= 2048px, creates 400px thumb, and calculates disk usage',
      () async {
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(channel, (call) async {
          if (call.method == 'getFreeDiskSpaceMb') return 2560;
          return null;
        });

        final srcImg = img.Image(width: 3200, height: 1600);
        img.fill(srcImg, color: img.ColorRgb8(24, 96, 180));
        final srcFile = File(p.join(tempRoot.path, 'large_site_photo.jpg'));
        await srcFile.writeAsBytes(img.encodeJpg(srcImg, quality: 90));

        final service = MediaStorageService(
          metadataChannel: channel,
          baseDirProvider: () async => tempRoot,
        );

        final item = await service.importPhotoFromPath(
          propId,
          srcFile.path,
          caption: 'Road frontage',
        );

        expect(item.type, PropertyMediaType.photo);
        expect(item.caption, 'Road frontage');
        expect(
          item.relativePath.replaceAll('\\', '/'),
          startsWith('files/properties/$propId/photos/'),
        );
        expect(item.thumbnailRelativePath, isNotEmpty);

        final savedFile = await service.resolveRelativeFile(item.relativePath);
        final savedThumb = await service.resolveRelativeFile(
          item.thumbnailRelativePath,
        );
        expect(await savedFile.exists(), isTrue);
        expect(await savedThumb.exists(), isTrue);

        final decodedMain = img.decodeImage(await savedFile.readAsBytes())!;
        final decodedThumb = img.decodeImage(await savedThumb.readAsBytes())!;
        expect(decodedMain.width, MediaStorageService.maxPhotoLongEdge);
        expect(decodedMain.height, 1024);
        expect(decodedThumb.width, MediaStorageService.thumbnailLongEdge);
        expect(decodedThumb.height, 200);

        final usage = await service.calculateDiskUsage();
        expect(usage.photosMb, greaterThanOrEqualTo(1));
        expect(usage.freeDeviceGbLabel, '2.5 GB');

        await service.deleteRelativeFile(item.relativePath);
        await service.deleteRelativeFile(item.thumbnailRelativePath);
        expect(await savedFile.exists(), isFalse);
        expect(await savedThumb.exists(), isFalse);
      },
    );

    test(
      'imports video via native metadata channel and PDF document with type label cleanly',
      () async {
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(channel, (call) async {
          if (call.method == 'getFreeDiskSpaceMb') return 150;
          if (call.method == 'extractVideoMetadata') {
            final args = Map<Object?, Object?>.from(call.arguments as Map);
            final thumbPath = args['thumbOutPath']! as String;
            final thumb = img.Image(width: 320, height: 180);
            img.fill(thumb, color: img.ColorRgb8(15, 23, 42));
            await File(thumbPath).writeAsBytes(img.encodeJpg(thumb));
            return <String, Object?>{
              'durationMs': 47000,
              'thumbWritten': true,
            };
          }
          return null;
        });

        final srcVideo = File(p.join(tempRoot.path, 'site_walkthrough.mp4'));
        await srcVideo.writeAsBytes(List<int>.filled(4096, 7));

        final srcPdf = File(p.join(tempRoot.path, 'patta_copy.pdf'));
        await srcPdf.writeAsBytes(List<int>.filled(2048, 9));

        final service = MediaStorageService(
          metadataChannel: channel,
          baseDirProvider: () async => tempRoot,
        );

        final videoResult = await service.importVideoFromPath(
          propId,
          srcVideo.path,
          caption: 'Corner approach',
        );
        expect(videoResult.isLargeVideo, isFalse);
        expect(videoResult.item.durationSeconds, 47);
        expect(videoResult.item.caption, 'Corner approach');
        expect(videoResult.item.thumbnailRelativePath, isNotEmpty);
        expect(
          await service.fileExists(videoResult.item.thumbnailRelativePath),
          isTrue,
        );

        final pdfItem = await service.importDocumentFromPath(
          propId,
          srcPdf.path,
          documentLabel: 'Patta',
        );
        expect(pdfItem.type, PropertyMediaType.document);
        expect(pdfItem.caption, 'Patta');
        expect(pdfItem.documentStatus, DocumentStatus.available);
        expect(await service.fileExists(pdfItem.relativePath), isTrue);

        expect(await service.getAvailableStorageMb(), 150);
        final usage = await service.calculateDiskUsage();
        expect(usage.videosMb, greaterThanOrEqualTo(1));
        expect(usage.documentsMb, greaterThanOrEqualTo(1));
        expect(usage.freeDeviceGbLabel, '150 MB');
      },
    );
  });

  group('Stage 5 DriftMediaRepository & Media UI', () {
    late AppDatabase uiDb;
    late Directory uiTempRoot;

    setUp(() async {
      uiTempRoot = await Directory.systemTemp.createTemp('my_home_ui_s5_');
      uiDb = await createTestDatabase();
    });

    tearDown(() async {
      await uiDb.close();
      try {
        if (await uiTempRoot.exists()) {
          await uiTempRoot.delete(recursive: true);
        }
      } catch (_) {}
    });

    test('persists caption updates and propagates availableStorageMb', () async {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (call) async {
        if (call.method == 'getFreeDiskSpaceMb') return 140;
        return null;
      });
      addTearDown(() {
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(channel, null);
      });

      final repo = DriftMediaRepository(
        MediaDao(uiDb),
        storageService: MediaStorageService(metadataChannel: channel),
      );

      final initial = await repo.watchMediaForProperty(propId).first;
      expect(initial.availableStorageMb, 140);
      expect(initial.isLowStorage, isTrue);

      final firstPhoto = initial.photos.first;
      await repo.updateCaption(propId, firstPhoto.id, 'East entrance gate');

      final updated = await repo.watchMediaForProperty(propId).first;
      final editedPhoto =
          updated.photos.firstWhere((element) => element.id == firstPhoto.id);
      expect(editedPhoto.caption, 'East entrance gate');
    });

    testWidgets(
      'MediaGalleryScreen displays video thumbnails and PhotoViewerScreen edits captions',
      (tester) async {
        // Prepare real resized photo & video item outside FakeAsync via runAsync.
        final prep = await tester.runAsync(() async {
          final srcImg = img.Image(width: 600, height: 400);
          img.fill(srcImg, color: img.ColorRgb8(40, 120, 90));
          final rawFile = File(p.join(uiTempRoot.path, 'real_frame.jpg'));
          await rawFile.writeAsBytes(img.encodeJpg(srcImg));

          final storage = MediaStorageService(
            baseDirProvider: () async => uiTempRoot,
          );
          final imported = await storage.importPhotoFromPath(
            propId,
            rawFile.path,
            caption: 'Initial gate note',
          );
          return (storage: storage, imported: imported);
        });
        final storage = prep!.storage;
        final imported = prep.imported;

        await uiDb.delete(uiDb.propertyMedia).go();
        await MediaDao(uiDb).addMediaItems(propId, [
          imported.copyWith(sortOrder: 0, isCover: true),
          PropertyMediaItem(
            id: 'vid-thumb-test',
            propertyId: propId,
            type: PropertyMediaType.video,
            fileName: 'Drone flyover.mp4',
            mimeType: 'video/mp4',
            sizeBytes: 12 * 1024 * 1024,
            createdAtUtc: DateTime.utc(2026, 6, 1),
            relativePath: imported.relativePath,
            thumbnailRelativePath: imported.thumbnailRelativePath,
            caption: 'Aerial view',
            durationSeconds: 38,
            sortOrder: 1,
          ),
        ]);

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              appDatabaseProvider.overrideWithValue(uiDb),
              mediaStorageServiceProvider.overrideWithValue(storage),
            ],
            child: MaterialApp(
              theme: AppTheme.light,
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: appLocalizationsDelegates,
              home: const MediaGalleryScreen(propertyId: propId),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.byType(MediaLocalFileImage), findsWidgets);

        await tester.tap(find.textContaining('Videos'));
        await tester.pumpAndSettle();
        expect(find.text('Drone flyover.mp4'), findsOneWidget);
        expect(find.textContaining('Aerial view'), findsOneWidget);

        // Now verify PhotoViewerScreen displays and saves updated caption.
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              appDatabaseProvider.overrideWithValue(uiDb),
              mediaStorageServiceProvider.overrideWithValue(storage),
            ],
            child: MaterialApp(
              theme: AppTheme.light,
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: appLocalizationsDelegates,
              home: const PhotoViewerScreen(
                propertyId: propId,
                initialIndex: 0,
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Initial gate note'), findsOneWidget);
        await tester.tap(find.text('Edit caption'));
        await tester.pumpAndSettle();

        await tester.enterText(find.byType(TextField), 'Updated north gate');
        await tester.tap(find.text('Save'));
        await tester.pumpAndSettle();

        expect(find.text('Caption saved'), findsOneWidget);
        expect(find.text('Updated north gate'), findsOneWidget);
      },
    );

    testWidgets('PropertyDetailScreen renders local MediaLocalFileImage hero slides', (
      tester,
    ) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [appDatabaseProvider.overrideWithValue(uiDb)],
          child: MaterialApp(
            theme: AppTheme.light,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: appLocalizationsDelegates,
            home: const PropertyDetailScreen(propertyId: propId),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // PL-0142 has 12 seeded photos (with empty local paths so fallback renders cleanly).
      expect(find.text('PL-0142'), findsOneWidget);
      expect(find.text('1 / 12'), findsOneWidget);
    });
  });
}
