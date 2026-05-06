import 'dart:io';

import 'package:archive/archive.dart';
import 'package:path/path.dart' as p;
import 'package:syncfusion_flutter_pdf/pdf.dart';
import 'package:xml/xml.dart';

class DocumentExtractionException implements Exception {
  DocumentExtractionException(this.message);

  final String message;
}

class DocumentTextExtractor {
  const DocumentTextExtractor._();

  static Future<String> extractFromFilePath(String filePath) async {
    final extension = p.extension(filePath).toLowerCase();

    switch (extension) {
      case '.pdf':
        return _extractPdfText(filePath);
      case '.docx':
        return _extractDocxText(filePath);
      default:
        throw DocumentExtractionException(
          'Unsupported format. Please upload a PDF or DOCX file.',
        );
    }
  }

  static Future<String> _extractPdfText(String filePath) async {
    final bytes = await File(filePath).readAsBytes();
    final document = PdfDocument(inputBytes: bytes);
    try {
      final extractor = PdfTextExtractor(document);
      final text = extractor.extractText();
      final normalized = text.trim();
      if (normalized.isEmpty) {
        throw DocumentExtractionException(
          'No extractable text found in this PDF.',
        );
      }
      return normalized;
    } finally {
      document.dispose();
    }
  }

  static Future<String> _extractDocxText(String filePath) async {
    final bytes = await File(filePath).readAsBytes();
    final archive = ZipDecoder().decodeBytes(bytes, verify: true);
    final documentXml = archive.files
        .where((f) => f.name == 'word/document.xml')
        .cast<ArchiveFile?>()
        .firstWhere((f) => f != null, orElse: () => null);

    if (documentXml == null) {
      throw DocumentExtractionException(
        'Invalid DOCX file structure. Could not locate document.xml.',
      );
    }

    final content = documentXml.content;
    if (content is! List<int>) {
      throw DocumentExtractionException('Unable to read DOCX content.');
    }

    final xmlString = String.fromCharCodes(content);
    final xmlDoc = XmlDocument.parse(xmlString);
    final textNodes = xmlDoc.findAllElements('w:t');
    final buffer = StringBuffer();

    for (final node in textNodes) {
      final value = node.innerText.trim();
      if (value.isNotEmpty) {
        if (buffer.isNotEmpty) {
          buffer.write('\n');
        }
        buffer.write(value);
      }
    }

    if (buffer.isEmpty) {
      throw DocumentExtractionException(
        'No extractable text found in this DOCX file.',
      );
    }

    return buffer.toString();
  }
}
