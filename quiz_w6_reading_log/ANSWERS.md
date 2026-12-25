# Quiz Q1 + Q2 · ส่วนปฏิบัติ · คำตอบ

ชื่อ-สกุล: นายธนกฤต ทิพยฤกษ์
รหัสนักศึกษา: 67116368
ค่าของฉัน (จาก lib/config.dart): minTitle = 5 · maxPages = 400

ทุกข้อต้องอ้างโค้ดของตัวเองเป็น `ไฟล์:บรรทัด` และใช้ภาพจากแอปของตัวเอง
คำตอบที่ไม่ตรงกับโค้ดที่ส่ง ข้อนั้นได้ 0

## A1 · validation (Q1)
- วางโค้ด validateTitle ของฉัน (`lib/validators.dart:3-8`):
  ```dart
  String? validateTitle(String? v) {
    final text = v?.trim() ?? '';
    if (text.isEmpty) return 'กรุณากรอกชื่อหนังสือ';
    if (text.length < minTitle) return 'ชื่อต้องยาวอย่างน้อย $minTitle ตัวอักษร';
    return null;
  }
  ```
- input ที่ถูกปฏิเสธ (ยาว minTitle − 1 หลัง trim) คือ `"dart"` (ยาว 4 ตัวอักษร) ข้อความ error ที่ขึ้น: `ชื่อต้องยาวอย่างน้อย 5 ตัวอักษร` → `screenshots/s2_error.png` (และช่องจำนวนหน้า `"450"` ขึ้น `จำนวนหน้าต้องอยู่ระหว่าง 1–400`)
- input ที่ผ่านพอดีขอบ (ยาว minTitle มีช่องว่างหน้า/หลัง) คือ `"  books  "` (หลัง trim เหลือ `"books"` ยาว 5 ตัวอักษร และจำนวนหน้า `"400"`) → ผ่านและแสดงเป็น `books` ใน `screenshots/s3_list.png`
- ทำไมช่องว่างหน้า/หลังไม่ทำให้ผลผิด: เพราะบรรทัดที่ 4 เรียก `v?.trim() ?? ''` ตัดช่องว่างหัวท้ายออกก่อนเช็ก `text.isEmpty` และ `text.length < minTitle` (และตอนบันทึกที่ `lib/screens/add_screen.dart:27` ก็ `.trim()` ก่อนสร้าง `Book`) ทำให้ช่องว่างไม่ถูกนับเป็นความยาวชื่อหนังสือ

## A2 · setState (Q1)
- บรรทัดที่เรียก setState หลังกด "อ่านจบแล้ว" (`lib/screens/home_screen.dart:33`):
  ```dart
  setState(() => book.finished = true);
  ```
- ลองลบ setState ออกเฉพาะบรรทัดนั้น (เปลี่ยน `book.finished = true;` ตรง ๆ) แล้วรันใหม่ เห็นอะไรบนจอ และทำไม:
  - บนจอหน้า Home ยังแสดงตัวนับเป็น `อ่านจบ 0/1 เล่ม` ไอคอนยังเป็น `Icons.menu_book` และชื่อหนังสือยังไม่ขีดฆ่า (ต่างจากตอนมี `setState` ที่เปลี่ยนเป็น `อ่านจบ 1/1 เล่ม` และ `Icons.check_circle`)
  - เพราะค่า `book.finished` เปลี่ยนในหน่วยความจำแล้วจริง แต่ไม่ได้เรียก `setState` เพื่อแจ้ง Flutter framework ให้ทำเครื่องหมาย State ว่ามีการเปลี่ยนแปลงและสั่ง `build()` วาดหน้าจอใหม่
- (ใส่ setState กลับคืนก่อนส่งแล้ว ที่ `lib/screens/home_screen.dart:33`)

## A3 · รับผลลัพธ์จาก Add (Q2)
- วางโค้ดใน Home ที่รอผลจาก AddScreen (`lib/screens/home_screen.dart:19-24`):
  ```dart
    final book = await Navigator.push<Book>(
      context,
      MaterialPageRoute(builder: (_) => const AddScreen()),
    );
    if (!mounted || book == null) return;
    setState(() => _books.add(book));
  ```
