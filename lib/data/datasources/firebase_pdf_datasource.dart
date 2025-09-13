import 'dart:typed_data';
import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import '../../data/models/pdf_document_model.dart';
import 'dart:js';
import 'dart:html' as html;

abstract class FirebasePDFDataSource {
  Future<PDFDocumentModel> uploadPDF(String userId, String fileName, Uint8List bytes);
  Future<List<PDFDocumentModel>> listPDFs(String userId);
  Future<String> getPdfDownloadUrl(String storagePath);
}

class FirebasePDFDataSourceImpl implements FirebasePDFDataSource {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  final FirebaseStorage storage = FirebaseStorage.instance;

  Future<String> _generateThumbnailBase64(Uint8List pdfBytes) async {
    // JS interop: call a JS function to render first page as PNG base64
    final completer = Completer<String>();
    context.callMethod('generatePdfThumbnail', [pdfBytes, (String base64) {
      completer.complete(base64);
    }]);
    return await completer.future;
  }

  @override
  Future<PDFDocumentModel> uploadPDF(String userId, String fileName, Uint8List bytes) async {
    final storageRef = storage.ref().child('users/$userId/pdfs/$fileName');
    final uploadTask = await storageRef.putData(bytes, SettableMetadata(contentType: 'application/pdf'));
    final downloadUrl = await storageRef.getDownloadURL();

    // Generate thumbnail
    final thumbnailBase64 = await _generateThumbnailBase64(bytes);
    final thumbRef = storage.ref().child('users/$userId/thumbnails/${fileName}.png');
    final thumbBytes = html.window.atob(thumbnailBase64);
    await thumbRef.putString(thumbnailBase64, format: PutStringFormat.base64, metadata: SettableMetadata(contentType: 'image/png'));
    final thumbnailUrl = await thumbRef.getDownloadURL();

    final docRef = await firestore.collection('users').doc(userId).collection('pdfs').add({
      'name': fileName,
      'storagePath': storageRef.fullPath,
      'url': downloadUrl,
      'thumbnailUrl': thumbnailUrl,
      'pageCount': 0,
      'loadedAt': DateTime.now().toIso8601String(),
    });

    return PDFDocumentModel(
      name: fileName,
      url: downloadUrl,
      pageCount: 0,
      loadedAt: DateTime.now(),
    );
  }

  @override
  Future<List<PDFDocumentModel>> listPDFs(String userId) async {
    final snapshot = await firestore.collection('users').doc(userId).collection('pdfs').orderBy('loadedAt', descending: true).get();
    return snapshot.docs.map((d) => PDFDocumentModel.fromJson({
      'name': d['name'],
      'url': d['url'],
      'pageCount': d['pageCount'] ?? 0,
      'loadedAt': d['loadedAt'],
      'thumbnailUrl': d['thumbnailUrl'],
    })).toList();
  }

  @override
  Future<String> getPdfDownloadUrl(String storagePath) async {
    return await storage.ref().child(storagePath).getDownloadURL();
  }
}
