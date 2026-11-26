# 02 Implementation

หน้าจอแต่ละหน้ารับผิดชอบงานของตัวเองและส่งข้อมูลร้านที่ผู้ใช้เลือกไปยังหน้ารายละเอียด ตาม [ข้อกำหนด](../01-requirements/requirements.md)

| ไฟล์ | หน้าที่ |
| --- | --- |
| [main.dart](../../lib/main.dart) และ [app_theme.dart](../../lib/app_theme.dart) | ตั้งชื่อแอป ธีม และฟอนต์ Kanit ที่บรรจุมากับโปรเจ็กต์ |
| [splash_screen_ui.dart](../../lib/splash_screen_ui.dart) | แสดงภาพ ตัวแสดงการโหลด และเครดิต ก่อนเปิดหน้ารายชื่อหลัง 2 วินาที |
| [cake_shop_list_ui.dart](../../lib/cake_shop_list_ui.dart) | แสดงแบนเนอร์ด้วย `CarouselSlider` และส่งข้อมูลร้านที่แตะไปยังหน้ารายละเอียด |
| [cake_shops.dart](../../lib/cake_shops.dart) | เก็บข้อมูลตัวอย่างและชื่อไฟล์ภาพของแต่ละร้าน |
| [cake_shop_detail_ui.dart](../../lib/cake_shop_detail_ui.dart) | แสดงภาพและข้อมูลร้าน เปิดช่องทางติดต่อด้วย `url_launcher` และวางหมุดด้วย `flutter_map` |

หน้าจอและภาพร้านเปิดจากไฟล์ในแอป แผนที่ใช้ภาพจาก OpenStreetMap ส่วนปุ่มโทร เว็บไซต์ และ Facebook ส่งต่อไปยังแอปภายนอก ถ้าอุปกรณ์เปิดลิงก์ไม่ได้ แอปจะแสดงข้อความแจ้งเตือน [OpenStreetMap contributors](https://www.openstreetmap.org/copyright)
