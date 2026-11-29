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
    if (mounted) setState(() { _progressWidth = 0.45; _statusText = 'جاري فحص الاتصال المشفر...'; });
    
    await Future.delayed(const Duration(milliseconds: 700));
    if (mounted) setState(() { _progressWidth = 0.78; _statusText = 'مزامنة قيود الدفتر والسجلات...'; });
    
    await Future.delayed(const Duration(milliseconds: 700));
    if (mounted) setState(() { _progressWidth = 1.0; _statusText = 'جاهز! مرحباً بك في متجرك'; });
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Stack(
          children: [
            // Ambient Decorative Background Glows
            Positioned(
              top: -100, right: -100,
              child: Container(
                width: 288, height: 288,
                decoration: BoxDecoration(
                  color: const Color(0xFF82F5C1).withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              bottom: 50, left: -80,
              child: Container(
                width: 256, height: 256,
                decoration: BoxDecoration(
                  color: const Color(0xFF6FFBBE).withOpacity(0.15),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            
            // Main Content
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  children: [
                    const Spacer(flex: 3),
                    
                    // Brand Experience
                    Column(
                      children: [
                        // App Icon
                        Container(
                          width: 112, height: 112,
                          decoration: BoxDecoration(
                            color: const Color(0xFF064E3B),
                            borderRadius: BorderRadius.circular(24),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF003527).withOpacity(0.3),
                                blurRadius: 20, offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.menu_book_rounded,
                            color: Color(0xFF85F8C4),
                            size: 64,
                          ),
                        ),
                        const SizedBox(height: 24),
                        
                        // App Name
                        const Text(
                          'دَفْتَرِي',
                          style: TextStyle(
                            fontSize: 26, fontWeight: FontWeight.bold,
                            color: Color(0xFF003527), letterSpacing: -0.5,
                          ),
                        ),
                        const SizedBox(height: 4),
                        
                        // Slogan
                        const Text(
                          'دفتر ديونك الذكي.. في جيبك دائماً',
                          style: TextStyle(
                            fontSize: 14, fontWeight: FontWeight.w500,
                            color: Color(0xFF006C4A),
                          ),
                        ),
                      ],
                    ),
                    
                    const Spacer(flex: 4),
                    
                    // Bottom Section
                    Column(
                      children: [
                        // Progress Bar
                        Container(
                          width: 240, height: 6,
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
                        
                        // Status Text
                        Text(
                          _statusText,
                          style: const TextStyle(
                            fontSize: 11, fontWeight: FontWeight.w500,
                            color: Color(0xFF404944),
                          ),
                        ),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}   