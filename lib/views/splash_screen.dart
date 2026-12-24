import 'package:daftari_app_project/views/dashbord/dashboard_screen.dart';
import 'package:daftari_app_project/views/signup_screen.dart';
import 'package:flutter/material.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  double _progressWidth = 0.0;
  String _statusText = 'جاري فحص الاتصال المشفر...';

  @override
  void initState() {
    super.initState();
    _startLoadingSequence();
  }
void _startLoadingSequence() async {
  await Future.delayed(const Duration(milliseconds: 700));
  if (mounted) {
    setState(() {
      _progressWidth = 0.45;
      _statusText = 'جاري فحص الاتصال المشفر...';
    });
  }

  await Future.delayed(const Duration(milliseconds: 700));
  if (mounted) {
    setState(() {
      _progressWidth = 0.78;
      _statusText = 'مزامنة قيود الدفتر والسجلات...';
    });
  }

  await Future.delayed(const Duration(milliseconds: 700));
  if (mounted) {
    setState(() {
      _progressWidth = 1.0;
      _statusText = 'جاهز! مرحباً بك في متجرك';
    });
  }

  // ننتظر شوي عشان المستخدم يشوف "جاهز!"، بعدها ننتقل
  await Future.delayed(const Duration(milliseconds: 900));

  if (mounted) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const SignupScreen()),
    );
  }
}

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              // القسم العلوي: الشعار والاسم (متوسط بالضبط)
              Expanded(
                child: Center(
                  child: _buildBrandSection(),
                ),
              ),

              // القسم السفلي: شريط التحميل
              Padding(
                padding: const EdgeInsets.only(bottom: 32.0),
                child: _buildLoadingSection(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // قسم الشعار والاسم
  Widget _buildBrandSection() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 112,
          height: 112,
          decoration: BoxDecoration(
            color: const Color(0xFF064E3B), // primaryContainer
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF003527).withOpacity(0.3),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: const Icon(
            Icons.menu_book_rounded,
            color: Color(0xFF85F8C4), // secondaryFixed
            size: 64,
          ),
        ),
        const SizedBox(height: 24),
        const Text(
          'دَفْتَرِي',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Color(0xFF003527),
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'دفتر ديونك الذكي.. في جيبك دائماً',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Color(0xFF006C4A),
          ),
        ),
      ],
    );
  }

  // قسم شريط التحميل
  Widget _buildLoadingSection() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 240,
          height: 6,
          decoration: BoxDecoration(
            color: const Color(0xFFD6E6DD),
            borderRadius: BorderRadius.circular(99),
          ),
          child: Align(
            alignment: Alignment.centerRight,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 700),
              curve: Curves.easeOut,
              width: 240 * _progressWidth,
              height: 6,
              decoration: BoxDecoration(
                color: const Color(0xFF006C4A),
                borderRadius: BorderRadius.circular(99),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          _statusText,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: Color(0xFF404944),
          ),
        ),
      ],
    );
  }
}