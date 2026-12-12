# 🚗 flutter_car_installment_app

แอปคำนวณงวดรถ (Car Installments) พัฒนาด้วย Flutter ตามดีไซน์จาก Figma

**พัฒนาโดย:** ปริญญา แซกกระโทก รหัสนักศึกษา 6952D10028 มหาวิทยาลัยเอเชียอาคเนย์

## หน้าจอของแอป (Screenshots)

| SplashScreenUi | CarInputUi | ป้อนข้อมูลไม่ครบ | ผลค่างวดรถ |
|:---:|:---:|:---:|:---:|
| <img src="screenshots/01_splash.png" width="200"> | <img src="screenshots/02_car_input.png" width="200"> | <img src="screenshots/03_warning.png" width="200"> | <img src="screenshots/04_result.png" width="200"> |

## การทำงานของแอป

- เมื่อแอปเริ่มทำงานจะแสดงหน้า **SplashScreenUi** เป็นเวลา 3 วินาที แล้วเปิดไปหน้า **CarInputUi** แบบย้อนกลับไม่ได้
- ที่หน้า **CarInputUi**
  - ป้อนราคารถ (บาท), จำนวนเงินดาวน์ (%), เลือกระยะเวลาผ่อน (24 / 36 / 48 / 60 / 72 / 84 เดือน) และดอกเบี้ย (ร้อยละต่อปี)
  - เมื่อคลิกปุ่ม **คำนวณ** จะ validate input ว่าป้อนข้อมูลครบหรือยัง
    - กรณียังไม่ครบ แสดงข้อความเตือน เช่น "กรุณาป้อนราคารถ"
    - กรณีครบ คำนวณค่างวดรถแล้วแสดงผลด้านล่าง
  - เมื่อคลิกปุ่ม **ยกเลิก** จะล้างข้อมูลที่ป้อนและเลือก ให้เหมือนตอนแรกที่หน้าจอแสดง

## สูตรคำนวณ

```
เงินดาวน์        = ราคารถ * เงินดาวน์(%) / 100
ยอดจัด          = ราคารถ - เงินดาวน์
ดอกเบี้ยทั้งหมด   = ยอดจัด * (ดอกเบี้ย / 100) * (ระยะเวลาผ่อน / 12)
ค่างวดรถ         = (ยอดจัด + ดอกเบี้ยทั้งหมด) / ระยะเวลาผ่อน
```

ตัวอย่าง: ราคารถ 1,345,000 บาท ดาวน์ 25% ผ่อน 72 เดือน ดอกเบี้ย 2.33%
→ ค่างวดรถ **15,969.07 บาท/เดือน**

## โครงสร้างโปรเจ็กต์

```
lib/
├── main.dart
└── views/
    ├── splash_screen_ui.dart   # SplashScreenUi
    └── car_input_ui.dart       # CarInputUi
assets/images/
└── car_installment.png
```

## วิธีรัน

```bash
flutter pub get
flutter run
```

## Package ที่ใช้

- [google_fonts](https://pub.dev/packages/google_fonts) – ฟอนต์ Kanit

## ดีไซน์ (Figma)

[flutter_car_installment_app](https://www.figma.com/design/CPwBhec4UiuAUSuDmdmUGZ/flutter_car_installment_app?node-id=2001-5)

<img src="docs/figma_design.jpg" width="700">
