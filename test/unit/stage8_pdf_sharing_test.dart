import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:material_ui/material_ui.dart';
import 'package:my_home/core/l10n/l10n.dart';
import 'package:my_home/core/theme/app_theme.dart';
import 'package:my_home/data/daos/media_dao.dart';
import 'package:my_home/data/database/app_database.dart';
import 'package:my_home/data/database/database_providers.dart';
import 'package:my_home/data/services/media_storage_service.dart';
import 'package:my_home/data/services/pdf_generator_service.dart';
import 'package:my_home/domain/entities/media.dart';
import 'package:my_home/domain/entities/pdf_report.dart';
import 'package:my_home/domain/services/pdf_privacy_policy.dart';
import 'package:my_home/features/media/providers/media_providers.dart';
import 'package:my_home/features/pdf/pdf_wizard_screen.dart';
import 'package:path/path.dart' as p;

import '../fixtures/test_database.dart';
import '../fixtures/test_seed.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Stage 8 PdfPrivacyPolicy & Unicode Isolate PdfGeneratorService', () {
    const policy = PdfPrivacyPolicy();

    test('permits new valuation/loan/map/video fields in customer PDFs while stripping all private fields', () {
      final sanitized = policy.sanitizeFields(
        PdfReportType.brochure,
        PdfFieldKey.values,
      );
      expect(sanitized.contains(PdfFieldKey.guidelineValue), isTrue);
      expect(sanitized.contains(PdfFieldKey.marketValue), isTrue);
      expect(sanitized.contains(PdfFieldKey.bankLoan), isTrue);
      expect(sanitized.contains(PdfFieldKey.mapLink), isTrue);
      expect(sanitized.contains(PdfFieldKey.videoThumbnail), isTrue);
      for (final forbidden in PdfPrivacyPolicy.customerForbiddenFields) {
        expect(sanitized.contains(forbidden), isFalse);
      }
    });

    test('generates Unicode (₹ + Tamil) PDF with embedded photos, video thumb & branding in background isolate', () async {
      final tempRoot = await Directory.systemTemp.createTemp('my_home_s8_pdf_');
      addTearDown(() async {
        if (await tempRoot.exists()) {
          await tempRoot.delete(recursive: true);
        }
      });

      final srcImg = img.Image(width: 400, height: 300);
      img.fill(srcImg, color: img.ColorRgb8(27, 77, 177));
      final photoFile = File(p.join(tempRoot.path, 'hero.jpg'));
      await photoFile.writeAsBytes(img.encodeJpg(srcImg));

      final storage = MediaStorageService(
        baseDirProvider: () async => tempRoot,
      );
      final prop = TestSeed.initialProperties.first.copyWith(
        name: 'சொத்து அறிக்கை Corner Plot',
        village: 'கோயம்புத்தூர்',
        guidelineValuePaise: 300000000,
        marketValuePaise: 420000000,
        bankLoanAvailable: true,
        bankName: 'HDFC',
        mapLink: 'https://maps.google.com/?q=11.02,77.12',
      );
      final importedPhoto = await storage.importPhotoFromPath(
        prop.id,
        photoFile.path,
      );
      final videoItem = PropertyMediaItem(
        id: 'vid-s8',
        propertyId: prop.id,
        type: PropertyMediaType.video,
        fileName: 'site_tour.mp4',
        mimeType: 'video/mp4',
        sizeBytes: 1024 * 1024,
        createdAtUtc: DateTime.utc(2026, 6, 1),
        relativePath: importedPhoto.relativePath,
        thumbnailRelativePath: importedPhoto.thumbnailRelativePath,
        durationSeconds: 25,
      );

      final generator = PdfGeneratorService(mediaStorageService: storage);
      final bytes = await generator.generatePdfBytes(
        config: PdfReportConfig(
          type: PdfReportType.single,
          selectedFields: PdfFieldKey.values.toSet(),
          selectedPhotoIndices: const [0],
        ),
        properties: [prop],
        propertyPhotos: [importedPhoto],
        propertyVideos: [videoItem],
        agentName: 'Raman Reality',
        agentTagline: 'Trusted Land Advisors',
        agentPhone: '98400 12345',
      );

      expect(bytes.length, greaterThan(2000));
      expect(ascii.decode(bytes.take(5).toList()), '%PDF-');

      // Verify Noto fonts embedded cleanly and private owner details never leak.
      final rawLatin = latin1.decode(bytes);
      expect(rawLatin.contains('NotoSans'), isTrue);
      expect(rawLatin.contains(prop.ownerPhone), isFalse);
      expect(rawLatin.contains('Boundary stones'), isFalse);
    });
  });

  group('Stage 8 PdfWizardScreen fields & multi-file share sheet', () {
    late AppDatabase db;
    late Directory uiTempRoot;
    late MediaStorageService storage;

    setUp(() async {
      uiTempRoot = await Directory.systemTemp.createTemp('my_home_s8_ui_');
      db = await createTestDatabase();
      storage = MediaStorageService(
        baseDirProvider: () async => uiTempRoot,
      );
      final vidFile = File(p.join(uiTempRoot.path, 'tour_clip.mp4'));
      await vidFile.writeAsBytes(List<int>.filled(1024, 5));
      final propId = TestSeed.initialProperties.first.id;
      final vidRes = await storage.importVideoFromPath(propId, vidFile.path);
      await MediaDao(db).addMediaItems(propId, [vidRes.item]);
    });

    tearDown(() async {
      await db.close();
      try {
        if (await uiTempRoot.exists()) {
          await uiTempRoot.delete(recursive: true);
        }
      } catch (_) {}
    });

    testWidgets('shows valuation/loan/map/video fields and exact Files to share list with video attach toggle', (
      tester,
    ) async {
      final propId = TestSeed.initialProperties.first.id;

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            appDatabaseProvider.overrideWithValue(db),
            mediaStorageServiceProvider.overrideWithValue(storage),
          ],
          child: MaterialApp(
            theme: AppTheme.light,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: appLocalizationsDelegates,
            home: PdfWizardScreen(propertyId: propId),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Step 2: Fields
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();
      expect(find.text('Guideline value'), findsOneWidget);
      expect(find.text('Market value'), findsOneWidget);
      expect(find.text('Bank loan'), findsOneWidget);
      expect(find.text('Google Maps link'), findsOneWidget);
      expect(find.text('Video thumbnail'), findsOneWidget);

      // Step 3 -> Step 4 Preview -> Open Share sheet
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Share report').last);
      await tester.pumpAndSettle();

      expect(find.text('Files to share'), findsOneWidget);
      expect(find.text('• PL-0142-report.pdf'), findsOneWidget);
      expect(find.text('Also attach property video files'), findsOneWidget);

      await tester.tap(find.byType(Switch));
      await tester.pumpAndSettle();
      expect(find.text('• tour_clip.mp4'), findsOneWidget);
    });
  });
}
