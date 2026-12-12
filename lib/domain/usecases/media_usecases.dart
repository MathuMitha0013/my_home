import '../entities/media.dart';
import '../repositories/media_repository.dart';

/// Streams grouped media and storage metadata for a property.
class WatchPropertyMediaUseCase {
  const WatchPropertyMediaUseCase(this._repository);

  final MediaRepository _repository;

  Stream<PropertyMediaBundle> call(String propertyId) =>
      _repository.watchMediaForProperty(propertyId);
}

/// Adds imported photos, videos, or PDF documents to a property.
class AddPropertyMediaUseCase {
  const AddPropertyMediaUseCase(this._repository);

  final MediaRepository _repository;

  Future<void> call(String propertyId, List<PropertyMediaItem> items) =>
      _repository.addMediaItems(propertyId, items);
}

/// Sets a photo as the cover photo for a property.
class SetCoverPhotoUseCase {
  const SetCoverPhotoUseCase(this._repository);

  final MediaRepository _repository;

  Future<void> call(String propertyId, String mediaId) =>
      _repository.setCoverPhoto(propertyId, mediaId);
}

/// Deletes a photo, video, or document from a property.
class DeleteMediaItemUseCase {
  const DeleteMediaItemUseCase(this._repository);

  final MediaRepository _repository;

  Future<void> call(String propertyId, String mediaId) =>
      _repository.deleteMediaItem(propertyId, mediaId);
}

/// Updates the caption or document label for a media item.
class UpdateMediaCaptionUseCase {
  const UpdateMediaCaptionUseCase(this._repository);

  final MediaRepository _repository;

  Future<void> call({
    required String propertyId,
    required String mediaId,
    required String caption,
  }) =>
      _repository.updateCaption(propertyId, mediaId, caption);
}

/// Relinks a missing media record to a relocated local file.
class RelinkMissingMediaUseCase {
  const RelinkMissingMediaUseCase(this._repository);

  final MediaRepository _repository;

  Future<void> call({
    required String propertyId,
    required String mediaId,
    required String relativePath,
    required int sizeBytes,
    String? fileName,
  }) =>
      _repository.relinkMissingFile(
        propertyId: propertyId,
        mediaId: mediaId,
        relativePath: relativePath,
        sizeBytes: sizeBytes,
        fileName: fileName,
      );
}
