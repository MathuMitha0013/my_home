import 'package:drift/drift.dart';

import '../../domain/entities/media.dart';
import '../../domain/entities/property_enums.dart';
import '../database/app_database.dart';

/// Drift Data Access Object for `property_media` records (`MASTER_SPEC.md` §5 & §9).
class MediaDao {
  MediaDao(this.db);

  final AppDatabase db;

  static PropertyMediaItem _toDomain(PropertyMediaData r) {
    final type = PropertyMediaType.values.firstWhere(
      (k) => k.name == r.mediaType,
      orElse: () => PropertyMediaType.photo,
    );
    DocumentStatus? docStatus;
    if (r.documentTypeLabel.isNotEmpty) {
      docStatus = DocumentStatus.values.firstWhere(
        (d) => d.name == r.documentTypeLabel,
        orElse: () => DocumentStatus.available,
      );
    }
    return PropertyMediaItem(
      id: r.id,
      propertyId: r.propertyId,
      type: type,
      relativePath: r.relativePath,
      fileName: r.fileName,
      mimeType: r.mimeType,
      sizeBytes: r.sizeBytes,
      caption: r.caption,
      sortOrder: r.sortOrder,
      isCover: r.isCover,
      createdAtUtc: r.createdAtUtc,
      thumbnailRelativePath: r.thumbnailPath,
      durationSeconds: r.durationMs > 0 ? r.durationMs ~/ 1000 : null,
      documentStatus: docStatus,
    );
  }

  Stream<List<PropertyMediaItem>> watchForProperty(String propertyId) {
    final q = db.select(db.propertyMedia)
      ..where((m) => m.propertyId.equals(propertyId))
      ..orderBy([
        (m) => OrderingTerm.desc(m.isCover),
        (m) => OrderingTerm.asc(m.sortOrder),
        (m) => OrderingTerm.asc(m.createdAtUtc),
      ]);
    return q.watch().map((rows) => rows.map(_toDomain).toList());
  }

  Future<void> _syncPhotoCount(String propertyId) async {
    final photoRows = await (db.select(db.propertyMedia)
          ..where(
            (m) =>
                m.propertyId.equals(propertyId) &
                m.mediaType.equals(PropertyMediaType.photo.name),
          ))
        .get();
    await (db.update(db.properties)..where((p) => p.id.equals(propertyId)))
        .write(PropertiesCompanion(photoCount: Value(photoRows.length)));
  }

  Future<void> addMediaItems(
    String propertyId,
    List<PropertyMediaItem> items,
  ) {
    return db.transaction(() async {
      for (final item in items) {
        await db.into(db.propertyMedia).insertOnConflictUpdate(
              PropertyMediaCompanion.insert(
                id: item.id,
                propertyId: propertyId,
                mediaType: item.type.name,
                relativePath: item.relativePath,
                thumbnailPath: Value(item.thumbnailRelativePath),
                fileName: item.fileName,
                mimeType: item.mimeType,
                documentTypeLabel: Value(item.documentStatus?.name ?? ''),
                caption: Value(item.caption),
                sizeBytes: Value(item.sizeBytes),
                durationMs: Value((item.durationSeconds ?? 0) * 1000),
                sortOrder: Value(item.sortOrder),
                isCover: Value(item.isCover),
                createdAtUtc: item.createdAtUtc,
              ),
            );
      }
      await _syncPhotoCount(propertyId);
    });
  }

  Future<void> setCoverPhoto(String propertyId, String mediaId) {
    return db.transaction(() async {
      final photos = await (db.select(db.propertyMedia)
            ..where(
              (m) =>
                  m.propertyId.equals(propertyId) &
                  m.mediaType.equals(PropertyMediaType.photo.name),
            )
            ..orderBy([(m) => OrderingTerm.asc(m.sortOrder)]))
          .get();

      var order = 1;
      for (final row in photos) {
        final isTarget = row.id == mediaId;
        await (db.update(db.propertyMedia)..where((m) => m.id.equals(row.id)))
            .write(
          PropertyMediaCompanion(
            isCover: Value(isTarget),
            sortOrder: Value(isTarget ? 0 : order++),
          ),
        );
      }
    });
  }

  Future<PropertyMediaItem?> deleteMediaItem(
    String propertyId,
    String mediaId,
  ) {
    return db.transaction(() async {
      final row = await (db.select(db.propertyMedia)
            ..where(
              (m) => m.id.equals(mediaId) & m.propertyId.equals(propertyId),
            ))
          .getSingleOrNull();
      if (row == null) return null;
      await (db.delete(db.propertyMedia)..where((m) => m.id.equals(mediaId)))
          .go();
      if (row.isCover && row.mediaType == PropertyMediaType.photo.name) {
        final next = await (db.select(db.propertyMedia)
              ..where(
                (m) =>
                    m.propertyId.equals(propertyId) &
                    m.mediaType.equals(PropertyMediaType.photo.name),
              )
              ..orderBy([(m) => OrderingTerm.asc(m.sortOrder)])
              ..limit(1))
            .getSingleOrNull();
        if (next != null) {
          await (db.update(db.propertyMedia)..where((m) => m.id.equals(next.id)))
              .write(const PropertyMediaCompanion(isCover: Value(true)));
        }
      }
      await _syncPhotoCount(propertyId);
      return _toDomain(row);
    });
  }

  Future<void> updateCaption({
    required String propertyId,
    required String mediaId,
    required String caption,
  }) async {
    await (db.update(db.propertyMedia)
          ..where(
            (m) => m.id.equals(mediaId) & m.propertyId.equals(propertyId),
          ))
        .write(PropertyMediaCompanion(caption: Value(caption.trim())));
  }

  Future<void> relinkMissingFile({
    required String propertyId,
    required String mediaId,
    required String relativePath,
    required int sizeBytes,
    String? fileName,
  }) async {
    await (db.update(db.propertyMedia)
          ..where(
            (m) => m.id.equals(mediaId) & m.propertyId.equals(propertyId),
          ))
        .write(
      PropertyMediaCompanion(
        relativePath: Value(relativePath),
        sizeBytes: Value(sizeBytes),
        fileName: fileName != null ? Value(fileName) : const Value.absent(),
      ),
    );
  }
}
