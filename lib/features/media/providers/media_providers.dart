import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/database/database_providers.dart';
import '../../../data/repositories/drift_media_repository.dart';
import '../../../data/services/media_storage_service.dart';
import '../../../domain/entities/media.dart';
import '../../../domain/repositories/media_repository.dart';
import '../../../domain/usecases/media_usecases.dart';

/// App-private offline media file storage service provider.
final mediaStorageServiceProvider = Provider<MediaStorageService>(
  (ref) => MediaStorageService(),
);

/// Media repository provider backed by Drift SQLite (`Stage 3`).
final mediaRepositoryProvider = Provider<MediaRepository>((ref) {
  final storage = ref.watch(mediaStorageServiceProvider);
  return DriftMediaRepository(
    ref.watch(mediaDaoProvider),
    storageService: storage,
  );
});

final watchPropertyMediaUseCaseProvider = Provider<WatchPropertyMediaUseCase>(
  (ref) => WatchPropertyMediaUseCase(ref.watch(mediaRepositoryProvider)),
);

final addPropertyMediaUseCaseProvider = Provider<AddPropertyMediaUseCase>(
  (ref) => AddPropertyMediaUseCase(ref.watch(mediaRepositoryProvider)),
);

final setCoverPhotoUseCaseProvider = Provider<SetCoverPhotoUseCase>(
  (ref) => SetCoverPhotoUseCase(ref.watch(mediaRepositoryProvider)),
);

final deleteMediaItemUseCaseProvider = Provider<DeleteMediaItemUseCase>(
  (ref) => DeleteMediaItemUseCase(ref.watch(mediaRepositoryProvider)),
);

final relinkMissingMediaUseCaseProvider = Provider<RelinkMissingMediaUseCase>(
  (ref) => RelinkMissingMediaUseCase(ref.watch(mediaRepositoryProvider)),
);

final updateMediaCaptionUseCaseProvider = Provider<UpdateMediaCaptionUseCase>(
  (ref) => UpdateMediaCaptionUseCase(ref.watch(mediaRepositoryProvider)),
);

/// Reactive stream of photos, videos, and PDF documents for a property.
final propertyMediaBundleProvider =
    StreamProvider.family<PropertyMediaBundle, String>((ref, propertyId) {
  return ref.watch(watchPropertyMediaUseCaseProvider)(propertyId);
});
