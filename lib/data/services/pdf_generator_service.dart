import 'dart:io';
import 'dart:isolate';

import 'package:flutter/services.dart';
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

/// Builds A4 PDF bytes in a background isolate and handles offline save, print, and share.
class PdfGeneratorService {
  PdfGeneratorService({
    PdfPrivacyPolicy? privacyPolicy,
    MediaStorageService? mediaStorageService,
    this.useBackgroundIsolate = true,
  })  : _privacyPolicy = privacyPolicy ?? const PdfPrivacyPolicy(),
        _mediaStorageService = mediaStorageService ?? MediaStorageService();

  final PdfPrivacyPolicy _privacyPolicy;
  final MediaStorageService _mediaStorageService;
  final bool useBackgroundIsolate;

  static final PdfColor _ink = PdfColor.fromInt(0xFF0F2342);
  static final PdfColor _inkMuted = PdfColor.fromInt(0xFF5B6B82);
  static final PdfColor _line = PdfColor.fromInt(0xFFE3E8EF);
  static final PdfColor _brand = PdfColor.fromInt(0xFF1B4DB1);
  static final PdfColor _placeholder = PdfColor.fromInt(0xFFE9EDF3);
  static final PdfColor _warn = PdfColor.fromInt(0xFFC53030);

  /// Sanitizes currency symbols for built-in PDF Helvetica font (`₹` -> `Rs. `).
  static String _pdfText(String text, {required bool hasUnicodeFont}) =>
      hasUnicodeFont ? text : text.replaceAll('₹', 'Rs. ');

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

  Future<({Uint8List? regular, Uint8List? bold, Uint8List? tamil})>
      _loadBundledFontBytes() async {
    Future<Uint8List?> loadAsset(String path) async {
      try {
        final data = await rootBundle.load(path);
        return data.buffer.asUint8List(
          data.offsetInBytes,
          data.lengthInBytes,
        );
      } catch (_) {
        return null;
      }
    }

    final regular = await loadAsset('assets/fonts/NotoSans-Regular.ttf');
    final bold = await loadAsset('assets/fonts/NotoSans-Bold.ttf');
    final tamil = await loadAsset('assets/fonts/NotoSansTamil-Regular.ttf');
    return (regular: regular, bold: bold, tamil: tamil);
  }

