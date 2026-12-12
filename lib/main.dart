import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'views/splash_screen_ui.dart';

void main() {
  runApp(const FlutterCarInstallmentApp());
}

class FlutterCarInstallmentApp extends StatelessWidget {
  const FlutterCarInstallmentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Car Installments',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF01192E)),
        scaffoldBackgroundColor: const Color(0xFFFEF7FF),
        textTheme: GoogleFonts.kanitTextTheme(Theme.of(context).textTheme),
      ),
      home: const SplashScreenUi(),
    );
  }
}
