import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'car_input_ui.dart';

class SplashScreenUi extends StatefulWidget {
  const SplashScreenUi({super.key});

  @override
  State<SplashScreenUi> createState() => _SplashScreenUiState();
}

class _SplashScreenUiState extends State<SplashScreenUi> {
  @override
  void initState() {
    super.initState();
    // แสดงหน้า SplashScreenUi 3 วินาที แล้วเปิดไปหน้า CarInputUi แบบย้อนกลับไม่ได้
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const CarInputUi()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF01192E),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      'assets/images/car_installment.png',
                      width: 130,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'คำนวณงวดรถ',
                      style: GoogleFonts.kanit(
                        fontSize: 32,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      'CAR INSTALLMENTS',
                      style: GoogleFonts.kanit(
                        fontSize: 16,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 20),
                    const SizedBox(
                      width: 26,
                      height: 26,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 3,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Text(
              'Created by ปริญญา แซกกระโทก (6952D10028)',
              style: GoogleFonts.kanit(
                fontSize: 13,
                color: const Color(0xFF7A7FCE),
              ),
            ),
            Text(
              'Southeast Asia University',
              style: GoogleFonts.kanit(
                fontSize: 13,
                color: const Color(0xFF7A7FCE),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