- ในแอปของฉัน ถ้ากด Back ที่หน้าเพิ่มหนังสือ ค่าที่ได้คืออะไร และบรรทัดไหนจัดการ: ได้ค่า `null` กลับมา จัดการที่ `lib/screens/home_screen.dart:23` (`if (!mounted || book == null) return;`) จึงออกจากฟังก์ชันทันทีและไม่เพิ่มอะไรลง `_books`
- ทำไมต้องตรวจ mounted หลัง await: เพราะระหว่างรอผู้ใช้กลับมาจากการเปิดหน้า AddScreen ตัว `State` ของ HomeScreen อาจถูกถอดออกจาก widget tree ไปแล้ว ถ้ายังฝืนเรียก `setState` หรือใช้ `context` ต่อจะเกิด error จึงต้องตรวจ `!mounted` ก่อนเสมอ

## A4 · ข้อมูลระหว่างหน้า (Q2)
- Home ส่งอะไรให้ DetailScreen และส่งทางไหน: ส่งอ็อบเจกต์ `Book` (`book`) ผ่าน constructor `DetailScreen(book: book)` ที่ `lib/screens/home_screen.dart:30` ซึ่งรับไว้ใน `const DetailScreen({super.key, required this.book});` (`lib/screens/detail_screen.dart:6`) และเก็บเป็น `final Book book;` (`lib/screens/detail_screen.dart:8`)
- DetailScreen ส่งอะไรกลับ: ส่งค่า `bool` คือ `true` กลับผ่าน `Navigator.pop(context, true)` ที่ `lib/screens/detail_screen.dart:39` (ถ้ากด Back แทนจะคืนค่า `null` ซึ่งดักไว้ด้วย `done != true` ที่ `lib/screens/home_screen.dart:32`)
- list ของหนังสืออยู่ที่ไหน ทำไมไม่เก็บใน AddScreen: เก็บเป็น `final List<Book> _books = [];` ที่ `_HomeScreenState` (`lib/screens/home_screen.dart:16`) เป็นเจ้าของเพียงที่เดียว เพราะ HomeScreen เป็นหน้าที่แสดงรายการทั้งหมดและอยู่ตลอดการใช้งาน ส่วน `AddScreen` ถูกสร้างชั่วคราวตอนเพิ่มหนังสือและถูกทำลายทันทีเมื่อ pop กลับ ถ้าเก็บไว้ใน AddScreen ข้อมูลจะหายเมื่อปิดหน้าและหน้าอื่นเข้าถึงไม่ได้
- controller ถูก dispose ที่ไหน: ใน `dispose()` ของ `_AddScreenState` (`lib/screens/add_screen.dart:19-23`) ได้แก่ `_titleController.dispose();` (บรรทัด 20) และ `_pagesController.dispose();` (บรรทัด 21)

## การใช้ AI และแหล่งข้อมูล (ต้องกรอก ไม่หักคะแนนที่ใช้)
- ใช้อะไร (เช่น docs.flutter.dev, โค้ด Lab L4, ChatGPT, Copilot) และใช้ทำส่วนไหน: ใช้โค้ดแนวทางจาก Lab L3 (Form/validation/`dispose`) และ Lab L4 (การส่งข้อมูลระหว่างหน้าด้วย `Navigator.push`/`pop` และ `mounted`) ร่วมกับ Antigravity ช่วยวางขั้นตอน เตรียมโปรเจกต์ `flutter create`/`pub get` รันแอปบน `emulator-5554` เพื่อแคปภาพ 4 รูป ทดสอบลบ `setState` ใน A2 และร่างคำตอบใน `ANSWERS.md`
- ตรวจหรือแก้อะไรเองหลังได้คำตอบ: ตรวจรหัสนักศึกษา `67116368` (`minTitle = 5`, `maxPages = 400`), ใส่โค้ดใน `lib/` ครบทุกไฟล์, ตรวจภาพหน้าจอทั้ง 4 ภาพให้ตรงเงื่อนไขและข้อความบังคับ, ตรวจเลขบรรทัดจริงใน `ANSWERS.md` และเตรียมตรวจสอบก่อนแพ็ก zip ส่ง
