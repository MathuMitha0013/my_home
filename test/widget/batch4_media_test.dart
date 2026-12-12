import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_home/core/l10n/l10n.dart';
import 'package:my_home/core/theme/app_theme.dart';
import 'package:my_home/data/database/app_database.dart';
import 'package:my_home/data/database/database_providers.dart';
import 'package:my_home/domain/entities/media.dart';
import 'package:my_home/domain/entities/property_enums.dart';
import 'package:my_home/domain/repositories/media_repository.dart';
import 'package:my_home/features/media/media_gallery_screen.dart';
import 'package:my_home/features/media/photo_viewer_screen.dart';
import 'package:my_home/features/media/providers/media_providers.dart';
import 'package:my_home/features/media/video_player_screen.dart';
import 'package:my_home/features/properties/property_detail_screen.dart';

import '../fixtures/test_database.dart';

const String _pl0142Id = '11111111-1111-4111-8111-111111110142';
late AppDatabase _testDb;

Widget _wrapScreen(Widget child) {
  return ProviderScope(
    overrides: [appDatabaseProvider.overrideWithValue(_testDb)],
    child: MaterialApp(
      theme: AppTheme.light,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: appLocalizationsDelegates,
      home: child,
    ),
  );
}

class _FakeAlertMediaRepo implements MediaRepository {
  _FakeAlertMediaRepo(this._bundle);

  PropertyMediaBundle _bundle;
  final StreamController<PropertyMediaBundle> _ctrl =
      StreamController<PropertyMediaBundle>.broadcast();

  @override
  Stream<PropertyMediaBundle> watchMediaForProperty(String propertyId) async* {
    yield _bundle;
    yield* _ctrl.stream;
  }

  @override
  Future<void> addMediaItems(
    String propertyId,
    List<PropertyMediaItem> items,
  ) async {}

  @override
  Future<void> deleteMediaItem(String propertyId, String mediaId) async {
    _bundle = PropertyMediaBundle(
      photos: _bundle.photos.where((e) => e.id != mediaId).toList(),
      videos: _bundle.videos.where((e) => e.id != mediaId).toList(),
      documents: _bundle.documents.where((e) => e.id != mediaId).toList(),
      availableStorageMb: _bundle.availableStorageMb,
    );
    _ctrl.add(_bundle);
  }

  @override
  Future<void> relinkMissingFile({
    required String propertyId,
    required String mediaId,
    required String relativePath,
    required int sizeBytes,
    String? fileName,
  }) async {}

  @override
  Future<void> setCoverPhoto(String propertyId, String mediaId) async {}

  @override
  Future<void> updateCaption(
    String propertyId,
    String mediaId,
    String caption,
  ) async {}
}

