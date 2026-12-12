import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:my_home/data/services/pdf_generator_service.dart';
import 'package:my_home/domain/entities/pdf_report.dart';
import 'package:my_home/domain/services/pdf_privacy_policy.dart';

import '../fixtures/test_seed.dart';

void main() {
  group('PdfPrivacyPolicy', () {
    const policy = PdfPrivacyPolicy();

    test('strips all private fields from customer report types even when requested', () {
      final allFields = PdfFieldKey.values.toSet();
      for (final type in [
        PdfReportType.single,
        PdfReportType.compare,
        PdfReportType.brochure,
      ]) {
        final sanitized = policy.sanitizeFields(type, allFields);
        for (final forbidden in PdfPrivacyPolicy.customerForbiddenFields) {
          expect(sanitized.contains(forbidden), isFalse);
        }
        expect(sanitized.contains(PdfFieldKey.name), isTrue);
      }
    });

    test('permits private fields only for internal report and enforces photo caps', () {
      final allFields = PdfFieldKey.values.toSet();
      final internal = policy.sanitizeFields(PdfReportType.internal, allFields);
      expect(internal.containsAll(PdfPrivacyPolicy.customerForbiddenFields), isTrue);

      final brochureSanitized = policy.sanitizeConfig(
        PdfReportConfig(
          type: PdfReportType.brochure,
          selectedFields: allFields,
          selectedPhotoIndices: const [0, 1, 2, 3, 4],
        ),
      );
      expect(brochureSanitized.selectedPhotoIndices.length, 3);
      expect(
        brochureSanitized.selectedFields.contains(PdfFieldKey.ownerContact),
        isFalse,
      );
    });
  });

  group('PdfGeneratorService', () {
    final generator = PdfGeneratorService();
    final pl0142 = TestSeed.initialProperties.first;

    test('builds real PDF bytes for customer reports without leaking owner phone or remarks', () async {
      final taintedConfig = PdfReportConfig(
        type: PdfReportType.single,
        selectedFields: PdfFieldKey.values.toSet(),
        selectedPhotoIndices: const [0],
      );

      final bytes = await generator.generatePdfBytes(
        config: taintedConfig,
        properties: [pl0142],
      );

      expect(bytes.length, greaterThan(500));
      final header = ascii.decode(bytes.take(5).toList());
      expect(header, '%PDF-');

      final rawLatin = latin1.decode(bytes);
      expect(rawLatin.contains(pl0142.ownerPhone), isFalse);
      expect(rawLatin.contains('Boundary stones'), isFalse);
    });

    test('builds internal confidential and comparison PDF bytes cleanly', () async {
      final internalBytes = await generator.generatePdfBytes(
        config: PdfReportConfig.forType(PdfReportType.internal),
        properties: [pl0142],
      );
      expect(ascii.decode(internalBytes.take(5).toList()), '%PDF-');

      final compareBytes = await generator.generatePdfBytes(
        config: PdfReportConfig.forType(PdfReportType.compare),
        properties: TestSeed.initialProperties.take(3).toList(),
      );
      expect(ascii.decode(compareBytes.take(5).toList()), '%PDF-');
    });
  });
}
