import '../entities/pdf_report.dart';

/// Central privacy enforcement for customer-facing vs. internal PDFs (`MASTER_SPEC.md` §14).
///
/// Customer PDFs (`single`, `compare`, `brochure`) can NEVER include owner phone/contact,
/// owner address, internal remarks, negotiation price, brokerage details, or other customers,
/// even if callers or persisted settings attempt to request them.
class PdfPrivacyPolicy {
  const PdfPrivacyPolicy();

  /// Fields strictly prohibited in any customer-facing PDF.
  static const Set<PdfFieldKey> customerForbiddenFields = <PdfFieldKey>{
    PdfFieldKey.ownerContact,
    PdfFieldKey.remarks,
    PdfFieldKey.negotiationPrice,
    PdfFieldKey.brokerage,
  };

  /// Fields required in all reports and locked on.
  static const Set<PdfFieldKey> mandatoryFields = <PdfFieldKey>{
    PdfFieldKey.name,
  };

  /// Returns true only if [type] permits confidential agent-only fields.
  bool allowsPrivateFields(PdfReportType type) =>
      type == PdfReportType.internal;

  /// Returns true if [field] is permitted for [type].
  bool isFieldAllowed(PdfReportType type, PdfFieldKey field) {
    if (allowsPrivateFields(type)) return true;
    return !customerForbiddenFields.contains(field);
  }

  /// Strips all forbidden private fields from [requestedFields] for customer PDFs
  /// and guarantees mandatory fields remain included.
  Set<PdfFieldKey> sanitizeFields(
    PdfReportType type,
    Iterable<PdfFieldKey> requestedFields,
  ) {
    final sanitized = <PdfFieldKey>{...mandatoryFields};
    for (final field in requestedFields) {
      if (isFieldAllowed(type, field)) {
        sanitized.add(field);
      }
    }
    return sanitized;
  }

  /// Sanitizes an entire [PdfReportConfig] before previewing, saving, printing, or sharing.
  PdfReportConfig sanitizeConfig(PdfReportConfig config) {
    final limit = PdfReportConfig.photoLimitFor(config.type);
    final sanitizedPhotos = limit == 0
        ? const <int>[]
        : config.selectedPhotoIndices.take(limit).toList();
    return PdfReportConfig(
      type: config.type,
      selectedFields: sanitizeFields(config.type, config.selectedFields),
      selectedPhotoIndices: sanitizedPhotos,
    );
  }

  /// Safe defaults for customer vs internal reports.
  Set<PdfFieldKey> safeDefaultFields(PdfReportType type) =>
      PdfReportConfig.forType(type).selectedFields;
}
