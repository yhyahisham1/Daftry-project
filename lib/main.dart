import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'views/splash_screen.dart';

void main() {
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
  ));
  runApp(const DaftariApp());
}

class DaftariApp extends StatelessWidget {
  const DaftariApp({super.key});

  // تعريف الألوان الأساسية هون عشان نستخدمها بكل المشروع
  static const Color primary = Color(0xFF003527);
  static const Color primaryContainer = Color(0xFF064E3B);
  static const Color secondary = Color(0xFF006C4A);
  static const Color secondaryFixed = Color(0xFF85F8C4);
  static const Color background = Color(0xFFEDFDF3);
  static const Color surfaceContainerHighest = Color(0xFFD6E6DD);
  static const Color onSurfaceVariant = Color(0xFF404944);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Daftari',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primary,
          surface: background,
        ),
      ),
      home: const SplashScreen(), // أول شاشة
    );
  }
}