  /// Generates sanitized A4 PDF bytes in a background isolate.
  Future<Uint8List> generatePdfBytes({
    required PdfReportConfig config,
    required List<PropertyEntity> properties,
    List<PropertyMediaItem> propertyPhotos = const <PropertyMediaItem>[],
    List<PropertyMediaItem> propertyVideos = const <PropertyMediaItem>[],
    String agentName = 'Karthik Raman Properties',
    String agentTagline = '',
    String agentPhone = '98400 12345',
    String? agentLogoPath,
    bool showMyHomeMark = true,
  }) async {
    final safeConfig = _privacyPolicy.sanitizeConfig(config);
    final allowed = safeConfig.selectedFields;
    final isInternal = safeConfig.type == PdfReportType.internal;
    final dateStr = DateFormat('dd MMM yyyy').format(DateTime.now().toLocal());

    final loadedPhotoBytes = <int, Uint8List>{};
    for (final idx in safeConfig.selectedPhotoIndices) {
      if (idx >= 0 && idx < propertyPhotos.length) {
        final rel = propertyPhotos[idx].relativePath;
        if (rel.isNotEmpty) {
          final f = await _mediaStorageService.resolveRelativeFile(rel);
          if (await f.exists()) {
            loadedPhotoBytes[idx] = await f.readAsBytes();
          }
        }
      }
    }

    Uint8List? videoThumbBytes;
    final hasVideo = propertyVideos.isNotEmpty;
    if (allowed.contains(PdfFieldKey.videoThumbnail) && hasVideo) {
      final firstVid = propertyVideos.firstWhere(
        (v) => !v.isMissing && v.thumbnailRelativePath.isNotEmpty,
        orElse: () => propertyVideos.first,
      );
      if (firstVid.thumbnailRelativePath.isNotEmpty) {
        final f = await _mediaStorageService.resolveRelativeFile(
          firstVid.thumbnailRelativePath,
        );
        if (await f.exists()) {
          videoThumbBytes = await f.readAsBytes();
        }
      }
    }

    Uint8List? logoBytes;
    if (agentLogoPath != null && agentLogoPath.trim().isNotEmpty) {
      final logoFile = File(agentLogoPath.trim());
      if (await logoFile.exists()) {
        logoBytes = await logoFile.readAsBytes();
      }
    }

    final fontBytes = useBackgroundIsolate
        ? await _loadBundledFontBytes()
        : (regular: null, bold: null, tamil: null);

    Future<Uint8List> buildBytes() => _renderPdfDocumentSync(
          safeConfig: safeConfig,
          allowed: allowed,
          isInternal: isInternal,
          dateStr: dateStr,
          properties: properties,
          loadedPhotoBytes: loadedPhotoBytes,
          hasVideo: hasVideo,
          videoThumbBytes: videoThumbBytes,
          agentName: agentName,
          agentTagline: agentTagline,
          agentPhone: agentPhone,
          logoBytes: logoBytes,
          showMyHomeMark: showMyHomeMark,
          regularFontBytes: fontBytes.regular,
          boldFontBytes: fontBytes.bold,
          tamilFontBytes: fontBytes.tamil,
        );

    return useBackgroundIsolate ? Isolate.run(buildBytes) : buildBytes();
  }

