import 'dart:io';
import 'dart:typed_data';

import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/utils/area_converter.dart';
import '../../core/utils/money_formatter.dart';
import '../../domain/entities/media.dart';
import '../../domain/entities/pdf_report.dart';
import '../../domain/entities/property.dart';
import '../../domain/entities/property_enums.dart';
import '../../domain/services/pdf_privacy_policy.dart';
import 'media_storage_service.dart';

/// Builds A4 PDF bytes in pure Dart and handles offline save, print, and share.
class PdfGeneratorService {
  PdfGeneratorService({
    PdfPrivacyPolicy? privacyPolicy,
    MediaStorageService? mediaStorageService,
  })  : _privacyPolicy = privacyPolicy ?? const PdfPrivacyPolicy(),
        _mediaStorageService = mediaStorageService ?? MediaStorageService();

  final PdfPrivacyPolicy _privacyPolicy;
  final MediaStorageService _mediaStorageService;

  static final PdfColor _ink = PdfColor.fromInt(0xFF0F2342);
  static final PdfColor _inkMuted = PdfColor.fromInt(0xFF5B6B82);
  static final PdfColor _line = PdfColor.fromInt(0xFFE3E8EF);
  static final PdfColor _brand = PdfColor.fromInt(0xFF1B4DB1);
  static final PdfColor _placeholder = PdfColor.fromInt(0xFFE9EDF3);
  static final PdfColor _warn = PdfColor.fromInt(0xFFC53030);

  /// Sanitizes currency symbols for built-in PDF Helvetica font (`₹` -> `Rs. `).
  static String _pdfSafe(String text) => text.replaceAll('₹', 'Rs. ');

  static String buildFileName({
    required PdfReportType type,
    PropertyEntity? primaryProperty,
    int compareCount = 0,
  }) {
    if (type == PdfReportType.compare) {
      return 'Comparison-$compareCount-properties.pdf';
    }
    final code = primaryProperty?.code ?? 'MYHOME';
    return switch (type) {
      PdfReportType.brochure => '$code-brochure.pdf',
      PdfReportType.internal => '$code-internal-CONFIDENTIAL.pdf',
      _ => '$code-report.pdf',
    };
  }

  /// Generates sanitized A4 PDF bytes for single, brochure, internal, or comparison reports.
  Future<Uint8List> generatePdfBytes({
    required PdfReportConfig config,
    required List<PropertyEntity> properties,
    List<PropertyMediaItem> propertyPhotos = const <PropertyMediaItem>[],
    String agentName = 'Karthik',
    String agentPhone = '98400 12345',
  }) async {
    final safeConfig = _privacyPolicy.sanitizeConfig(config);
    final allowed = safeConfig.selectedFields;
    final isInternal = safeConfig.type == PdfReportType.internal;
    final dateStr = DateFormat('dd MMM yyyy').format(DateTime.now().toLocal());

    final loadedImages = <int, pw.MemoryImage>{};
    for (final idx in safeConfig.selectedPhotoIndices) {
      if (idx >= 0 && idx < propertyPhotos.length) {
        final rel = propertyPhotos[idx].relativePath;
        if (rel.isNotEmpty) {
          final f = await _mediaStorageService.resolveRelativeFile(rel);
          if (await f.exists()) {
            loadedImages[idx] = pw.MemoryImage(await f.readAsBytes());
          }
        }
      }
    }

    final doc = pw.Document(title: 'MY HOME Report', author: agentName);
    final pageTheme = pw.PageTheme(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.all(28),
    );

    if (safeConfig.type == PdfReportType.compare) {
      doc.addPage(
        pw.MultiPage(
          pageTheme: pageTheme,
          header: (_) => _buildHeader(
            label: 'Property comparison',
            isInternal: false,
          ),
          footer: (ctx) => _buildFooter(ctx.pageNumber, ctx.pagesCount, dateStr),
          build: (_) => _buildCompareContent(properties, allowed),
        ),
      );
    } else if (safeConfig.type == PdfReportType.brochure && properties.isNotEmpty) {
      final p = properties.first;
      final heroIdx = safeConfig.selectedPhotoIndices.isNotEmpty
          ? safeConfig.selectedPhotoIndices.first
          : 0;
      doc.addPage(
        pw.Page(
          pageTheme: pageTheme,
          build: (_) => _buildBrochurePage(
            p: p,
            allowed: allowed,
            heroImage: loadedImages[heroIdx],
            agentName: agentName,
            agentPhone: agentPhone,
            dateStr: dateStr,
          ),
        ),
      );
    } else if (properties.isNotEmpty) {
      final p = properties.first;
      final heroIdx = safeConfig.selectedPhotoIndices.isNotEmpty
          ? safeConfig.selectedPhotoIndices.first
          : 0;
      doc.addPage(
        pw.Page(
          pageTheme: pageTheme,
          build: (_) => _buildCoverPage(
            p: p,
            allowed: allowed,
            isInternal: isInternal,
            heroImage: loadedImages[heroIdx],
            dateStr: dateStr,
          ),
        ),
      );
      doc.addPage(
        pw.Page(
          pageTheme: pageTheme,
          build: (_) => _buildDetailsPage(
            p: p,
            allowed: allowed,
            isInternal: isInternal,
            dateStr: dateStr,
          ),
        ),
      );
    }

    return doc.save();
  }

