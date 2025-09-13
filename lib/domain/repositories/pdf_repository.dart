import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../entities/pdf_document.dart';

abstract class PDFRepository {
  Future<Either<Failure, PDFDocument>> loadPDFFromFile();
  Future<Either<Failure, PDFDocument>> loadPDFFromUrl(String url);
}