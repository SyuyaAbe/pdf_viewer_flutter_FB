import 'package:flutter/material.dart';
import 'dart:typed_data';
import '../../domain/entities/pdf_document.dart';
import '../../domain/usecases/load_pdf_usecase.dart';
import '../../core/error/failures.dart';
import '../../data/repositories/pdf_repository_firebase_impl.dart';
import '../../core/services/firebase_service.dart';

class PDFProvider extends ChangeNotifier {
  final LoadPDFUseCase loadPDFUseCase;
  final PDFRepositoryFirebaseImpl firebaseRepo;
  final FirebaseService firebaseService;

  PDFProvider({required this.loadPDFUseCase, required this.firebaseRepo, required this.firebaseService});

  PDFDocument? _currentDocument;
  bool _isLoading = false;
  String? _errorMessage;

  PDFDocument? get currentDocument => _currentDocument;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get hasDocument => _currentDocument != null;

  Future<void> loadPDFFromFile() async {
    _setLoading(true);
    try {
      final result = await loadPDFUseCase(
        const LoadPDFParams(isFromFile: true),
      );
      result.fold(
        (failure) => _setError(_mapFailureToMessage(failure)),
        (document) => _setDocument(document),
      );
    } catch (e) {
      _setError('PDFファイルの読み込みに失敗しました: $e');
    }
    _setLoading(false);
  }

  Future<void> loadPDFFromUrl(String url) async {
    _setLoading(true);

    final result = await loadPDFUseCase(
      LoadPDFParams(isFromFile: false, url: url),
    );

    result.fold(
          (failure) => _setError(_mapFailureToMessage(failure)),
          (document) => _setDocument(document),
    );

    _setLoading(false);
  }

  Future<void> uploadPDFFromFile(Uint8List bytes, String fileName) async {
    final user = firebaseService.currentUser;
    if (user == null) throw Exception('Not signed in');
    _setLoading(true);
    final result = await firebaseRepo.uploadUserPDF(user.uid, fileName, bytes);
    result.fold((f) => _setError(_mapFailureToMessage(f)), (d) async => await loadUserPDFList());
    _setLoading(false);
  }

  Future<void> loadUserPDFList() async {
    final user = firebaseService.currentUser;
    if (user == null) return;
    _setLoading(true);
    final result = await firebaseRepo.listUserPDFs(user.uid);
    result.fold((f) => _setError(_mapFailureToMessage(f)), (list) {
      // For now just set first as current document if exists
      if (list.isNotEmpty) {
        _setDocument(list.first);
      }
    });
    _setLoading(false);
  }

  void clearDocument() {
    _currentDocument = null;
    _errorMessage = null;
    notifyListeners();
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    if (loading) _errorMessage = null;
    notifyListeners();
  }

  void _setDocument(PDFDocument document) {
    _currentDocument = document;
    _errorMessage = null;
    notifyListeners();
  }

  void _setError(String message) {
    _errorMessage = message;
    _currentDocument = null;
    notifyListeners();
  }

  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case FileFailure:
        return 'ファイルの読み込みに失敗しました';
      case NetworkFailure:
        return 'ネットワークエラーが発生しました';
      default:
        return '不明なエラーが発生しました';
    }
  }
}