  /// Saves generated PDF bytes to `<appDocDir>/Documents/MY HOME/<filename>`.
  Future<File> saveToAppDocuments({
    required Uint8List bytes,
    required String fileName,
  }) async {
    final base = await getApplicationDocumentsDirectory();
    final dir = Directory(p.join(base.path, 'Documents', 'MY HOME'));
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    final outFile = File(p.join(dir.path, fileName));
    await outFile.writeAsBytes(bytes, flush: true);
    return outFile;
  }

  /// Opens the system print dialog with generated PDF bytes.
  Future<bool> printPdf({
    required Uint8List bytes,
    required String fileName,
  }) {
    return Printing.layoutPdf(
      name: fileName,
      onLayout: (_) async => bytes,
    );
  }

  /// Writes temporary PDF and shares via native Android share sheet (`ShareResultStatus.success`).
  Future<ShareResult> sharePdf({
    required Uint8List bytes,
    required String fileName,
  }) async {
    final temp = await getTemporaryDirectory();
    final outFile = File(p.join(temp.path, fileName));
    await outFile.writeAsBytes(bytes, flush: true);
    return SharePlus.instance.share(
      ShareParams(
        files: <XFile>[XFile(outFile.path, mimeType: 'application/pdf')],
        subject: fileName,
      ),
    );
  }

