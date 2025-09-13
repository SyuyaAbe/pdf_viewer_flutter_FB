import 'package:get_it/get_it.dart';
import '../../data/datasources/pdf_datasource.dart';
import '../../data/datasources/firebase_pdf_datasource.dart';
import '../../data/repositories/pdf_repository_impl.dart';
import '../../data/repositories/pdf_repository_firebase_impl.dart';
import '../../domain/repositories/pdf_repository.dart';
import '../../domain/usecases/load_pdf_usecase.dart';
import '../../presentation/providers/pdf_provider.dart';
import '../services/firebase_service.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Firebase
  sl.registerLazySingleton(() => FirebaseService());

  // Providers
  sl.registerFactory(() => PDFProvider(
    loadPDFUseCase: sl(),
    firebaseRepo: sl(),
    firebaseService: sl(),
  ));

  // Use cases
  sl.registerLazySingleton(() => LoadPDFUseCase(sl()));

  // Repository
  sl.registerLazySingleton<PDFRepository>(
        () => PDFRepositoryImpl(dataSource: sl()),
  );

  // Additional Firebase-backed repository
  sl.registerLazySingleton<PDFRepositoryFirebaseImpl>(
    () => PDFRepositoryFirebaseImpl(dataSource: sl()),
  );

  // Data sources
  sl.registerLazySingleton<PDFDataSource>(
        () => PDFDataSourceImpl(),
  );

  // Firebase data source
  sl.registerLazySingleton<FirebasePDFDataSource>(
    () => FirebasePDFDataSourceImpl(),
  );
}