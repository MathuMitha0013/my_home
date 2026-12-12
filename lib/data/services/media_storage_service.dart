import 'dart:io';
import 'dart:isolate';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
import 'package:image/image.dart' as img;
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:share_plus/share_plus.dart';
import 'package:uuid/uuid.dart';

import '../../domain/entities/media.dart';
import '../../domain/entities/property_enums.dart';

/// App-private offline media import, resize, thumbnail, and share service.
class MediaStorageService {
  MediaStorageService({
    ImagePicker? imagePicker,
    Uuid? uuid,
    MethodChannel? metadataChannel,
    Future<Directory> Function()? baseDirProvider,
  })  : _imagePicker = imagePicker ?? ImagePicker(),
        _uuid = uuid ?? const Uuid(),
        _hasCustomMetadataChannel = metadataChannel != null,
        _metadataChannel =
            metadataChannel ?? const MethodChannel('com.myhome/media_metadata'),
        _hasCustomBaseDir = baseDirProvider != null,
        _baseDirProvider = baseDirProvider ?? getApplicationDocumentsDirectory;

  final ImagePicker _imagePicker;
  final Uuid _uuid;
  final bool _hasCustomMetadataChannel;
  final MethodChannel _metadataChannel;
  final bool _hasCustomBaseDir;
  final Future<Directory> Function() _baseDirProvider;

  bool get _canUseMetadataChannel =>
      _hasCustomMetadataChannel || Platform.isAndroid;

  bool get _canInspectDisk => _hasCustomBaseDir || Platform.isAndroid;

  static const int maxPhotoLongEdge = 2048;
  static const int photoJpegQuality = 85;
  static const int thumbnailLongEdge = 400;
  static const int largeVideoThresholdBytes = 200 * 1024 * 1024;
  static const int lowStorageThresholdMb = 200;

  Future<Directory> _baseDir() => _baseDirProvider();

  /// Returns free internal storage in MB via Android `StatFs`, falling back cleanly in headless tests.
  Future<int> getAvailableStorageMb() async {
    if (!_canUseMetadataChannel) return 1024;
    try {
      final freeMb = await _metadataChannel.invokeMethod<int>(
        'getFreeDiskSpaceMb',
      );
      if (freeMb != null && freeMb >= 0) {
        return freeMb;
      }
    } catch (_) {
      // Headless widget tests and non-Android hosts have no platform channel.
    }
    return 1024;
  }

  /// Calculates actual app-private media & SQLite database disk footprint.
  Future<
      ({
        int photosMb,
        int videosMb,
        int documentsMb,
        int databaseMb,
        int largeVideoCount,
        String freeDeviceGbLabel,
      })> calculateDiskUsage() async {
    if (!_canInspectDisk) {
      return (
        photosMb: 0,
        videosMb: 0,
        documentsMb: 0,
        databaseMb: 1,
        largeVideoCount: 0,
        freeDeviceGbLabel: '4.2 GB',
      );
    }
    try {
      final base = await _baseDir();
      final propsDir = Directory(p.join(base.path, 'files', 'properties'));
      var photoBytes = 0;
      var videoBytes = 0;
      var docBytes = 0;
      var largeVideos = 0;

      if (await propsDir.exists()) {
        await for (final entity in propsDir.list(
          recursive: true,
          followLinks: false,
        )) {
          if (entity is! File) continue;
          final size = await entity.length();
          final rel = p.relative(entity.path, from: propsDir.path);
          final parts = p.split(rel);
          if (parts.length >= 2) {
            final folder = parts[1];
            if (folder == 'photos') {
              photoBytes += size;
            } else if (folder == 'videos') {
              videoBytes += size;
              final name = p.basename(entity.path);
              if (!name.startsWith('thumb_') &&
                  size > largeVideoThresholdBytes) {
                largeVideos++;
              }
            } else if (folder == 'documents') {
              docBytes += size;
            }
          }
        }
      }

      var dbBytes = 0;
      await for (final entity in base.list(followLinks: false)) {
        if (entity is! File) continue;
        final lower = entity.path.toLowerCase();
        if (lower.endsWith('.sqlite') || lower.endsWith('.db')) {
          dbBytes += await entity.length();
        }
      }

      final freeMb = await getAvailableStorageMb();
      final freeLabel = freeMb >= 1024
          ? '${(freeMb / 1024).toStringAsFixed(1)} GB'
          : '$freeMb MB';

      int toMb(int bytes) =>
          bytes <= 0 ? 0 : (bytes / (1024 * 1024)).ceil();

      return (
        photosMb: toMb(photoBytes),
        videosMb: toMb(videoBytes),
        documentsMb: toMb(docBytes),
        databaseMb: dbBytes <= 0 ? 1 : toMb(dbBytes).clamp(1, 999999),
        largeVideoCount: largeVideos,
        freeDeviceGbLabel: freeLabel,
      );
    } catch (_) {
      return (
        photosMb: 0,
        videosMb: 0,
        documentsMb: 0,
        databaseMb: 1,
        largeVideoCount: 0,
        freeDeviceGbLabel: '4.2 GB',
      );
    }
  }

