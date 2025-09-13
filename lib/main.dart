import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'core/di/injection_container.dart' as di;
import 'core/services/firebase_service.dart';
import 'presentation/app.dart';
import 'firebase_options.dart'; // FlutterFire CLIが生成

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await di.init();
  // initialize firebase
  await di.sl<FirebaseService>().init();
  runApp(const PDFViewerApp());
}