  static Future<Uint8List> _renderPdfDocumentSync({
    required PdfReportConfig safeConfig,
    required Set<PdfFieldKey> allowed,
    required bool isInternal,
    required String dateStr,
    required List<PropertyEntity> properties,
    required Map<int, Uint8List> loadedPhotoBytes,
    required bool hasVideo,
    required Uint8List? videoThumbBytes,
    required String agentName,
    required String agentTagline,
    required String agentPhone,
    required Uint8List? logoBytes,
    required bool showMyHomeMark,
    required Uint8List? regularFontBytes,
    required Uint8List? boldFontBytes,
    required Uint8List? tamilFontBytes,
  }) async {
    pw.ThemeData? theme;
    var hasUnicodeFont = false;
    if (regularFontBytes != null && boldFontBytes != null) {
      final baseFont = pw.Font.ttf(ByteData.sublistView(regularFontBytes));
      final boldFont = pw.Font.ttf(ByteData.sublistView(boldFontBytes));
      final fallbacks = <pw.Font>[
        if (tamilFontBytes != null)
          pw.Font.ttf(ByteData.sublistView(tamilFontBytes)),
      ];
      theme = pw.ThemeData.withFont(
        base: baseFont,
        bold: boldFont,
        fontFallback: fallbacks,
      );
      hasUnicodeFont = true;
    }

    final loadedImages = <int, pw.MemoryImage>{
      for (final e in loadedPhotoBytes.entries) e.key: pw.MemoryImage(e.value),
    };
    final videoThumbImage =
        videoThumbBytes != null ? pw.MemoryImage(videoThumbBytes) : null;
    final logoImage = logoBytes != null ? pw.MemoryImage(logoBytes) : null;

    final doc = pw.Document(
      title: 'MY HOME Report',
      author: agentName,
      theme: theme,
    );
    final pageTheme = pw.PageTheme(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.all(28),
      theme: theme,
    );

    if (safeConfig.type == PdfReportType.compare) {
      doc.addPage(
        pw.MultiPage(
          pageTheme: pageTheme,
          header: (_) => _buildHeader(
            label: 'Property comparison',
            isInternal: false,
            agentName: agentName,
            logoImage: logoImage,
            showMyHomeMark: showMyHomeMark,
            hasUnicodeFont: hasUnicodeFont,
          ),
          footer: (ctx) => _buildFooter(
            ctx.pageNumber,
            ctx.pagesCount,
            dateStr,
            agentName: agentName,
            agentPhone: agentPhone,
            hasUnicodeFont: hasUnicodeFont,
          ),
          build: (_) => _buildCompareContent(
            properties,
            allowed,
            hasUnicodeFont: hasUnicodeFont,
          ),
        ),
      );
    } else if (safeConfig.type == PdfReportType.brochure &&
        properties.isNotEmpty) {
      final p = properties.first;
      final heroIdx = safeConfig.selectedPhotoIndices.isNotEmpty
          ? safeConfig.selectedPhotoIndices.first
          : 0;
      final extraImages = safeConfig.selectedPhotoIndices
          .skip(1)
          .map((idx) => loadedImages[idx])
          .whereType<pw.MemoryImage>()
          .toList(growable: false);
      doc.addPage(
        pw.Page(
          pageTheme: pageTheme,
          build: (_) => _buildBrochurePage(
            p: p,
            allowed: allowed,
            heroImage: loadedImages[heroIdx],
            extraImages: extraImages,
            hasVideo: hasVideo,
            videoThumbImage: videoThumbImage,
            agentName: agentName,
            agentTagline: agentTagline,
            agentPhone: agentPhone,
            logoImage: logoImage,
            showMyHomeMark: showMyHomeMark,
            dateStr: dateStr,
            hasUnicodeFont: hasUnicodeFont,
          ),
        ),
      );
    } else if (properties.isNotEmpty) {
      final p = properties.first;
      final heroIdx = safeConfig.selectedPhotoIndices.isNotEmpty
          ? safeConfig.selectedPhotoIndices.first
          : 0;
      final extraImages = safeConfig.selectedPhotoIndices
          .skip(1)
          .map((idx) => loadedImages[idx])
          .whereType<pw.MemoryImage>()
          .toList(growable: false);
      doc.addPage(
        pw.Page(
          pageTheme: pageTheme,
          build: (_) => _buildCoverPage(
            p: p,
            allowed: allowed,
            isInternal: isInternal,
            heroImage: loadedImages[heroIdx],
            agentName: agentName,
            agentPhone: agentPhone,
            logoImage: logoImage,
            showMyHomeMark: showMyHomeMark,
            dateStr: dateStr,
            hasUnicodeFont: hasUnicodeFont,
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
            extraImages: extraImages,
            hasVideo: hasVideo,
            videoThumbImage: videoThumbImage,
            agentName: agentName,
            agentPhone: agentPhone,
            logoImage: logoImage,
            showMyHomeMark: showMyHomeMark,
            dateStr: dateStr,
            hasUnicodeFont: hasUnicodeFont,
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

  /// Writes temporary PDF and shares it alongside any optional extra files (`ShareResultStatus.success`).
  Future<ShareResult> sharePdf({
    required Uint8List bytes,
    required String fileName,
    List<String> extraFilePaths = const <String>[],
  }) async {
    final temp = await getTemporaryDirectory();
    final outFile = File(p.join(temp.path, fileName));
    await outFile.writeAsBytes(bytes, flush: true);
    final files = <XFile>[
      XFile(outFile.path, mimeType: 'application/pdf'),
      for (final path in extraFilePaths)
        if (File(path).existsSync()) XFile(path),
    ];
    return SharePlus.instance.share(
      ShareParams(
        files: files,
        subject: fileName,
      ),
    );
  }

  static pw.Widget _buildHeader({
    required String label,
    required bool isInternal,
    required String agentName,
    required pw.MemoryImage? logoImage,
    required bool showMyHomeMark,
    required bool hasUnicodeFont,
  }) {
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
                  if (logoImage != null)
                    pw.Container(
                      width: 20,
                      height: 20,
                      child: pw.Image(logoImage, fit: pw.BoxFit.cover),
                    )
                  else if (showMyHomeMark)
                    _buildMyHomePdfMark(size: 16),
                  if (logoImage != null || showMyHomeMark) pw.SizedBox(width: 6),
                  pw.Text(
                    _pdfText(
                      showMyHomeMark ? 'MY HOME · $agentName' : agentName,
                      hasUnicodeFont: hasUnicodeFont,
                    ),
                    style: pw.TextStyle(
                      fontSize: 11,
                      fontWeight: pw.FontWeight.bold,
                      color: _ink,
                    ),
                  ),
                ],
              ),
              pw.Text(
                _pdfText(label, hasUnicodeFont: hasUnicodeFont),
                style: pw.TextStyle(fontSize: 10, color: _inkMuted),
              ),
            ],
          ),
        ),
        pw.SizedBox(height: 12),
      ],
    );
  }

  static pw.Widget _buildMyHomePdfMark({double size = 16}) {
    return pw.CustomPaint(
      size: PdfPoint(size, size),
      painter: (canvas, pt) {
        final s = pt.x / 96.0;
        // Rounded square #1B4DB1
        canvas
          ..setFillColor(_brand)
          ..drawRRect(0, 0, pt.x, pt.y, 22 * s, 22 * s)
          ..fillPath();

        // Map SVG (x, y) inside 96x96 top-down to PDF bottom-up coords
        double px(double x) => (12.0 + x * 1.5) * s;
        double py(double y) => pt.y - (12.0 + y * 1.5) * s;

        canvas
          ..setStrokeColor(PdfColors.white)
          ..setLineWidth(4.0 * 1.5 * s)
          ..setLineJoin(PdfLineJoin.round)
          ..setLineCap(PdfLineCap.round)
          ..moveTo(px(8), py(40))
          ..lineTo(px(8), py(16))
          ..lineTo(px(16), py(8))
          ..lineTo(px(24), py(16))
          ..lineTo(px(32), py(8))
          ..lineTo(px(40), py(16))
          ..lineTo(px(40), py(40))
          ..closePath()
          ..strokePath();

        canvas
          ..setFillColor(PdfColors.white)
          ..drawRRect(
            px(21),
            py(40),
            6.0 * 1.5 * s,
            12.0 * 1.5 * s,
            1.5 * 1.5 * s,
            1.5 * 1.5 * s,
          )
          ..fillPath();
      },
    );
  }

  static pw.Widget _buildFooter(
    int page,
    int total,
    String dateStr, {
    required String agentName,
    required String agentPhone,
    required bool hasUnicodeFont,
  }) {
    return pw.Container(
      padding: const pw.EdgeInsets.only(top: 6),
      decoration: pw.BoxDecoration(
        border: pw.Border(top: pw.BorderSide(color: _line)),
      ),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(
            _pdfText(
              'MY HOME · $agentName · $agentPhone',
              hasUnicodeFont: hasUnicodeFont,
            ),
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

  static pw.Widget _buildCoverPage({
    required PropertyEntity p,
    required Set<PdfFieldKey> allowed,
    required bool isInternal,
    required pw.MemoryImage? heroImage,
    required String agentName,
    required String agentPhone,
    required pw.MemoryImage? logoImage,
    required bool showMyHomeMark,
    required String dateStr,
    required bool hasUnicodeFont,
  }) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        _buildHeader(
          label: isInternal ? 'Internal property record' : 'Property report',
          isInternal: isInternal,
          agentName: agentName,
          logoImage: logoImage,
          showMyHomeMark: showMyHomeMark,
          hasUnicodeFont: hasUnicodeFont,
        ),
        pw.Text(
          _pdfText(p.name, hasUnicodeFont: hasUnicodeFont),
          style: pw.TextStyle(
            fontSize: 20,
            fontWeight: pw.FontWeight.bold,
            color: _ink,
          ),
        ),
        pw.SizedBox(height: 4),
        pw.Text(
          _pdfText(
            allowed.contains(PdfFieldKey.location)
                ? '${_fullLocationText(p)} · ${p.code}'
                : p.code,
            hasUnicodeFont: hasUnicodeFont,
          ),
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
          pw.Text(
            'Asking price',
            style: pw.TextStyle(color: _inkMuted, fontSize: 10),
          ),
          pw.Text(
            _pdfText(
              MoneyFormatter.formatPaise(p.askingPricePaise),
              hasUnicodeFont: hasUnicodeFont,
            ),
            style: pw.TextStyle(
              fontSize: 22,
              fontWeight: pw.FontWeight.bold,
              color: _ink,
            ),
          ),
        ],
        if (allowed.contains(PdfFieldKey.unitPrice))
          pw.Text(
            _pdfText(
              _unitSummaryText(p),
              hasUnicodeFont: hasUnicodeFont,
            ),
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
            _pdfText(_areaSummaryText(p), hasUnicodeFont: hasUnicodeFont),
            style: pw.TextStyle(fontSize: 11, color: _ink),
          ),
        ],
        pw.Spacer(),
        _buildFooter(
          1,
          2,
          dateStr,
          agentName: agentName,
          agentPhone: agentPhone,
          hasUnicodeFont: hasUnicodeFont,
        ),
      ],
    );
  }

  static pw.Widget _buildDetailsPage({
    required PropertyEntity p,
    required Set<PdfFieldKey> allowed,
    required bool isInternal,
    required List<pw.MemoryImage> extraImages,
    required bool hasVideo,
    required pw.MemoryImage? videoThumbImage,
    required String agentName,
    required String agentPhone,
    required pw.MemoryImage? logoImage,
    required bool showMyHomeMark,
    required String dateStr,
    required bool hasUnicodeFont,
  }) {
    final publicRows = <(String, String)>[
      if (allowed.contains(PdfFieldKey.location))
        ('Location', _fullLocationText(p)),
      if (allowed.contains(PdfFieldKey.area)) ('Area', _areaSummaryText(p)),
      if (allowed.contains(PdfFieldKey.askingPrice))
        ('Asking price', MoneyFormatter.formatPaise(p.askingPricePaise)),
      if (allowed.contains(PdfFieldKey.unitPrice))
        ('Price per unit', _unitSummaryText(p)),
      if (allowed.contains(PdfFieldKey.guidelineValue) &&
          p.guidelineValuePaise > 0)
        (
          'Guideline value',
          MoneyFormatter.formatPaise(p.guidelineValuePaise),
        ),
      if (allowed.contains(PdfFieldKey.marketValue) && p.marketValuePaise > 0)
        ('Market value', MoneyFormatter.formatPaise(p.marketValuePaise)),
      if (allowed.contains(PdfFieldKey.bankLoan))
        (
          'Bank loan',
          p.bankLoanAvailable
              ? (p.bankName.trim().isNotEmpty
                  ? 'Available (${p.bankName.trim()})'
                  : 'Available')
              : 'No',
        ),
      if (allowed.contains(PdfFieldKey.facilities) && p.facilities.isNotEmpty)
        ('Facilities', p.facilities.join(', ')),
      if (allowed.contains(PdfFieldKey.documents) && p.documents.isNotEmpty)
        (
          'Legal documents',
          p.documents.entries
              .map((e) => '${e.key}: ${e.value.name}')
              .join(' · '),
        ),
      if (allowed.contains(PdfFieldKey.mapLink) && _mapText(p).isNotEmpty)
        ('Google Maps link', _mapText(p)),
      if (allowed.contains(PdfFieldKey.description))
        (
          'Description',
          p.description.trim().isNotEmpty
              ? p.description.trim()
              : '${p.category.name} · Facing ${p.facing.name}',
        ),
    ];

    final privateRows = <(String, String)>[
      if (isInternal && allowed.contains(PdfFieldKey.ownerContact))
        (
          'Owner',
          [
            p.ownerName,
            p.ownerPhone,
            if (p.ownerAltPhone.trim().isNotEmpty) p.ownerAltPhone.trim(),
          ].where((s) => s.trim().isNotEmpty).join(' · '),
        ),
      if (isInternal &&
          allowed.contains(PdfFieldKey.negotiationPrice) &&
          p.negotiationPricePaise != null)
        (
          'Negotiation price',
          MoneyFormatter.formatPaise(p.negotiationPricePaise!),
        ),
      if (isInternal && allowed.contains(PdfFieldKey.brokerage))
        (
          'Brokerage',
          '${p.brokeragePercent}% · ${MoneyFormatter.formatPaise(p.expectedBrokeragePaise)}',
        ),
      if (isInternal && allowed.contains(PdfFieldKey.remarks))
        (
          'Remarks',
          p.internalRemarks.isEmpty ? '-' : p.internalRemarks,
        ),
    ];

    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        _buildHeader(
          label: p.code,
          isInternal: isInternal,
          agentName: agentName,
          logoImage: logoImage,
          showMyHomeMark: showMyHomeMark,
          hasUnicodeFont: hasUnicodeFont,
        ),
        pw.Text(
          'Details',
          style: pw.TextStyle(
            fontSize: 13,
            fontWeight: pw.FontWeight.bold,
            color: _ink,
          ),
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
                      padding: const pw.EdgeInsets.symmetric(vertical: 4),
                      child: pw.Text(
                        r.$1,
                        style: pw.TextStyle(
                          fontSize: 9.5,
                          fontWeight: pw.FontWeight.bold,
                          color: _inkMuted,
                        ),
                      ),
                    ),
                    pw.Padding(
                      padding: const pw.EdgeInsets.symmetric(vertical: 4),
                      child: pw.Text(
                        _pdfText(r.$2, hasUnicodeFont: hasUnicodeFont),
                        style: pw.TextStyle(fontSize: 9.5, color: _ink),
                      ),
                    ),
                  ],
                ),
              )
              .toList(),
        ),
        if (extraImages.isNotEmpty) ...[
          pw.SizedBox(height: 10),
          pw.Row(
            children: extraImages
                .take(3)
                .map(
                  (img) => pw.Expanded(
                    child: pw.Container(
                      height: 76,
                      margin: const pw.EdgeInsets.only(right: 6),
                      child: pw.Image(img, fit: pw.BoxFit.cover),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
        if (allowed.contains(PdfFieldKey.videoThumbnail) && hasVideo) ...[
          pw.SizedBox(height: 10),
          pw.Container(
            padding: const pw.EdgeInsets.all(8),
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: _line),
              borderRadius: pw.BorderRadius.circular(4),
            ),
            child: pw.Row(
              children: [
                if (videoThumbImage != null)
                  pw.Container(
                    width: 68,
                    height: 44,
                    child: pw.Image(videoThumbImage, fit: pw.BoxFit.cover),
                  )
                else
                  pw.Container(
                    width: 68,
                    height: 44,
                    color: _placeholder,
                    alignment: pw.Alignment.center,
                    child: pw.Text(
                      'VIDEO',
                      style: pw.TextStyle(fontSize: 8, color: _inkMuted),
                    ),
                  ),
                pw.SizedBox(width: 8),
                pw.Text(
                  'Site video included — share video file separately',
                  style: pw.TextStyle(fontSize: 9, color: _inkMuted),
                ),
              ],
            ),
          ),
        ],
        if (isInternal && privateRows.isNotEmpty) ...[
          pw.SizedBox(height: 12),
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
                      _pdfText(
                        '${r.$1}: ${r.$2}',
                        hasUnicodeFont: hasUnicodeFont,
                      ),
                      style: pw.TextStyle(fontSize: 9.5, color: _ink),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
        pw.Spacer(),
        _buildFooter(
          2,
          2,
          dateStr,
          agentName: agentName,
          agentPhone: agentPhone,
          hasUnicodeFont: hasUnicodeFont,
        ),
      ],
    );
  }

  static pw.Widget _buildBrochurePage({
    required PropertyEntity p,
    required Set<PdfFieldKey> allowed,
    required pw.MemoryImage? heroImage,
    required List<pw.MemoryImage> extraImages,
    required bool hasVideo,
    required pw.MemoryImage? videoThumbImage,
    required String agentName,
    required String agentTagline,
    required String agentPhone,
    required pw.MemoryImage? logoImage,
    required bool showMyHomeMark,
    required String dateStr,
    required bool hasUnicodeFont,
  }) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        _buildHeader(
          label: 'Property brochure',
          isInternal: false,
          agentName: agentName,
          logoImage: logoImage,
          showMyHomeMark: showMyHomeMark,
          hasUnicodeFont: hasUnicodeFont,
        ),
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
        if (extraImages.isNotEmpty) ...[
          pw.SizedBox(height: 8),
          pw.Row(
            children: extraImages
                .take(2)
                .map(
                  (img) => pw.Expanded(
                    child: pw.Container(
                      height: 64,
                      margin: const pw.EdgeInsets.only(right: 6),
                      child: pw.Image(img, fit: pw.BoxFit.cover),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
        pw.SizedBox(height: 12),
        pw.Text(
          _pdfText(p.name, hasUnicodeFont: hasUnicodeFont),
          style: pw.TextStyle(
            fontSize: 20,
            fontWeight: pw.FontWeight.bold,
            color: _ink,
          ),
        ),
        if (allowed.contains(PdfFieldKey.location))
          pw.Text(
            _pdfText(_fullLocationText(p), hasUnicodeFont: hasUnicodeFont),
            style: pw.TextStyle(fontSize: 11, color: _inkMuted),
          ),
        if (allowed.contains(PdfFieldKey.askingPrice)) ...[
          pw.SizedBox(height: 8),
          pw.Text(
            _pdfText(
              MoneyFormatter.formatPaise(p.askingPricePaise),
              hasUnicodeFont: hasUnicodeFont,
            ),
            style: pw.TextStyle(
              fontSize: 22,
              fontWeight: pw.FontWeight.bold,
              color: _ink,
            ),
          ),
        ],
        if (allowed.contains(PdfFieldKey.unitPrice))
          pw.Text(
            _pdfText(_unitSummaryText(p), hasUnicodeFont: hasUnicodeFont),
            style: pw.TextStyle(fontSize: 10, color: _inkMuted),
          ),
        if (allowed.contains(PdfFieldKey.area)) ...[
          pw.SizedBox(height: 10),
          pw.Text(
            _pdfText(
              'Area: ${_areaSummaryText(p)}',
              hasUnicodeFont: hasUnicodeFont,
            ),
            style: pw.TextStyle(fontSize: 11),
          ),
        ],
        if (allowed.contains(PdfFieldKey.facilities) && p.facilities.isNotEmpty) ...[
          pw.SizedBox(height: 8),
          pw.Text(
            _pdfText(
              'Facilities: ${p.facilities.join(', ')}',
              hasUnicodeFont: hasUnicodeFont,
            ),
            style: pw.TextStyle(fontSize: 10, color: _ink),
          ),
        ],
        if (allowed.contains(PdfFieldKey.videoThumbnail) &&
            (hasVideo || videoThumbImage != null)) ...[
          pw.SizedBox(height: 8),
          pw.Text(
            'Site video preview available — share video file separately',
            style: pw.TextStyle(fontSize: 9, color: _inkMuted),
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
                _pdfText(
                  '$agentName · $agentPhone',
                  hasUnicodeFont: hasUnicodeFont,
                ),
                style: pw.TextStyle(fontSize: 10, color: _ink),
              ),
              if (agentTagline.trim().isNotEmpty)
                pw.Text(
                  _pdfText(agentTagline.trim(), hasUnicodeFont: hasUnicodeFont),
                  style: pw.TextStyle(fontSize: 9, color: _inkMuted),
                ),
            ],
          ),
        ),
        pw.Spacer(),
        _buildFooter(
          1,
          1,
          dateStr,
          agentName: agentName,
          agentPhone: agentPhone,
          hasUnicodeFont: hasUnicodeFont,
        ),
      ],
    );
  }

  static List<pw.Widget> _buildCompareContent(
    List<PropertyEntity> items,
    Set<PdfFieldKey> allowed, {
    required bool hasUnicodeFont,
  }) {
    final headers = <String>[
      '',
      ...items.map((p) => _pdfText('${p.code}\n${p.name}', hasUnicodeFont: hasUnicodeFont)),
    ];
    final rows = <List<String>>[
      if (allowed.contains(PdfFieldKey.location))
        [
          'Location',
          ...items.map((p) => _pdfText(_fullLocationText(p), hasUnicodeFont: hasUnicodeFont)),
        ],
      if (allowed.contains(PdfFieldKey.area))
        [
          'Area',
          ...items.map((p) => _pdfText(_areaSummaryText(p), hasUnicodeFont: hasUnicodeFont)),
        ],
      if (allowed.contains(PdfFieldKey.askingPrice))
        [
          'Asking price',
          ...items.map(
            (p) => _pdfText(
              MoneyFormatter.formatPaise(p.askingPricePaise),
              hasUnicodeFont: hasUnicodeFont,
            ),
          ),
        ],
      if (allowed.contains(PdfFieldKey.unitPrice))
        [
          'Price per unit',
          ...items.map((p) => _pdfText(_unitSummaryText(p), hasUnicodeFont: hasUnicodeFont)),
        ],
      if (allowed.contains(PdfFieldKey.bankLoan))
        [
          'Bank loan',
          ...items.map((p) => p.bankLoanAvailable ? 'Yes' : 'No'),
        ],
      if (allowed.contains(PdfFieldKey.documents))
        [
          'Verified docs',
          ...items.map(
            (p) => '${p.documents.values.where((d) => d == DocumentStatus.verified).length} verified',
          ),
        ],
    ];

    return <pw.Widget>[
      pw.Text(
        'Comparison of ${items.length} properties',
        style: pw.TextStyle(
          fontSize: 14,
          fontWeight: pw.FontWeight.bold,
          color: _ink,
        ),
      ),
      pw.SizedBox(height: 10),
      pw.TableHelper.fromTextArray(
        headers: headers,
        data: rows,
        headerStyle: pw.TextStyle(
          fontSize: 9,
          fontWeight: pw.FontWeight.bold,
          color: _ink,
        ),
        cellStyle: pw.TextStyle(fontSize: 9, color: _ink),
        border: pw.TableBorder.all(color: _line),
      ),
    ];
  }

  static String _fullLocationText(PropertyEntity p) {
    final parts = <String>[
      if (p.streetArea.trim().isNotEmpty) p.streetArea.trim(),
      if (p.village.trim().isNotEmpty) p.village.trim(),
      if (p.city.trim().isNotEmpty) p.city.trim(),
      if (p.district.trim().isNotEmpty) p.district.trim(),
    ];
    return parts.isEmpty ? p.locationDisplay : parts.join(', ');
  }

  static String _mapText(PropertyEntity p) {
    if (p.mapLink.trim().isNotEmpty) return p.mapLink.trim();
    if (p.latitude != null && p.longitude != null) {
      return 'https://maps.google.com/?q=${p.latitude},${p.longitude}';
    }
    return '';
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
