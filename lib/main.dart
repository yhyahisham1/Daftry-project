import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'views/splash_screen.dart';

void main() {
  // إخفاء شريط الحالة العلوي وجعله شفاف
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
  ));
  runApp(const DaftariApp());
}

class DaftariApp extends StatelessWidget {
  const DaftariApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Daftari - Smart Debt Manager',
      theme: ThemeData(
        useMaterial3: true,
        // هنضيف الخطوط والالوان هون لاحقاً
        scaffoldBackgroundColor: const Color(0xFFEDFDF3),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF003527),
          surface: const Color(0xFFEDFDF3),
        ),
      ),
      // أول شاشة رح تفتح هي شاشة الـ Splash
      home: const SplashScreen(),
    );
  }
}