class CakeShop {
  const CakeShop({
    required this.id,
    required this.name,
    required this.address,
    required this.phone,
    required this.description,
    required this.hours,
    required this.website,
    required this.facebook,
    required this.latitude,
    required this.longitude,
  });

  final int id;
  final String name;
  final String address;
  final String phone;
  final String description;
  final String hours;
  final String website;
  final String facebook;
  final double latitude;
  final double longitude;

  List<String> get images =>
      List.generate(3, (index) => 'assets/images/s$id${index + 1}.jpg');
}

// Sample data provided in the Assignment 06 Figma.
const cakeShops = [
  CakeShop(
    id: 1,
    name: 'Yellow Spoon Pastry',
    address: 'โครงการเอกมัย คอมเพล็กซ์ (ระหว่างเอกมัย 19 และ 21)',
    phone: '0854822842',
    description:
        'คาเฟ่ขนมหวานที่มีเบเกอรี่โฮมเมดสูตรน้ำตาลน้อยเสิร์ฟเป็นทางเลือกให้กับคนที่ไม่ชอบรสหวานจนเกินไป โดยเมนูขนมมีให้เลือกอิ่มอร่อยกันแบบนับไม่ถ้วน ไม่ว่าจะเป็น ชีสเค้ก, ทาร์ต, บานอฟฟี่, ช็อทเค้ก, ครัมเบิ้ล และอีกมากมาย รวมถึงเค้กวันเกิดแสนอร่อย ก็มีให้เลือกทั้งแบบชิ้นและปอนด์ หลากหลายแบบ และรสชาติใหม่ๆ ที่มีชิมไม่ซ้ำร้านไหน',
    hours: 'ทุกวัน 10.00-20.00 น.',
    website: 'https://www.yellowspoonpastry.com/',
    facebook: 'https://www.facebook.com/yspastry',
    latitude: 13.736634,
    longitude: 100.587512,
  ),
  CakeShop(
    id: 2,
    name: 'Vista Cafe by Verasu',
    address: 'อาคารวีรสุ ถนนวิทยุ',
    phone: '022548100',
    description:
        'Vista Cafe by Verasu ร้านเบเกอรี่เพื่อคนรักสุขภาพอย่างแท้จริง ที่คัดสรรวัตถุดิบชั้นดีที่สดและสะอาด เพื่อรังสรรค์เมนูขนมต่างๆ โดยแป้งที่ทางร้านใช้จะเป็นแป้งสเปลท์ออร์แกนิกกลูเตนต่ำที่ดีต่อสุขภาพ และทุกเมนูยังปราศจากไขมันไม่ดี ซึ่งเป็นสาเหตุที่ทำให้อ้วน ดังนั้นมั่นใจได้ว่าทานเบเกอรี่ร้านนี้หุ่นไม่พังแน่นอน',
    hours: 'ทุกวัน 09.00-19.00 น.',
    website: 'http://www.vistacafe.co.th/',
    facebook: 'https://www.facebook.com/vistacafe',
    latitude: 13.7403,
    longitude: 100.547417,
  ),
  CakeShop(
    id: 3,
    name: 'Sweet Spell',
    address: 'สี่แยกเหม่งจ๋าย ประชาอุทิศ19',
    phone: '0846666828',
    description:
        'ร้านเค้กเล็กๆ ที่ความอร่อยไม่เล็ก เปิดบริการครั้งแรกเมื่อปี 2009 ที่ท่าพระจันทร์ ก่อนจะย้ายมาปักหลักอยู่ที่สี่แยกเหม่งจ๋าย แต่ยังคงไว้ซึ่งคุณภาพของรสชาติความอร่อยที่ไม่เปลี่ยนแปลงโดยเมนูเค้กและเบเกอรี่ของ Sweet Spell มีให้เลือกเติมความหวานกันแบบหลากหลายชนิด อาทิ เค้ก เครปเค้ก ชูครีม บานอฟฟี่ ชีสพาย และอีกมากมาย',
    hours: 'ทุกวัน 10.00-20.00 น.\n(หยุดทุกวันที่ 15 ของเดือน)',
    website: 'http://www.sweetspell.com/dessert-menu/',
    facebook: 'https://www.facebook.com/sweetspellcafe',
    latitude: 13.771741,
    longitude: 100.586662,
  ),
  CakeShop(
    id: 4,
    name: 'Larna House',
    address: 'พัฒนาการ 61',
    phone: '023215995',
    description:
        'คิดถึงเค้กช็อกโกแลต ต้องนึกถึง Larna House เพราะร้านนี้มีจุดเด่นอยู่ที่เค้กช็อกโกแลตสุดเข้มข้นสูตรต้นตำรับจากสิงคโปร์ ที่คัดสรรวัตถุดิบหลักอย่างโกโก้จากแหล่งผลิตชั้นยอด ผสานการใส่ใจทุกขั้นตอนและประสบการณ์ของทางร้านกว่า 20 ปีในการสร้างสรรค์เค้กวันเกิด ทำให้ได้เค้กที่มีรสชาติหอม นุ่มละมุน ชุ่มฉ่ำเนื้อช็อกโกแลตทุกคำ',
    hours: 'ทุกวัน 09.00-21.00 น.',
    website: 'https://larnahouse.com/',
    facebook: 'https://www.facebook.com/%20larnahouse',
    latitude: 13.730245,
    longitude: 100.658385,
  ),
  CakeShop(
    id: 5,
    name: 'I bake & You take',
    address: 'วิภาวดีรังสิต 60',
    phone: '0934499447',
    description:
        'ร้านเค้กโฮมเมดสูตรดั้งเดิมต้นตำรับฝรั่งเศส ที่เน้นความสดใหม่และวัตถุดิบชั้นดี โดยรูปแบบของร้านจะเป็นแบบ Made to order ที่รับสั่งเค้กวันเกิด คัพเค้ก คุกกี้ และ บราวนี่ พร้อมทั้งมีบริการจัดส่งครอบคลุมพื้นที่เกือบทุกเขตในกรุงเทพฯ',
    hours: 'ทุกวัน 07.30-19.30 น.',
    website: 'https://ibakeyoutake.com/',
    facebook: 'https://www.facebook.com/Ibakeyoutakebysine',
    latitude: 13.864575,
    longitude: 100.5823,
  ),
  CakeShop(
    id: 6,
    name: 'Coffee bean by dao',
    address: 'ชั้น G สยามพารากอน',
    phone: '026109702',
    description:
        'Coffee bean by dao ร้านเค้กแสนอร่อย ที่สาวกเค้กน้อยคนจะไม่เคยลิ้มลอง ด้วยเมนูเค้กที่มีให้เลือกชิมหลากหลายอย่าง อีกทั้งรสชาติยังถูกปาก ไม่หวานจนเกินไป ราคาต่อชิ้นเริ่มต้นที่ 125 บาทเท่านั้น อาทิ เรนโบว์เค้ก (125 บาท), ช็อกโกแลตมูสเค้ก (140 บาท), เค้กนมสด (150 บาท) และอีกไม่นับถ้วนที่ล้วนแล้วแต่น่ากินสุดๆ',
    hours: 'ทุกวัน 10.00-22.00 น.',
    website: 'http://www.coffeebeans.co.th/',
    facebook: 'https://www.facebook.com/CoffeeBeansbyDao',
    latitude: 13.7469267,
    longitude: 100.5349883,
  ),
  CakeShop(
    id: 7,
    name: 'Bake Ministry',
    address: 'สุขุมวิท 26',
    phone: '0891540474',
    description:
        'ร้านเค้กสไตล์โฮมเมดที่เริ่มจาก Made to order ก่อนขยับขยายมาเปิดหน้าร้านที่ซอยสุขุมวิท 26 และคงยังสร้างสรรค์เค้กรสชาติดีในรูปแบบต่างๆ หลากหลายสไตล์ไม่ว่าจะเป็น คัพเค้ก เค้กวันเกิด เค้กแต่งงาน หรือเค้กฉลองครบรอบวันสำคัญต่างๆ รวมถึงเบเกอรี่อื่นๆ อย่างคุกกี้ มาการอง ฯลฯ',
    hours: '10.00-18.00 น.\n(หยุดวันอาทิตย์)',
    website: 'http://www.bakeministry.net/',
    facebook: 'https://www.facebook.com/bakeministry',
    latitude: 13.7281129,
    longitude: 100.5705757,
  ),
];