  Future<File> resolveRelativeFile(String relativePath) async {
    final base = await _baseDir();
    return File(p.join(base.path, relativePath));
  }

  Future<bool> fileExists(String relativePath) async {
    if (relativePath.trim().isEmpty) return false;
    final file = await resolveRelativeFile(relativePath);
    return file.existsSync();
  }

  Future<void> deleteRelativeFile(String relativePath) async {
    if (relativePath.trim().isEmpty) return;
    final file = await resolveRelativeFile(relativePath);
    if (await file.exists()) {
      await file.delete();
    }
  }

  /// Opens Android application settings when media/camera permissions are off.
  Future<bool> openDeviceSettings() => openAppSettings();

  /// Shares an existing local file and returns true only on [ShareResultStatus.success].
  Future<bool> shareRelativeFile({
    required String relativePath,
    required String title,
  }) async {
    final file = await resolveRelativeFile(relativePath);
    if (!await file.exists()) return false;
    final result = await SharePlus.instance.share(
      ShareParams(
        files: <XFile>[XFile(file.path)],
        subject: title,
      ),
    );
    return result.status == ShareResultStatus.success;
  }

  /// Captures a photo via camera and imports it into app-private storage.
  Future<PropertyMediaItem?> capturePhoto(
    String propertyId, {
    int sortOrder = 0,
  }) async {
    final picked = await _imagePicker.pickImage(source: ImageSource.camera);
    if (picked == null) return null;
    return _importPhotoFile(propertyId, picked.path, picked.name, sortOrder);
  }

  /// Picks one or more photos from gallery and imports them into app-private storage.
  Future<List<PropertyMediaItem>> pickGalleryPhotos(
    String propertyId, {
    int startSortOrder = 0,
  }) async {
    final pickedList = await _imagePicker.pickMultiImage();
    if (pickedList.isEmpty) return const <PropertyMediaItem>[];
    final imported = <PropertyMediaItem>[];
    for (var i = 0; i < pickedList.length; i++) {
      final f = pickedList[i];
      imported.add(
        await _importPhotoFile(propertyId, f.path, f.name, startSortOrder + i),
      );
    }
    return imported;
  }

  /// Records a video via camera or picks one from gallery and imports it.
  Future<({PropertyMediaItem item, bool isLargeVideo})?> pickVideo(
    String propertyId, {
    required ImageSource source,
    int sortOrder = 0,
    String caption = '',
  }) async {
    final picked = await _imagePicker.pickVideo(source: source);
    if (picked == null) return null;
    return importVideoFromPath(
      propertyId,
      picked.path,
      originalName: picked.name,
      sortOrder: sortOrder,
      caption: caption,
    );
  }

  /// Picks a single PDF document via system document picker and imports it.
  Future<PropertyMediaItem?> pickPdfDocument(
    String propertyId, {
    int sortOrder = 0,
    String documentLabel = '',
  }) async {
    final picked = await FilePicker.pickFile(
      type: FileType.custom,
      allowedExtensions: const <String>['pdf'],
    );
    if (picked == null || picked.path == null) return null;
    return importDocumentFromPath(
      propertyId,
      picked.path!,
      originalName: picked.name,
      sortOrder: sortOrder,
      documentLabel: documentLabel,
    );
  }

  /// Imports a photo file from [sourcePath] with resize (`<= 2048px`) and thumbnail (`<= 400px`).
  Future<PropertyMediaItem> importPhotoFromPath(
    String propertyId,
    String sourcePath, {
    String? originalName,
    int sortOrder = 0,
    String caption = '',
  }) =>
      _importPhotoFile(
        propertyId,
        sourcePath,
        originalName ?? p.basename(sourcePath),
        sortOrder,
        caption: caption,
      );

