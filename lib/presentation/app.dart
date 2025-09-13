import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'flutter/../../core/di/injection_container.dart';
import 'flutter/../providers/pdf_provider.dart';
import 'flutter/../../presentation/pages/home_page.dart';
import 'flutter/../../core/theme/app_theme.dart';
import '../core/services/firebase_service.dart';
import '../presentation/providers/auth_provider.dart';
import 'pages/login_page.dart';
import 'pages/pdf_list_page.dart';

class PDFViewerApp extends StatelessWidget {
  const PDFViewerApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => sl<PDFProvider>()),
        ChangeNotifierProvider(create: (_) => AuthProvider(firebaseService: sl())),
      ],
      child: MaterialApp(
        title: 'PDF Viewer',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        home: const HomePage(),
        routes: {
          '/login': (_) => const LoginPage(),
          '/list': (_) => const PDFListPage(),
        },
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}