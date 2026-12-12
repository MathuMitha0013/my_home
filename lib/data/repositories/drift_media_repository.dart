import '../../core/errors/app_exception.dart';
import '../../core/utils/app_logger.dart';
import '../../domain/entities/media.dart';
import '../../domain/repositories/media_repository.dart';
import '../daos/media_dao.dart';
import '../services/media_storage_service.dart';

/// Offline SQLite-backed implementation of [MediaRepository].
class DriftMediaRepository implements MediaRepository {
  DriftMediaRepository(
    this._dao, {
    MediaStorageService? storageService,
  }) : _storageService = storageService ?? MediaStorageService();

  final MediaDao _dao;
  final MediaStorageService _storageService;

  @override
  Stream<PropertyMediaBundle> watchMediaForProperty(String propertyId) {
    return _dao.watchForProperty(propertyId).asyncMap((items) async {
      final resolved = <PropertyMediaItem>[];
      for (final item in items) {
        var missing = item.isMissing;
        if (!missing && item.relativePath.isNotEmpty) {
          try {
            final exists = await _storageService.fileExists(item.relativePath);
            if (!exists) {
              missing = true;
            }
          } catch (_) {
            // Headless tests have no path_provider channel.
          }
        }
        resolved.add(item.copyWith(isMissing: missing));
      }
      final photos = resolved
          .where((e) => e.type == PropertyMediaType.photo)
          .toList(growable: false);
      final videos = resolved
          .where((e) => e.type == PropertyMediaType.video)
          .toList(growable: false);
      final docs = resolved
          .where((e) => e.type == PropertyMediaType.document)
          .toList(growable: false);
      final availableMb = await _storageService.getAvailableStorageMb();
      return PropertyMediaBundle(
        photos: photos,
        videos: videos,
        documents: docs,
        availableStorageMb: availableMb,
      );
    });
  }

  @override
  Future<void> addMediaItems(
    String propertyId,
    List<PropertyMediaItem> items,
  ) async {
    try {
      await _dao.addMediaItems(propertyId, items);
    } catch (e, st) {
      AppLogger.error('MediaRepo', 'addMediaItems failed', error: e, stackTrace: st);
      throw AppDatabaseException('Could not save media metadata.', cause: e);
    }
  }

  @override
  Future<void> setCoverPhoto(String propertyId, String mediaId) async {
    try {
      await _dao.setCoverPhoto(propertyId, mediaId);
    } catch (e, st) {
      AppLogger.error('MediaRepo', 'setCoverPhoto failed', error: e, stackTrace: st);
      throw AppDatabaseException('Could not update cover photo.', cause: e);
    }
  }

  @override
  Future<void> updateCaption(
    String propertyId,
    String mediaId,
    String caption,
  ) async {
    try {
      await _dao.updateCaption(
        propertyId: propertyId,
        mediaId: mediaId,
        caption: caption,
      );
    } catch (e, st) {
      AppLogger.error('MediaRepo', 'updateCaption failed', error: e, stackTrace: st);
      throw AppDatabaseException('Could not update media caption.', cause: e);
    }
  }

  @override
  Future<void> deleteMediaItem(String propertyId, String mediaId) async {
    try {
      final removed = await _dao.deleteMediaItem(propertyId, mediaId);
      if (removed == null) return;
      for (final rel in <String>[
        removed.relativePath,
        removed.thumbnailRelativePath,
      ]) {
        try {
          await _storageService.deleteRelativeFile(rel);
        } catch (_) {
          // Ignore file removal errors on missing files / headless tests.
        }
      }
    } catch (e, st) {
      AppLogger.error('MediaRepo', 'deleteMediaItem failed', error: e, stackTrace: st);
      throw AppDatabaseException('Could not delete media item.', cause: e);
    }
  }

  @override
  Future<void> relinkMissingFile({
    required String propertyId,
    required String mediaId,
    required String relativePath,
    required int sizeBytes,
    String? fileName,
  }) async {
    try {
      await _dao.relinkMissingFile(
        propertyId: propertyId,
        mediaId: mediaId,
        relativePath: relativePath,
        sizeBytes: sizeBytes,
        fileName: fileName,
      );
    } catch (e, st) {
      AppLogger.error('MediaRepo', 'relinkMissingFile failed', error: e, stackTrace: st);
      throw AppDatabaseException('Could not relink missing media file.', cause: e);
    }
  }
}
