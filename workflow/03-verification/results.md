# ผลการตรวจสอบ

ตรวจด้วย Flutter 3.47.0 และ Dart 3.13.0 บน Windows วันที่ 27 พฤศจิกายน 2569

| การตรวจ | ผล |
| --- | --- |
| `flutter analyze --no-pub` | ผ่าน ผลวิเคราะห์ไม่มีปัญหา |
| `flutter test --no-pub` | ผ่านทั้ง 2 widget tests |
| ขนาด 440 × 956 logical pixels | ยืนยันว่าหน้าโหลดมีเครดิต แล้วเปลี่ยนไปยังรายชื่อและแสดงแบนเนอร์ เมื่อเลือก Larna House จะแสดงข้อมูล ช่องทางติดต่อ และพิกัดของร้าน พร้อมย้อนกลับไปยังรายชื่อได้ |
| ขนาด 320 × 600 logical pixels | เลื่อนไปถึงร้านสุดท้าย Bake Ministry และเปิดหน้ารายละเอียดได้ |
| `flutter build web --no-pub --no-wasm-dry-run` | สร้างไฟล์เว็บใน `build/web` สำเร็จ |
| เปิดแอปบนเว็บผ่านเซิร์ฟเวอร์ในเครื่อง | ตรวจเห็นหน้าโหลดพร้อมเครดิต รายชื่อร้าน ภาพรายละเอียด และแผนที่ของ Larna House |
| `flutter build apk --debug --no-pub` | สร้าง Android debug APK สำเร็จ |

ใช้ขนาดหน้าจอ iPhone 16 Pro Max ใน widget test การตรวจครั้งนี้ยังไม่ได้รันบนเครื่อง iOS หรือ Android จริง และไม่ได้โทรหรือเปิดลิงก์ร้านจากอุปกรณ์จริง

[โค้ด widget tests](../../test/widget_test.dart) · [GitHub Repo สำหรับส่งงาน](https://github.com/kartorhys-ship-it/flutter_cake_shop_project)
