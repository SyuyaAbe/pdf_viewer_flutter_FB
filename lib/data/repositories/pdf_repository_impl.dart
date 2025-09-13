import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../../domain/entities/pdf_document.dart';
import '../../domain/repositories/pdf_repository.dart';
import '../datasources/pdf_datasource.dart';

class PDFRepositoryImpl implements PDFRepository {
  final PDFDataSource dataSource;

  PDFRepositoryImpl({required this.dataSource});

  @override
  Future<Either<Failure, PDFDocument>> loadPDFFromFile() async {
    try {
      final result = await dataSource.loadPDFFromFile();
      return Right(result);
    } catch (e) {
      return Left(FileFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, PDFDocument>> loadPDFFromUrl(String url) async {
    try {
      final result = await dataSource.loadPDFFromUrl(url);
      return Right(result);
    } catch (e) {
      return Left(NetworkFailure(e.toString()));
    }
  }
}
