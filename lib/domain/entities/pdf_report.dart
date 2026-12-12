import 'package:flutter/foundation.dart';

/// Four PDF report formats supported in Batch 7 & `MASTER_SPEC.md` §14.
enum PdfReportType {
  single,
  compare,
  brochure,
  internal,
}

/// Selectable report fields covering public and private property data.
enum PdfFieldKey {
  name,
  location,
  area,
  askingPrice,
  unitPrice,
  guidelineValue,
  marketValue,
  bankLoan,
  facilities,
  documents,
  description,
  mapLink,
  videoThumbnail,
  ownerContact,
  remarks,
  negotiationPrice,
  brokerage,
}

/// Configuration state carried through the 4-step PDF wizard.
@immutable
class PdfReportConfig {
  const PdfReportConfig({
    required this.type,
    required this.selectedFields,
    required this.selectedPhotoIndices,
  });

  final PdfReportType type;
  final Set<PdfFieldKey> selectedFields;
  final List<int> selectedPhotoIndices;

  static const Set<PdfFieldKey> publicDefaults = <PdfFieldKey>{
    PdfFieldKey.name,
    PdfFieldKey.location,
    PdfFieldKey.area,
    PdfFieldKey.askingPrice,
    PdfFieldKey.unitPrice,
    PdfFieldKey.guidelineValue,
    PdfFieldKey.marketValue,
    PdfFieldKey.bankLoan,
    PdfFieldKey.facilities,
    PdfFieldKey.documents,
    PdfFieldKey.description,
    PdfFieldKey.mapLink,
    PdfFieldKey.videoThumbnail,
  };

  static const Set<PdfFieldKey> privateFields = <PdfFieldKey>{
    PdfFieldKey.ownerContact,
    PdfFieldKey.remarks,
    PdfFieldKey.negotiationPrice,
    PdfFieldKey.brokerage,
  };

  static int photoLimitFor(PdfReportType type) {
    return switch (type) {
      PdfReportType.single => 4,
      PdfReportType.brochure => 3,
      PdfReportType.internal => 4,
      PdfReportType.compare => 0,
    };
  }

  factory PdfReportConfig.forType(PdfReportType type) {
    final fields = Set<PdfFieldKey>.from(publicDefaults);
    if (type == PdfReportType.internal) {
      fields.addAll(privateFields);
    }
    return PdfReportConfig(
      type: type,
      selectedFields: fields,
      selectedPhotoIndices: photoLimitFor(type) > 0 ? const <int>[0] : const <int>[],
    );
  }

  PdfReportConfig copyWith({
    PdfReportType? type,
    Set<PdfFieldKey>? selectedFields,
    List<int>? selectedPhotoIndices,
  }) {
    return PdfReportConfig(
      type: type ?? this.type,
      selectedFields: selectedFields ?? this.selectedFields,
      selectedPhotoIndices: selectedPhotoIndices ?? this.selectedPhotoIndices,
    );
  }
}
