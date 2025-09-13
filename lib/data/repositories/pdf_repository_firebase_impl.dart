import 'dart:typed_data';
import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../../domain/entities/pdf_document.dart';
import '../../domain/repositories/pdf_repository.dart';
import '../datasources/firebase_pdf_datasource.dart';
import '../models/pdf_document_model.dart';

class PDFRepositoryFirebaseImpl implements PDFRepository {
  final FirebasePDFDataSource dataSource;

  PDFRepositoryFirebaseImpl({required this.dataSource});

  @override
  Future<Either<Failure, PDFDocument>> loadPDFFromFile() async {
    // Not used for Firebase repo in this simple example
    return Left(FileFailure('Not implemented'));
  }

  @override
  Future<Either<Failure, PDFDocument>> loadPDFFromUrl(String url) async {
    try {
      // create PDFDocumentModel from url
      final doc = PDFDocumentModel(name: url.split('/').last, url: url, pageCount: 0, loadedAt: DateTime.now());
      return Right(doc);
    } catch (e) {
      return Left(NetworkFailure(e.toString()));
    }
  }

  // Firebase-specific methods
  Future<Either<Failure, PDFDocument>> uploadUserPDF(String userId, String fileName, Uint8List bytes) async {
    try {
      final doc = await dataSource.uploadPDF(userId, fileName, bytes);
      return Right(doc);
    } catch (e) {
      return Left(FileFailure(e.toString()));
    }
  }

  Future<Either<Failure, List<PDFDocument>>> listUserPDFs(String userId) async {
    try {
      final list = await dataSource.listPDFs(userId);
      return Right(list);
    } catch (e) {
      return Left(NetworkFailure(e.toString()));
    }
  }
}