  /// Imports a video file from [sourcePath], generating a real thumbnail & duration when available.
  Future<({PropertyMediaItem item, bool isLargeVideo})> importVideoFromPath(
    String propertyId,
    String sourcePath, {
    String? originalName,
    int sortOrder = 0,
    String caption = '',
  }) async {
    final item = await _importVideoFile(
      propertyId: propertyId,
      sourcePath: sourcePath,
      originalName: originalName ?? p.basename(sourcePath),
      sortOrder: sortOrder,
      caption: caption,
    );
    return (
      item: item,
      isLargeVideo: item.sizeBytes > largeVideoThresholdBytes,
    );
  }

  /// Imports a PDF document file from [sourcePath] into app-private storage.
  Future<PropertyMediaItem> importDocumentFromPath(
    String propertyId,
    String sourcePath, {
    String? originalName,
    int sortOrder = 0,
    String documentLabel = '',
  }) =>
      _importRawFile(
        propertyId: propertyId,
        sourcePath: sourcePath,
        originalName: originalName ?? p.basename(sourcePath),
        folder: 'documents',
        type: PropertyMediaType.document,
        mimeType: 'application/pdf',
        sortOrder: sortOrder,
        caption: documentLabel,
        documentStatus: DocumentStatus.available,
      );

  /// Picks a replacement file when relinking a missing media record.
  Future<({String relativePath, int sizeBytes, String fileName})?> pickReplacementFile(
    PropertyMediaItem missingItem,
  ) async {
    final FileType type;
    List<String>? exts;
    switch (missingItem.type) {
      case PropertyMediaType.photo:
        type = FileType.image;
      case PropertyMediaType.video:
        type = FileType.video;
      case PropertyMediaType.document:
        type = FileType.custom;
        exts = const <String>['pdf'];
    }
    final picked = await FilePicker.pickFile(
      type: type,
      allowedExtensions: exts,
    );
    if (picked == null || picked.path == null) return null;

    if (missingItem.type == PropertyMediaType.photo) {
      final imported = await _importPhotoFile(
        missingItem.propertyId,
        picked.path!,
        picked.name,
        missingItem.sortOrder,
      );
      return (
        relativePath: imported.relativePath,
        sizeBytes: imported.sizeBytes,
        fileName: imported.fileName,
      );
    }

    final folder = missingItem.type == PropertyMediaType.video
        ? 'videos'
        : 'documents';
    final imported = await _importRawFile(
      propertyId: missingItem.propertyId,
      sourcePath: picked.path!,
      originalName: picked.name,
      folder: folder,
      type: missingItem.type,
      mimeType: missingItem.mimeType,
      sortOrder: missingItem.sortOrder,
    );
    return (
      relativePath: imported.relativePath,
      sizeBytes: imported.sizeBytes,
      fileName: imported.fileName,
    );
  }

  Future<PropertyMediaItem> _importPhotoFile(
    String propertyId,
    String sourcePath,
    String originalName,
    int sortOrder, {
    String caption = '',
  }) async {
    final id = _uuid.v4();
    final base = await _baseDir();
    final relDir = p.join('files', 'properties', propertyId, 'photos');
    final targetDir = Directory(p.join(base.path, relDir));
    if (!await targetDir.exists()) {
      await targetDir.create(recursive: true);
    }

    final cleanName = _safeFileName(originalName, fallbackExt: '.jpg');
    final relPath = p.join(relDir, '${id}_$cleanName');
    final thumbRelPath = p.join(relDir, 'thumb_$id.jpg');
    final outPath = p.join(base.path, relPath);
    final thumbPath = p.join(base.path, thumbRelPath);

    final sizeBytes = await Isolate.run(() {
      final srcBytes = File(sourcePath).readAsBytesSync();
      final decoded = img.decodeImage(srcBytes);
      if (decoded == null) {
        File(outPath).writeAsBytesSync(srcBytes);
        return srcBytes.length;
      }

      final resized = _resizeLongEdge(decoded, maxPhotoLongEdge);
      final encoded = img.encodeJpg(resized, quality: photoJpegQuality);
      File(outPath).writeAsBytesSync(encoded);

      final thumb = _resizeLongEdge(decoded, thumbnailLongEdge);
      File(thumbPath).writeAsBytesSync(
        img.encodeJpg(thumb, quality: photoJpegQuality),
      );
      return encoded.length;
    });

    return PropertyMediaItem(
      id: id,
      propertyId: propertyId,
      type: PropertyMediaType.photo,
      fileName: cleanName,
      mimeType: 'image/jpeg',
      sizeBytes: sizeBytes,
      createdAtUtc: DateTime.now().toUtc(),
      relativePath: relPath,
      thumbnailRelativePath: thumbRelPath,
      sortOrder: sortOrder,
      caption: caption,
      isCover: sortOrder == 0,
    );
  }

