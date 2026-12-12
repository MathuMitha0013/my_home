import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_home/data/services/backup_service.dart';
import 'package:my_home/data/services/security_and_storage_service.dart';
import 'package:my_home/domain/entities/settings.dart';

void main() {
  group('BackupService manifest, checksum, and AES-256-GCM encryption', () {
    final service = BackupService();

    test('plain backup round trip preserves manifest counts and payload', () async {
      final created = await service.createBackup(
        payload: const <String, dynamic>{
          'agentName': 'Karthik Raman',
          'records': <String>['PL-0142', 'HS-0088'],
        },
        propertyCount: 48,
        customerCount: 27,
        ownerCount: 12,
        photoCount: 143,
        videoCount: 9,
        documentCount: 31,
        includesMedia: true,
        timestampUtc: DateTime.utc(2026, 3, 14, 10, 0),
      );

      expect(created.filename, 'MYHOME-backup-2026-03-14.mhb');
      expect(created.manifest.encrypted, isFalse);

      final verified = await service.verifyAndOpen(
        archiveBytes: created.bytes,
        filename: created.filename,
      );

      expect(verified.manifest.propertyCount, 48);
      expect(verified.manifest.customerCount, 27);
      expect(verified.manifest.ownerCount, 12);
      expect(verified.payload['agentName'], 'Karthik Raman');
    });

    test('password-protected backup encrypts and rejects wrong password', () async {
      final created = await service.createBackup(
        payload: const <String, dynamic>{'secret': 'owner-notes'},
        propertyCount: 5,
        customerCount: 3,
        ownerCount: 2,
        photoCount: 10,
        videoCount: 1,
        documentCount: 4,
        includesMedia: false,
        password: 'myhome123',
      );

      expect(created.manifest.encrypted, isTrue);

      await expectLater(
        service.verifyAndOpen(
          archiveBytes: created.bytes,
          filename: created.filename,
          password: 'wrong-password',
        ),
        throwsA(isA<BackupWrongPasswordException>()),
      );

      final verified = await service.verifyAndOpen(
        archiveBytes: created.bytes,
        filename: created.filename,
        password: 'myhome123',
      );
      expect(verified.payload['secret'], 'owner-notes');
    });

    test('rejects corrupted checksum and newer schema version', () async {
      final created = await service.createBackup(
        payload: const <String, dynamic>{'agentName': 'Karthik'},
        propertyCount: 1,
        customerCount: 1,
        ownerCount: 1,
        photoCount: 0,
        videoCount: 0,
        documentCount: 0,
        includesMedia: false,
      );

      // Tamper with payload.json inside archive without updating manifest SHA-256
      final decoded = ZipDecoder().decodeBytes(created.bytes);
      final tampered = Archive();
      for (final file in decoded.files) {
        if (file.name == 'payload.json') {
          final badBytes = utf8.encode('{"agentName":"Tampered"}');
          tampered.addFile(ArchiveFile('payload.json', badBytes.length, badBytes));
        } else {
          tampered.addFile(file);
        }
      }
      final badZip = Uint8List.fromList(ZipEncoder().encode(tampered));

      await expectLater(
        service.verifyAndOpen(archiveBytes: badZip, filename: 'bad.mhb'),
        throwsA(isA<BackupCorruptedException>()),
      );

      // Build archive with future schemaVersion
      final futureZipArchive = Archive();
      for (final file in decoded.files) {
        if (file.name == 'manifest.json') {
          final m = jsonDecode(utf8.decode(file.content as List<int>))
              as Map<String, dynamic>;
          m['schemaVersion'] = currentBackupSchemaVersion + 5;
          final mb = utf8.encode(jsonEncode(m));
          futureZipArchive.addFile(ArchiveFile('manifest.json', mb.length, mb));
        } else {
          futureZipArchive.addFile(file);
        }
      }
      final futureZip = Uint8List.fromList(ZipEncoder().encode(futureZipArchive));

      await expectLater(
        service.verifyAndOpen(archiveBytes: futureZip, filename: 'future.mhb'),
        throwsA(isA<BackupNewerSchemaException>()),
      );
    });
  });

  group('PinSecurityService & CustomCategoryValidator', () {
    test('hashes and verifies PIN with secure-storage fallback', () async {
      final security = PinSecurityService();
      final hash = await security.savePin('4321');
      expect(hash, isNot('4321'));
      expect(await security.verifyPin('4321', expectedHash: hash), isTrue);
      expect(await security.verifyPin('9999', expectedHash: hash), isFalse);
      await security.clearPin();
    });

    test('validates duplicate category names and duplicate/empty field names', () {
      const existing = <CustomCategoryDefinition>[
        CustomCategoryDefinition(
          id: 'cat-1',
          name: 'Farm houses',
          fields: <CustomFieldDefinition>[
            CustomFieldDefinition(id: 'f1', name: 'Water source'),
          ],
        ),
      ];

      expect(
        CustomCategoryValidator.validateCategoryName('', existing),
        'empty',
      );
      expect(
        CustomCategoryValidator.validateCategoryName('farm houses', existing),
        'duplicate',
      );
      expect(
        CustomCategoryValidator.validateCategoryName(
          'Farm houses',
          existing,
          editingId: 'cat-1',
        ),
        isNull,
      );

      final fieldErrs = CustomCategoryValidator.validateFieldNames(
        const <CustomFieldDefinition>[
          CustomFieldDefinition(id: 'a', name: 'Area'),
          CustomFieldDefinition(id: 'b', name: 'area'),
          CustomFieldDefinition(id: 'c', name: ''),
        ],
      );
      expect(fieldErrs, <String?>['duplicate', 'duplicate', 'empty']);
    });
  });
}