void main() {
  setUp(() async {
    _testDb = await createTestDatabase();
  });

  tearDown(() async {
    await _testDb.close();
  });

  testWidgets('MediaGalleryScreen switches Photos, Videos, Documents tabs and opens Add media sheet', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrapScreen(const MediaGalleryScreen(propertyId: _pl0142Id)),
    );
    await tester.pumpAndSettle();

    expect(find.text('Media'), findsOneWidget);
    expect(find.text('PL-0142 · Corner plot near bypass'), findsOneWidget);
    expect(find.text('Photos 12'), findsOneWidget);
    expect(find.text('Videos 3'), findsOneWidget);
    expect(find.text('Documents 5'), findsOneWidget);
    expect(find.text('Cover'), findsOneWidget);

    await tester.tap(find.text('Videos 3'));
    await tester.pumpAndSettle();
    expect(find.text('Site walkthrough.mp4'), findsOneWidget);
    expect(find.text('0:42 · 18.4 MB'), findsOneWidget);

    await tester.tap(find.text('Documents 5'));
    await tester.pumpAndSettle();
    expect(find.text('Patta.pdf'), findsOneWidget);
    expect(find.text('Verified'), findsNWidgets(3));

    await tester.tap(find.text('Add media'));
    await tester.pumpAndSettle();
    expect(find.text('Take photo'), findsOneWidget);
    expect(find.text('Choose from gallery'), findsOneWidget);
    expect(find.text('Record video'), findsOneWidget);
    expect(find.text('Choose video'), findsOneWidget);
    expect(find.text('Attach PDF'), findsOneWidget);
  });

  testWidgets('MediaGalleryScreen renders low storage banner and missing file recovery sheet', (
    tester,
  ) async {
    final now = DateTime.utc(2026, 3, 14);
    final fakeRepo = _FakeAlertMediaRepo(
      PropertyMediaBundle(
        availableStorageMb: 180,
        photos: [
          PropertyMediaItem(
            id: 'ph-0',
            propertyId: _pl0142Id,
            type: PropertyMediaType.photo,
            fileName: 'IMG_0401.jpg',
            mimeType: 'image/jpeg',
            sizeBytes: 1024000,
            createdAtUtc: now,
            isCover: true,
          ),
          PropertyMediaItem(
            id: 'ph-miss',
            propertyId: _pl0142Id,
            type: PropertyMediaType.photo,
            fileName: 'IMG_0404.jpg',
            mimeType: 'image/jpeg',
            sizeBytes: 1024000,
            createdAtUtc: now,
            isMissing: true,
          ),
        ],
        videos: const [],
        documents: [
          PropertyMediaItem(
            id: 'doc-miss',
            propertyId: _pl0142Id,
            type: PropertyMediaType.document,
            fileName: 'EC.pdf',
            mimeType: 'application/pdf',
            sizeBytes: 2100000,
            createdAtUtc: now,
            documentStatus: DocumentStatus.pending,
          ),
        ],
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(_testDb),
          mediaRepositoryProvider.overrideWithValue(fakeRepo),
        ],
        child: MaterialApp(
          theme: AppTheme.light,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: appLocalizationsDelegates,
          home: const MediaGalleryScreen(propertyId: _pl0142Id),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Storage almost full'), findsOneWidget);
    expect(find.text('1 file is missing'), findsOneWidget);
    await tester.drag(find.byType(ListView).first, const Offset(0, -260));
    await tester.pumpAndSettle();
    expect(find.text('Missing'), findsOneWidget);

    await tester.tap(find.text('Missing'));
    await tester.pumpAndSettle();
    expect(find.text('File not found'), findsOneWidget);
    expect(find.text('Locate file'), findsOneWidget);

    await tester.tap(find.text('Remove from record'));
    await tester.pumpAndSettle();
    expect(find.text('Remove IMG_0404.jpg?'), findsOneWidget);

    await tester.tap(find.text('Remove file'));
    await tester.pumpAndSettle();
    expect(find.text('Photos 1'), findsOneWidget);
    expect(find.text('Missing'), findsNothing);
  });

  testWidgets('PhotoViewerScreen advances slides, updates cover, and deletes photo', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrapScreen(const PhotoViewerScreen(propertyId: _pl0142Id)),
    );
    await tester.pumpAndSettle();

    expect(find.text('1 / 12'), findsOneWidget);
    expect(find.text('IMG_0401.jpg · 14 Mar 2026'), findsOneWidget);

    await tester.tap(find.byTooltip('Next'));
    await tester.pumpAndSettle();
    expect(find.text('2 / 12'), findsOneWidget);

    await tester.tap(find.text('Set as cover'));
    await tester.pumpAndSettle();
    expect(find.text('1 / 12'), findsOneWidget);
    expect(find.text('Cover photo updated'), findsOneWidget);

    await tester.tap(find.text('Dismiss'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(find.text('Delete IMG_0402.jpg?'), findsOneWidget);
    await tester.tap(find.text('Delete photo'));
    await tester.pumpAndSettle();
    expect(find.text('1 / 11'), findsOneWidget);
  });

  testWidgets('VideoPlayerScreen controls transport, speed toggle, and delete confirmation', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrapScreen(
        const VideoPlayerScreen(
          propertyId: _pl0142Id,
          mediaId: '$_pl0142Id-vid-0',
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Site walkthrough.mp4'), findsOneWidget);
    expect(find.text('Site walkthrough'), findsOneWidget);
    expect(find.text('0:00'), findsOneWidget);
    expect(find.text('0:42'), findsOneWidget);
    expect(find.text('1x'), findsOneWidget);

    await tester.drag(find.byType(ListView).first, const Offset(0, -240));
    await tester.pumpAndSettle();
    await tester.tap(find.text('1x'));
    await tester.pumpAndSettle();
    expect(find.text('1.5x'), findsOneWidget);

    await tester.tap(find.byTooltip('Forward 10 seconds'));
    await tester.pumpAndSettle();
    expect(find.text('0:10'), findsOneWidget);

    await tester.drag(find.byType(ListView).first, const Offset(0, -200));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(find.text('Delete Site walkthrough.mp4?'), findsOneWidget);
  });

  testWidgets('PropertyDetailScreen Open gallery navigates to MediaGalleryScreen', (
    tester,
  ) async {
    final router = GoRouter(
      initialLocation: '/det',
      routes: [
        GoRoute(
          path: '/det',
          builder: (_, _) => const PropertyDetailScreen(propertyId: _pl0142Id),
        ),
        GoRoute(
          path: '/properties/:id/media',
          builder: (_, state) =>
              MediaGalleryScreen(propertyId: state.pathParameters['id']!),
        ),
      ],
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(_testDb)],
        child: MaterialApp.router(
          theme: AppTheme.light,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: appLocalizationsDelegates,
          routerConfig: router,
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Media'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Media'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Open gallery'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Open gallery'));
    await tester.pumpAndSettle();

    expect(find.text('Photos 12'), findsOneWidget);
    expect(find.text('Add media'), findsOneWidget);
  });
}