  Future<PropertyMediaItem> _importVideoFile({
    required String propertyId,
    required String sourcePath,
    required String originalName,
    required int sortOrder,
    String caption = '',
  }) async {
    final id = _uuid.v4();
    final base = await _baseDir();
    final relDir = p.join('files', 'properties', propertyId, 'videos');
    final targetDir = Directory(p.join(base.path, relDir));
    if (!await targetDir.exists()) {
      await targetDir.create(recursive: true);
    }

    final cleanName = _safeFileName(originalName, fallbackExt: '.mp4');
    final relPath = p.join(relDir, '${id}_$cleanName');
    final outPath = p.join(base.path, relPath);
    await File(sourcePath).copy(outPath);
    final length = await File(outPath).length();

    final thumbRelPath = p.join(relDir, 'thumb_$id.jpg');
    final thumbFullPath = p.join(base.path, thumbRelPath);
    var durationSeconds = 30;
    var hasThumb = false;

    if (_canUseMetadataChannel) {
      try {
        final meta = await _metadataChannel.invokeMapMethod<String, dynamic>(
          'extractVideoMetadata',
          <String, Object?>{
            'path': outPath,
            'thumbOutPath': thumbFullPath,
            'maxEdge': thumbnailLongEdge,
          },
        );
        final durationMs = meta?['durationMs'];
        if (durationMs is num && durationMs > 0) {
          durationSeconds = (durationMs / 1000).round().clamp(1, 86400);
        }
        final written = meta?['thumbWritten'] == true;
        if (written && await File(thumbFullPath).exists()) {
          hasThumb = true;
        }
      } catch (_) {
        // Headless tests and non-Android platforms skip native frame extraction.
      }
    }

    return PropertyMediaItem(
      id: id,
      propertyId: propertyId,
      type: PropertyMediaType.video,
      fileName: cleanName,
      mimeType: 'video/mp4',
      sizeBytes: length,
      createdAtUtc: DateTime.now().toUtc(),
      relativePath: relPath,
      thumbnailRelativePath: hasThumb ? thumbRelPath : '',
      caption: caption,
      sortOrder: sortOrder,
      durationSeconds: durationSeconds,
    );
  }

  Future<PropertyMediaItem> _importRawFile({
    required String propertyId,
    required String sourcePath,
    required String originalName,
    required String folder,
    required PropertyMediaType type,
    required String mimeType,
    required int sortOrder,
    String caption = '',
    int? durationSeconds,
    DocumentStatus? documentStatus,
  }) async {
    final id = _uuid.v4();
    final base = await _baseDir();
    final relDir = p.join('files', 'properties', propertyId, folder);
    final targetDir = Directory(p.join(base.path, relDir));
    if (!await targetDir.exists()) {
      await targetDir.create(recursive: true);
    }

    final cleanName = _safeFileName(originalName);
    final relPath = p.join(relDir, '${id}_$cleanName');
    final destFile = File(p.join(base.path, relPath));
    final copied = await File(sourcePath).copy(destFile.path);
    final length = await copied.length();

    return PropertyMediaItem(
      id: id,
      propertyId: propertyId,
      type: type,
      fileName: cleanName,
      mimeType: mimeType,
      sizeBytes: length,
      createdAtUtc: DateTime.now().toUtc(),
      relativePath: relPath,
      caption: caption,
      sortOrder: sortOrder,
      durationSeconds: durationSeconds,
      documentStatus: documentStatus,
    );
  }

  static img.Image _resizeLongEdge(img.Image image, int maxEdge) {
    final longest = image.width > image.height ? image.width : image.height;
    if (longest <= maxEdge) return image;
    if (image.width >= image.height) {
      return img.copyResize(image, width: maxEdge);
    }
    return img.copyResize(image, height: maxEdge);
  }

  static String _safeFileName(String raw, {String? fallbackExt}) {
    final base = p.basename(raw).trim();
    if (base.isEmpty) {
      return 'media_${DateTime.now().millisecondsSinceEpoch}${fallbackExt ?? ''}';
    }
    if (fallbackExt != null && p.extension(base).isEmpty) {
      return '$base$fallbackExt';
    }
    return base;
  }
}
