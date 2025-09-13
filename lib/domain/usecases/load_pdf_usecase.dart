import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../../core/usecases/usecase.dart';
import '../entities/pdf_document.dart';
import '../repositories/pdf_repository.dart';

class LoadPDFUseCase implements UseCase<PDFDocument, LoadPDFParams> {
  final PDFRepository repository;

  LoadPDFUseCase(this.repository);

  @override
  Future<Either<Failure, PDFDocument>> call(LoadPDFParams params) async {
    if (params.isFromFile) {
      return await repository.loadPDFFromFile();
    } else {
      return await repository.loadPDFFromUrl(params.url!);
    }
  }
}

class LoadPDFParams {
  final bool isFromFile;
  final String? url;

  const LoadPDFParams({
    required this.isFromFile,
    this.url,
  });
}