import 'package:flutter/foundation.dart';

import 'property_enums.dart';

/// Supported media item types stored for a property.
enum PropertyMediaType {
  photo,
  video,
  document,
}

/// Offline-first media or PDF document metadata attached to a property.
///
/// Only paths and metadata are persisted; binary files live in app-private storage.
@immutable
class PropertyMediaItem {
  const PropertyMediaItem({
    required this.id,
    required this.propertyId,
    required this.type,
    required this.fileName,
    required this.mimeType,
    required this.sizeBytes,
    required this.createdAtUtc,
    this.relativePath = '',
    this.thumbnailRelativePath = '',
    this.caption = '',
    this.sortOrder = 0,
    this.isCover = false,
    this.isMissing = false,
    this.durationSeconds,
    this.documentStatus,
  });

  final String id;
  final String propertyId;
  final PropertyMediaType type;
  final String fileName;
  final String mimeType;
  final int sizeBytes;
  final DateTime createdAtUtc;
  final String relativePath;
  final String thumbnailRelativePath;
  final String caption;
  final int sortOrder;
  final bool isCover;
  final bool isMissing;
  final int? durationSeconds;
  final DocumentStatus? documentStatus;

  /// Human-readable file size (`18.4 MB`, `512 KB`).
  String get formattedSize {
    if (sizeBytes >= 1024 * 1024) {
      return '${(sizeBytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    }
    if (sizeBytes >= 1024) {
      return '${(sizeBytes / 1024).toStringAsFixed(0)} KB';
    }
    return '$sizeBytes B';
  }

  /// Human-readable duration in `m:ss` format.
  String get formattedDuration => formatSeconds(durationSeconds ?? 0);

  /// Formats whole seconds into `m:ss`.
  static String formatSeconds(int totalSeconds) {
    final safe = totalSeconds < 0 ? 0 : totalSeconds;
    final mins = safe ~/ 60;
    final secs = (safe % 60).toString().padLeft(2, '0');
    return '$mins:$secs';
  }

  /// Title without `.mp4` / extension for video player display.
  String get baseTitle {
    final dot = fileName.lastIndexOf('.');
    return dot > 0 ? fileName.substring(0, dot) : fileName;
  }

  PropertyMediaItem copyWith({
    String? id,
    String? propertyId,
    PropertyMediaType? type,
    String? fileName,
    String? mimeType,
    int? sizeBytes,
    DateTime? createdAtUtc,
    String? relativePath,
    String? thumbnailRelativePath,
    String? caption,
    int? sortOrder,
    bool? isCover,
    bool? isMissing,
    int? durationSeconds,
    DocumentStatus? documentStatus,
  }) {
    return PropertyMediaItem(
      id: id ?? this.id,
      propertyId: propertyId ?? this.propertyId,
      type: type ?? this.type,
      fileName: fileName ?? this.fileName,
      mimeType: mimeType ?? this.mimeType,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      relativePath: relativePath ?? this.relativePath,
      thumbnailRelativePath:
          thumbnailRelativePath ?? this.thumbnailRelativePath,
      caption: caption ?? this.caption,
      sortOrder: sortOrder ?? this.sortOrder,
      isCover: isCover ?? this.isCover,
      isMissing: isMissing ?? this.isMissing,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      documentStatus: documentStatus ?? this.documentStatus,
    );
  }
}

/// Aggregated media view model for a property.
@immutable
class PropertyMediaBundle {
  const PropertyMediaBundle({
    required this.photos,
    required this.videos,
    required this.documents,
    this.availableStorageMb,
  });

  final List<PropertyMediaItem> photos;
  final List<PropertyMediaItem> videos;
  final List<PropertyMediaItem> documents;
  final int? availableStorageMb;

  static const int lowStorageThresholdMb = 250;

  List<PropertyMediaItem> get allItems => <PropertyMediaItem>[
        ...photos,
        ...videos,
        ...documents,
      ];

  List<PropertyMediaItem> get missingItems =>
      allItems.where((e) => e.isMissing).toList();

  int get missingCount => missingItems.length;

  bool get isEmpty => photos.isEmpty && videos.isEmpty && documents.isEmpty;

  bool get isLowStorage =>
      availableStorageMb != null &&
      availableStorageMb! < lowStorageThresholdMb;
}
