import 'package:flutter/material.dart';

import 'views/sign_up_screen.dart';

void main() {
  runApp(
    MaterialApp(
      title: 'دفتري',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Cairo',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF003527),
          surface: const Color(0xFFEDFDF3),
        ),
      ),
      home: const SignUpScreen(),
    ),
  );
}
