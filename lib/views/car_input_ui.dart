import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const Color navy = Color(0xFF01192E);

class CarInputUi extends StatefulWidget {
  const CarInputUi({super.key});

  @override
  State<CarInputUi> createState() => _CarInputUiState();
}

class _CarInputUiState extends State<CarInputUi> {
  final TextEditingController carPriceCtrl = TextEditingController();
  final TextEditingController downPaymentCtrl = TextEditingController();
  final TextEditingController interestCtrl = TextEditingController();

  final List<int> monthOptions = [24, 36, 48, 60, 72, 84];
  int selectedMonth = 24;

  // null = ยังไม่ได้คำนวณ (ไม่แสดงส่วนผลลัพธ์)
  double? installment;

  @override
  void dispose() {
    carPriceCtrl.dispose();
    downPaymentCtrl.dispose();
    interestCtrl.dispose();
    super.dispose();
  }

  void showWarning(String msg) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.red,
        content: Text(
          msg,
          style: GoogleFonts.kanit(color: Colors.white, fontSize: 15),
        ),
      ),
    );
  }

  double? parseNumber(String text) {
    return double.tryParse(text.replaceAll(',', '').trim());
  }

  void onCalculate() {
    FocusScope.of(context).unfocus();

    // validate input ว่าผู้ใช้ป้อนข้อมูลครบหรือยัง
    if (carPriceCtrl.text.trim().isEmpty) {
      showWarning('กรุณาป้อนราคารถ');
      return;
    }
    if (downPaymentCtrl.text.trim().isEmpty) {
      showWarning('กรุณาป้อนจำนวนเงินดาวน์');
      return;
    }
    if (interestCtrl.text.trim().isEmpty) {
      showWarning('กรุณาป้อนดอกเบี้ย');
      return;
    }

    final carPrice = parseNumber(carPriceCtrl.text);
    final downPercent = parseNumber(downPaymentCtrl.text);
    final interest = parseNumber(interestCtrl.text);

    if (carPrice == null || carPrice <= 0) {
      showWarning('กรุณาป้อนราคารถเป็นตัวเลขให้ถูกต้อง');
      return;
    }
    if (downPercent == null || downPercent < 0 || downPercent > 100) {
      showWarning('กรุณาป้อนจำนวนเงินดาวน์ 0 - 100 %');
      return;
    }
    if (interest == null || interest < 0) {
      showWarning('กรุณาป้อนดอกเบี้ยเป็นตัวเลขให้ถูกต้อง');
      return;
    }

    // สูตรคำนวณ
    // เงินดาวน์ = ราคารถ * เงินดาวน์(%) / 100
    final downPayment = carPrice * downPercent / 100;
    // ยอดจัด = ราคารถ - เงินดาวน์
    final financeAmount = carPrice - downPayment;
    // ดอกเบี้ยทั้งหมด = ยอดจัด * (ดอกเบี้ย / 100) * (ระยะเวลาผ่อน / 12)
    final totalInterest = financeAmount * (interest / 100) * (selectedMonth / 12);
    // ค่างวดรถ = (ยอดจัด + ดอกเบี้ยทั้งหมด) / ระยะเวลาผ่อน
    final result = (financeAmount + totalInterest) / selectedMonth;

    setState(() {
      installment = result;
    });
  }

  void onCancel() {
    // ล้างข้อมูลที่ผู้ใช้ป้อนและเลือกให้เหมือนกับตอนแรก
    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    setState(() {
      carPriceCtrl.clear();
      downPaymentCtrl.clear();
      interestCtrl.clear();
      selectedMonth = 24;
      installment = null;
    });
  }

  Widget label(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(top: 14, bottom: 6),
        child: Text(
          text,
          style: GoogleFonts.kanit(fontSize: 15, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }

  Widget inputField(TextEditingController ctrl, String hint) {
    return TextField(
      controller: ctrl,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      style: GoogleFonts.kanit(fontSize: 16),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: GoogleFonts.kanit(color: Colors.grey[700], fontSize: 16),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Colors.black),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: navy, width: 2),
        ),
      ),
    );
  }

  Widget monthButton(int month) {
    final selected = month == selectedMonth;
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 5),
        child: Material(
          color: selected ? navy : const Color(0xFFEEEEEE),
          elevation: 2,
          borderRadius: BorderRadius.circular(8),
          child: InkWell(
            borderRadius: BorderRadius.circular(8),
            onTap: () => setState(() => selectedMonth = month),
            child: SizedBox(
              height: 40,
              child: Center(
                child: Text(
                  '$month',
                  style: GoogleFonts.kanit(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: selected ? Colors.white : Colors.grey[700],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget actionButton(String text, Color color, VoidCallback onPressed) {
    return SizedBox(
      width: double.infinity,
      height: 46,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: Text(
          text,
          style: GoogleFonts.kanit(fontSize: 16, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: navy,
        centerTitle: true,
        title: Text(
          'คำนวณงวดรถ',
          style: GoogleFonts.kanit(color: Colors.white, fontSize: 22),
        ),
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(28, 24, 28, 40),
          child: Column(
            children: [
              Text(
                'คำนวณงวดรถ',
                style: GoogleFonts.kanit(
                  fontSize: 26,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              Image.asset('assets/images/car_installment.png', width: 80),
              const SizedBox(height: 10),
              label('ราคารถ (บาท)'),
              inputField(carPriceCtrl, 'เช่น 1,299,990.00  879,000.00'),
              label('จำนวนเงินดาวน์ (%)'),
              inputField(downPaymentCtrl, 'เช่น 15, 20'),
              label('ระยะเวลาผ่อน (เดือน)'),
              Row(
                children: monthOptions.sublist(0, 3).map(monthButton).toList(),
              ),
              Row(
                children: monthOptions.sublist(3, 6).map(monthButton).toList(),
              ),
              label('ดอกเบี้ย (ร้อยละต่อปี)'),
              inputField(interestCtrl, 'เช่น 1.99, 2.89'),
              const SizedBox(height: 18),
              actionButton('คำนวณ', navy, onCalculate),
              const SizedBox(height: 10),
              actionButton('ยกเลิก', Colors.deepOrange, onCancel),
              if (installment != null) ...[
                const SizedBox(height: 24),
                Text(
                  'ผลค่างวดรถ',
                  style: GoogleFonts.kanit(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  decoration: BoxDecoration(
                    color: navy,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'ค่างวดรถ',
                        style: GoogleFonts.kanit(
                          color: Colors.white,
                          fontSize: 15,
                        ),
                      ),
                      Text(
                        installment!.toStringAsFixed(2),
                        style: GoogleFonts.kanit(
                          color: Colors.white,
                          fontSize: 44,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        'บาท/เดือน',
                        style: GoogleFonts.kanit(
                          color: Colors.white,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