  pw.Widget _buildHeader({required String label, required bool isInternal}) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.stretch,
      children: [
        if (isInternal)
          pw.Container(
            color: _warn,
            padding: const pw.EdgeInsets.symmetric(vertical: 4),
            margin: const pw.EdgeInsets.only(bottom: 8),
            alignment: pw.Alignment.center,
            child: pw.Text(
              'CONFIDENTIAL - INTERNAL USE ONLY',
              style: pw.TextStyle(
                color: PdfColors.white,
                fontSize: 9,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
          ),
        pw.Container(
          padding: const pw.EdgeInsets.only(bottom: 8),
          decoration: pw.BoxDecoration(
            border: pw.Border(bottom: pw.BorderSide(color: _brand, width: 2)),
          ),
          child: pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Row(
                children: [
                  pw.Container(
                    width: 14,
                    height: 14,
                    decoration: pw.BoxDecoration(
                      color: _brand,
                      borderRadius: pw.BorderRadius.circular(3),
                    ),
                  ),
                  pw.SizedBox(width: 6),
                  pw.Text(
                    'MY HOME',
                    style: pw.TextStyle(
                      fontSize: 12,
                      fontWeight: pw.FontWeight.bold,
                      color: _ink,
                    ),
                  ),
                ],
              ),
              pw.Text(label, style: pw.TextStyle(fontSize: 10, color: _inkMuted)),
            ],
          ),
        ),
        pw.SizedBox(height: 12),
      ],
    );
  }

  pw.Widget _buildFooter(int page, int total, String dateStr) {
    return pw.Container(
      padding: const pw.EdgeInsets.only(top: 6),
      decoration: pw.BoxDecoration(
        border: pw.Border(top: pw.BorderSide(color: _line)),
      ),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(
            'MY HOME · Your Property. Your Records. Your Business.',
            style: pw.TextStyle(fontSize: 8, color: _inkMuted),
          ),
          pw.Text(
            'Page $page of $total · Generated $dateStr',
            style: pw.TextStyle(fontSize: 8, color: _inkMuted),
          ),
        ],
      ),
    );
  }

  pw.Widget _buildCoverPage({
    required PropertyEntity p,
    required Set<PdfFieldKey> allowed,
    required bool isInternal,
    required pw.MemoryImage? heroImage,
    required String dateStr,
  }) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        _buildHeader(
          label: isInternal ? 'Internal property record' : 'Property report',
          isInternal: isInternal,
        ),
        pw.Text(
          p.name,
          style: pw.TextStyle(
            fontSize: 20,
            fontWeight: pw.FontWeight.bold,
            color: _ink,
          ),
        ),
        pw.SizedBox(height: 4),
        pw.Text(
          allowed.contains(PdfFieldKey.location)
              ? '${p.locationDisplay} · ${p.code}'
              : p.code,
          style: pw.TextStyle(fontSize: 11, color: _inkMuted),
        ),
        pw.SizedBox(height: 12),
        if (heroImage != null)
          pw.Container(
            height: 220,
            width: double.infinity,
            child: pw.Image(heroImage, fit: pw.BoxFit.cover),
          )
        else
          pw.Container(
            height: 180,
            width: double.infinity,
            color: _placeholder,
            alignment: pw.Alignment.center,
            child: pw.Text(
              'Property Photo',
              style: pw.TextStyle(color: _inkMuted, fontSize: 11),
            ),
          ),
        pw.SizedBox(height: 16),
        if (allowed.contains(PdfFieldKey.askingPrice)) ...[
          pw.Text('Asking price', style: pw.TextStyle(color: _inkMuted, fontSize: 10)),
          pw.Text(
            _pdfSafe(MoneyFormatter.formatPaise(p.askingPricePaise)),
            style: pw.TextStyle(
              fontSize: 22,
              fontWeight: pw.FontWeight.bold,
              color: _ink,
            ),
          ),
        ],
        if (allowed.contains(PdfFieldKey.unitPrice))
          pw.Text(
            _pdfSafe(_unitSummaryText(p)),
            style: pw.TextStyle(fontSize: 10, color: _inkMuted),
          ),
        if (allowed.contains(PdfFieldKey.area)) ...[
          pw.SizedBox(height: 12),
          pw.Text(
            'Area',
            style: pw.TextStyle(
              fontSize: 12,
              fontWeight: pw.FontWeight.bold,
              color: _ink,
            ),
          ),
          pw.Text(
            _areaSummaryText(p),
            style: pw.TextStyle(fontSize: 11, color: _ink),
          ),
        ],
        pw.Spacer(),
        _buildFooter(1, 2, dateStr),
      ],
    );
  }

  pw.Widget _buildDetailsPage({
    required PropertyEntity p,
    required Set<PdfFieldKey> allowed,
    required bool isInternal,
    required String dateStr,
  }) {
    final publicRows = <(String, String)>[
      if (allowed.contains(PdfFieldKey.location)) ('Location', p.locationDisplay),
      if (allowed.contains(PdfFieldKey.area)) ('Area', _areaSummaryText(p)),
      if (allowed.contains(PdfFieldKey.askingPrice))
        ('Asking price', _pdfSafe(MoneyFormatter.formatPaise(p.askingPricePaise))),
      if (allowed.contains(PdfFieldKey.unitPrice))
        ('Price per unit', _pdfSafe(_unitSummaryText(p))),
      if (allowed.contains(PdfFieldKey.facilities) && p.facilities.isNotEmpty)
        ('Facilities', p.facilities.join(', ')),
      if (allowed.contains(PdfFieldKey.documents) && p.documents.isNotEmpty)
        (
          'Legal documents',
          p.documents.entries.map((e) => '${e.key}: ${e.value.name}').join(' · '),
        ),
      if (allowed.contains(PdfFieldKey.description))
        ('Description', '${p.category.name} · Facing ${p.facing.name}'),
    ];

    final privateRows = <(String, String)>[
      if (isInternal && allowed.contains(PdfFieldKey.ownerContact))
        ('Owner', '${p.ownerName} · ${p.ownerPhone}'),
      if (isInternal &&
          allowed.contains(PdfFieldKey.negotiationPrice) &&
          p.negotiationPricePaise != null)
        (
          'Negotiation price',
          _pdfSafe(MoneyFormatter.formatPaise(p.negotiationPricePaise!)),
        ),
      if (isInternal && allowed.contains(PdfFieldKey.brokerage))
        (
          'Brokerage',
          '${p.brokeragePercent}% · ${_pdfSafe(MoneyFormatter.formatPaise(p.expectedBrokeragePaise))}',
        ),
      if (isInternal && allowed.contains(PdfFieldKey.remarks))
        (
          'Remarks',
          p.internalRemarks.isEmpty ? '-' : _pdfSafe(p.internalRemarks),
        ),
    ];

    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        _buildHeader(label: p.code, isInternal: isInternal),
        pw.Text(
          'Details',
          style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold, color: _ink),
        ),
        pw.SizedBox(height: 6),
        pw.Table(
          children: publicRows
              .map(
                (r) => pw.TableRow(
                  decoration: pw.BoxDecoration(
                    border: pw.Border(bottom: pw.BorderSide(color: _line)),
                  ),
                  children: [
                    pw.Padding(
                      padding: const pw.EdgeInsets.symmetric(vertical: 5),
                      child: pw.Text(
                        r.$1,
                        style: pw.TextStyle(
                          fontSize: 10,
                          fontWeight: pw.FontWeight.bold,
                          color: _inkMuted,
                        ),
                      ),
                    ),
                    pw.Padding(
                      padding: const pw.EdgeInsets.symmetric(vertical: 5),
                      child: pw.Text(
                        r.$2,
                        style: pw.TextStyle(fontSize: 10, color: _ink),
                      ),
                    ),
                  ],
                ),
              )
              .toList(),
        ),
        if (isInternal && privateRows.isNotEmpty) ...[
          pw.SizedBox(height: 14),
          pw.Container(
            padding: const pw.EdgeInsets.all(10),
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: _warn),
              borderRadius: pw.BorderRadius.circular(4),
            ),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  'Internal. Not for customers',
                  style: pw.TextStyle(
                    fontSize: 10,
                    fontWeight: pw.FontWeight.bold,
                    color: _warn,
                  ),
                ),
                pw.SizedBox(height: 6),
                ...privateRows.map(
                  (r) => pw.Padding(
                    padding: const pw.EdgeInsets.only(bottom: 4),
                    child: pw.Text(
                      '${r.$1}: ${r.$2}',
                      style: pw.TextStyle(fontSize: 10, color: _ink),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
        pw.Spacer(),
        _buildFooter(2, 2, dateStr),
      ],
    );
  }

  pw.Widget _buildBrochurePage({
    required PropertyEntity p,
    required Set<PdfFieldKey> allowed,
    required pw.MemoryImage? heroImage,
    required String agentName,
    required String agentPhone,
    required String dateStr,
  }) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        _buildHeader(label: 'Property brochure', isInternal: false),
        if (heroImage != null)
          pw.Container(
            height: 160,
            width: double.infinity,
            child: pw.Image(heroImage, fit: pw.BoxFit.cover),
          )
        else
          pw.Container(
            height: 150,
            width: double.infinity,
            color: _placeholder,
            alignment: pw.Alignment.center,
            child: pw.Text('Hero Photo', style: pw.TextStyle(color: _inkMuted)),
          ),
        pw.SizedBox(height: 12),
        pw.Text(
          p.name,
          style: pw.TextStyle(
            fontSize: 20,
            fontWeight: pw.FontWeight.bold,
            color: _ink,
          ),
        ),
        if (allowed.contains(PdfFieldKey.location))
          pw.Text(
            p.locationDisplay,
            style: pw.TextStyle(fontSize: 11, color: _inkMuted),
          ),
        if (allowed.contains(PdfFieldKey.askingPrice)) ...[
          pw.SizedBox(height: 8),
          pw.Text(
            _pdfSafe(MoneyFormatter.formatPaise(p.askingPricePaise)),
            style: pw.TextStyle(
              fontSize: 22,
              fontWeight: pw.FontWeight.bold,
              color: _ink,
            ),
          ),
        ],
        if (allowed.contains(PdfFieldKey.unitPrice))
          pw.Text(
            _pdfSafe(_unitSummaryText(p)),
            style: pw.TextStyle(fontSize: 10, color: _inkMuted),
          ),
        if (allowed.contains(PdfFieldKey.area)) ...[
          pw.SizedBox(height: 10),
          pw.Text('Area: ${_areaSummaryText(p)}', style: pw.TextStyle(fontSize: 11)),
        ],
        if (allowed.contains(PdfFieldKey.facilities) && p.facilities.isNotEmpty) ...[
          pw.SizedBox(height: 8),
          pw.Text(
            'Facilities: ${p.facilities.join(', ')}',
            style: pw.TextStyle(fontSize: 10, color: _ink),
          ),
        ],
        pw.SizedBox(height: 12),
        pw.Container(
          padding: const pw.EdgeInsets.all(10),
          decoration: pw.BoxDecoration(
            border: pw.Border.all(color: _brand),
            borderRadius: pw.BorderRadius.circular(4),
          ),
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(
                'Enquiries',
                style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold),
              ),
              pw.Text(
                '$agentName · MY HOME · $agentPhone',
                style: pw.TextStyle(fontSize: 10, color: _ink),
              ),
            ],
          ),
        ),
        pw.Spacer(),
        _buildFooter(1, 1, dateStr),
      ],
    );
  }

  List<pw.Widget> _buildCompareContent(
    List<PropertyEntity> items,
    Set<PdfFieldKey> allowed,
  ) {
    final headers = <String>['', ...items.map((p) => '${p.code}\n${p.name}')];
    final rows = <List<String>>[
      if (allowed.contains(PdfFieldKey.location))
        ['Location', ...items.map((p) => p.locationDisplay)],
      if (allowed.contains(PdfFieldKey.area))
        ['Area', ...items.map(_areaSummaryText)],
      if (allowed.contains(PdfFieldKey.askingPrice))
        [
          'Asking price',
          ...items.map((p) => _pdfSafe(MoneyFormatter.formatPaise(p.askingPricePaise))),
        ],
      if (allowed.contains(PdfFieldKey.unitPrice))
        ['Price per unit', ...items.map((p) => _pdfSafe(_unitSummaryText(p)))],
    ];

    return <pw.Widget>[
      pw.Text(
        'Comparison of ${items.length} properties',
        style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold, color: _ink),
      ),
      pw.SizedBox(height: 10),
      pw.TableHelper.fromTextArray(
        headers: headers,
        data: rows,
        headerStyle: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold, color: _ink),
        cellStyle: pw.TextStyle(fontSize: 9, color: _ink),
        border: pw.TableBorder.all(color: _line),
      ),
    ];
  }

  static String _areaSummaryText(PropertyEntity p) {
    final val = AreaConverter.formatUnitValue(p.effectiveAreaSqFtX100, p.primaryUnit);
    return '$val ${p.primaryUnit.name}';
  }

  static String _unitSummaryText(PropertyEntity p) {
    final sqFt = AreaConverter.fromCanonical(p.effectiveAreaSqFtX100, AreaUnit.sqft);
    if (sqFt <= 0) return '';
    final perSqFt = (p.askingPricePaise / sqFt).round();
    return '${MoneyFormatter.formatFullPaise(perSqFt)} per sq.ft';
  }
}
