# สายด่วนกินเค้ก

โปรเจ็กต์ Flutter สำหรับ Assignment 06 รวมข้อมูลตัวอย่างร้านเค้ก 7 ร้านในกรุงเทพฯ

แอปเริ่มจากหน้าเปิดแอปแล้วเข้าสู่รายชื่อร้าน มีแบนเนอร์ที่เลื่อนดูได้และแสดงเบอร์โทรใต้ชื่อร้าน แตะชื่อร้านหรือไอคอนข้อมูลเพื่อดูรูป 3 รูป เวลาเปิดปิด รายละเอียด ที่อยู่ ตำแหน่งบนแผนที่ และปุ่มเปิดแอปโทรศัพท์ เว็บไซต์ หรือ Facebook

## การรัน

```sh
flutter pub get
flutter run -d chrome
```

สำหรับมือถือ ให้เปิด emulator หรือ simulator หรือเชื่อมต่อเครื่องจริง จากนั้นใช้ `flutter devices` เพื่อดูรหัสอุปกรณ์ และใช้ `flutter run -d <device-id>` เพื่อเปิดแอป การรันบน iOS ต้องใช้ macOS และ Xcode แผนที่และลิงก์ภายนอกต้องใช้อินเทอร์เน็ต ปุ่มโทรจะเปิดแอปโทรศัพท์ของอุปกรณ์เมื่อมีแอปที่รองรับ

## การตรวจสอบ

```sh
flutter analyze
flutter test
flutter build web
```

Widget tests ครอบคลุมการเปิดแอปไปยังรายชื่อร้าน การเปิดรายละเอียดร้านพร้อมพิกัด การย้อนกลับ และการเลื่อนถึงร้านสุดท้าย โดยใช้ขนาด 440 × 956 logical pixels ของ iPhone 16 Pro Max และขนาดหน้าจอเล็ก 320 × 600

## โครงสร้างโปรเจ็กต์

- `lib/splash_screen_ui.dart` หน้าเปิดแอป
- `lib/cake_shop_list_ui.dart` แบนเนอร์และรายชื่อร้าน
- `lib/cake_shop_detail_ui.dart` รายละเอียด ช่องทางติดต่อ และแผนที่
- `lib/cake_shops.dart` ข้อมูลตัวอย่างของร้าน
- `assets/images/` ภาพต้นฉบับจาก `resource-flutter-cake-shop-project.rar`
- `assets/fonts/` ฟอนต์ Kanit และไฟล์สัญญาอนุญาต SIL Open Font License
- [Workflow](workflow/CONTEXT.md) รวมข้อกำหนด โครงสร้างการพัฒนา และ [ผลการตรวจสอบ](workflow/03-verification/results.md)

ข้อมูลร้านเป็นข้อมูลเพื่อการเรียนตามโจทย์ ลิงก์ เวลาเปิดปิด และเบอร์โทรอาจเปลี่ยนได้ [Figma mockup](https://www.figma.com/design/dDfSU6xj7OqYc8WXSyXXYm/Project--flutter_cake_shop_app?node-id=0-1)

แผนที่ใช้ข้อมูลจาก [OpenStreetMap contributors](https://www.openstreetmap.org/copyright)
