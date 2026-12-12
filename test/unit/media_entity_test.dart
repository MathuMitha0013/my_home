import 'package:flutter_test/flutter_test.dart';
import 'package:my_home/data/daos/media_dao.dart';
import 'package:my_home/data/repositories/drift_media_repository.dart';
import 'package:my_home/domain/entities/media.dart';
import 'package:my_home/domain/entities/property_enums.dart';

import '../fixtures/test_database.dart';

void main() {
  group('PropertyMediaItem & PropertyMediaBundle', () {
    test('formats sizes, durations, and base titles cleanly', () {
      final item = PropertyMediaItem(
        id: 'vid-1',
        propertyId: 'p-1',
        type: PropertyMediaType.video,
        fileName: 'Site walkthrough.mp4',
        mimeType: 'video/mp4',
        sizeBytes: (18.4 * 1024 * 1024).round(),
        createdAtUtc: DateTime.utc(2026, 3, 14),
        durationSeconds: 65,
      );

      expect(item.formattedSize, '18.4 MB');
      expect(item.formattedDuration, '1:05');
      expect(item.baseTitle, 'Site walkthrough');
      expect(PropertyMediaItem.formatSeconds(42), '0:42');
    });

    test('bundle computes missingCount and low storage threshold', () {
      final now = DateTime.utc(2026, 3, 14);
      final bundle = PropertyMediaBundle(
        photos: [
          PropertyMediaItem(
            id: '1',
            propertyId: 'p-1',
            type: PropertyMediaType.photo,
            fileName: 'a.jpg',
            mimeType: 'image/jpeg',
            sizeBytes: 1024,
            createdAtUtc: now,
            isMissing: true,
          ),
        ],
        videos: const [],
        documents: [
          PropertyMediaItem(
            id: '2',
            propertyId: 'p-1',
            type: PropertyMediaType.document,
            fileName: 'ec.pdf',
            mimeType: 'application/pdf',
            sizeBytes: 2048,
            createdAtUtc: now,
            documentStatus: DocumentStatus.pending,
            isMissing: true,
          ),
        ],
        availableStorageMb: 180,
      );

      expect(bundle.missingCount, 2);
      expect(bundle.isLowStorage, isTrue);
      expect(bundle.isEmpty, isFalse);
    });
  });

  group('DriftMediaRepository', () {
    test('seeds PL-0142 media and updates cover, additions, and deletions', () async {
      const propId = '11111111-1111-4111-8111-111111110142';
      final db = await createTestDatabase();
      addTearDown(db.close);
      final repo = DriftMediaRepository(MediaDao(db));

      final initial = await repo.watchMediaForProperty(propId).first;
      expect(initial.photos.length, 12);
      expect(initial.videos.length, 3);
      expect(initial.documents.length, 5);
      expect(initial.photos.first.fileName, 'IMG_0401.jpg');
      expect(initial.photos.first.isCover, isTrue);

      await repo.setCoverPhoto(propId, initial.photos[2].id);
      final afterCover = await repo.watchMediaForProperty(propId).first;
      expect(afterCover.photos.first.fileName, 'IMG_0403.jpg');
      expect(afterCover.photos.first.isCover, isTrue);

      await repo.deleteMediaItem(propId, afterCover.photos.first.id);
      final afterDelete = await repo.watchMediaForProperty(propId).first;
      expect(afterDelete.photos.length, 11);
      expect(afterDelete.photos.first.isCover, isTrue);
    });
  });
}
