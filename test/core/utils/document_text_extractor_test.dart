import 'dart:io';

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pmo_flutter/core/utils/document_text_extractor.dart';

void main() {
  group('DocumentTextExtractor', () {
    test('throws for unsupported file extension', () async {
      final tempDir = await Directory.systemTemp.createTemp('upload_test');
      final txtFile = File('${tempDir.path}/brief.txt');
      await txtFile.writeAsString('content');

      expect(
        () => DocumentTextExtractor.extractFromFilePath(txtFile.path),
        throwsA(isA<DocumentExtractionException>()),
      );
    });

    test('extracts text from a valid docx archive', () async {
      final tempDir = await Directory.systemTemp.createTemp('upload_test_docx');
      final docxFile = File('${tempDir.path}/brief.docx');
      final archive = Archive()
        ..addFile(
          ArchiveFile(
            'word/document.xml',
            0,
            '''
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<w:document xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main">
  <w:body>
    <w:p><w:r><w:t>Build onboarding flow</w:t></w:r></w:p>
    <w:p><w:r><w:t>Add analytics events</w:t></w:r></w:p>
  </w:body>
</w:document>
'''
                .codeUnits,
          ),
        );

      final encoded = ZipEncoder().encode(archive);
      await docxFile.writeAsBytes(encoded!);

      final extracted = await DocumentTextExtractor.extractFromFilePath(
        docxFile.path,
      );

      expect(extracted, contains('Build onboarding flow'));
      expect(extracted, contains('Add analytics events'));
    });
  });
}
