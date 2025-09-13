import 'dart:html' as html;
import 'dart:typed_data';
import 'package:file_picker/file_picker.dart';
import '../models/pdf_document_model.dart';
import 'dart:convert';

abstract class PDFDataSource {
  Future<PDFDocumentModel> loadPDFFromFile();
  Future<PDFDocumentModel> loadPDFFromUrl(String url);
}

class PDFDataSourceImpl implements PDFDataSource {
  @override
  Future<PDFDocumentModel> loadPDFFromFile() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf'],
        withData: true,
      );

      if (result != null && result.files.isNotEmpty) {
        final file = result.files.first;
        final bytes = file.bytes!;

        // Create blob URL for PDF.js
        final blob = html.Blob([bytes], 'application/pdf');
        final url = html.Url.createObjectUrlFromBlob(blob);

        /*return PDFDocumentModel(
          name: file.name,
          url: url,
          pageCount: 1, // PDF.jsから実際のページ数を取得する必要がある
          loadedAt: DateTime.now(),
        );*/
        final base64 = base64Encode(bytes);
        final dataUrl = 'data:application/pdf;base64,$base64';
        return PDFDocumentModel(
          name: file.name,
          url: dataUrl,
          pageCount: 1,
          loadedAt: DateTime.now(),
        );
      }

      throw Exception('No file selected');
    } catch (e) {
      throw Exception('Failed to load PDF from file: $e');
    }
  }

  @override
  Future<PDFDocumentModel> loadPDFFromUrl(String url) async {
    try {
      final uri = Uri.parse(url);
      if (!uri.hasScheme || (!uri.scheme.startsWith('http'))) {
        throw Exception('Invalid URL');
      }

      // PDFをHTTPリクエストで取得（キャッシュヘッダーを付与しない）
      final response = await html.HttpRequest.request(
        url,
        method: 'GET',
        requestHeaders: {}, // キャッシュヘッダーを付与しない
        responseType: 'arraybuffer',
      );
      if (response.status != 200) {
        throw Exception('Failed to fetch PDF: ${response.status}');
      }
      final bytes = response.response as ByteBuffer;
      final uint8List = Uint8List.view(bytes);
      final base64 = base64Encode(uint8List);
      final dataUrl = 'data:application/pdf;base64,$base64';

      return PDFDocumentModel(
        name: uri.pathSegments.isNotEmpty ? uri.pathSegments.last : 'Remote PDF',
        url: dataUrl,
        pageCount: 1, // PDF.jsから実際のページ数を取得する必要がある
        loadedAt: DateTime.now(),
      );
    } catch (e) {
      throw Exception('Failed to load PDF from URL: $e');
    }
  }
}