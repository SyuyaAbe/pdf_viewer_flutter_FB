import 'package:flutter/material.dart';
import '../../core/services/firebase_service.dart';

class AuthProvider extends ChangeNotifier {
  final FirebaseService firebaseService;
  bool _isLoading = false;

  AuthProvider({required this.firebaseService});

  bool get isLoading => _isLoading;
  bool get isSignedIn => firebaseService.currentUser != null;
  String? get userId => firebaseService.currentUser?.uid;

  Future<void> signIn(String email, String password) async {
    _isLoading = true;
    notifyListeners();
    try {
      await firebaseService.signInWithEmail(email, password);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> signUp(String email, String password) async {
    _isLoading = true;
    notifyListeners();
    try {
      await firebaseService.signUpWithEmail(email, password);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> signOut() async {
    await firebaseService.signOut();
    notifyListeners();
  }
}
