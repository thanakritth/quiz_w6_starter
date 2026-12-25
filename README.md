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
- input ที่ถูกปฏิเสธ (ยาว minTitle − 1 หลัง trim) คือ `"dart"` (4 ตัวอักษร) ข้อความ error ที่ขึ้น: `ชื่อต้องยาวอย่างน้อย 5 ตัวอักษร` → `screenshots/s2_error.png` (ส่วนช่องจำนวนหน้ากรอก `"450"` ขึ้น `จำนวนหน้าต้องอยู่ระหว่าง 1–400`)
- input ที่ผ่านพอดีขอบ (ยาว minTitle มีช่องว่างหน้า/หลัง) คือ `"  books  "` (หลัง trim เหลือ `"books"` 5 ตัวอักษรพอดี หน้า `"400"`) บันทึกผ่านและแสดงเป็น `books` ใน `screenshots/s3_list.png`
- ทำไมช่องว่างหน้า/หลังไม่ทำให้ผลผิด: บรรทัดที่ 4 ใช้ `v?.trim() ?? ''` ตัดช่องว่างหัวท้ายออกก่อนเช็ก `text.isEmpty` กับ `text.length < minTitle` (ตอนบันทึกที่ `lib/screens/add_screen.dart:27` ก็ `.trim()` ก่อนสร้าง `Book` ด้วย) ช่องว่างเลยไม่โดนเอามานับรวมเป็นความยาวชื่อ

## A2 · setState (Q1)
- บรรทัดที่เรียก setState หลังกด "อ่านจบแล้ว" (`lib/screens/home_screen.dart:33`):
  ```dart
  setState(() => book.finished = true);
  ```
- ลองลบ setState ออกเฉพาะบรรทัดนั้น (เปลี่ยน `book.finished = true;` ตรง ๆ) แล้วรันใหม่ เห็นอะไรบนจอ และทำไม: หน้า Home ยังโชว์ `อ่านจบ 0/1 เล่ม` ไอคอนยังเป็น `Icons.menu_book` และชื่อหนังสือไม่ขีดฆ่า ทั้งที่ค่า `book.finished` เปลี่ยนเป็น `true` ในหน่วยความจำแล้ว (ต่างจากตอนมี `setState` ที่ขึ้น `อ่านจบ 1/1 เล่ม` และไอคอนเป็น `Icons.check_circle`) สาเหตุเพราะไม่ได้เรียก `setState` เลยไม่มีการบอก Flutter ให้ rebuild หน้าจอใหม่
- (ใส่ setState กลับคืนแล้วที่ `lib/screens/home_screen.dart:33`)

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
- ในแอปของฉัน ถ้ากด Back ที่หน้าเพิ่มหนังสือ ค่าที่ได้คืออะไร และบรรทัดไหนจัดการ: ได้ `null` กลับมา ดักไว้ที่ `lib/screens/home_screen.dart:23` (`if (!mounted || book == null) return;`) เลยออกทันที ไม่เพิ่มอะไรลง `_books`
- ทำไมต้องตรวจ mounted หลัง await: ระหว่างรอผลกลับมาจาก AddScreen ตัว HomeScreen อาจถูกถอดออกจาก widget tree ไปแล้ว ถ้ายังเรียก `setState` หรือใช้ `context` ต่อก็จะ error เลยเช็ก `!mounted` ดักไว้ก่อน

## A4 · ข้อมูลระหว่างหน้า (Q2)
- Home ส่งอะไรให้ DetailScreen และส่งทางไหน: ส่ง `Book` เข้าไปทาง constructor `DetailScreen(book: book)` (`lib/screens/home_screen.dart:30`) ตัวหน้ารายละเอียดรับไว้ที่ `const DetailScreen({super.key, required this.book});` (`lib/screens/detail_screen.dart:6`) เก็บเป็น `final Book book;` (`lib/screens/detail_screen.dart:8`)
- DetailScreen ส่งอะไรกลับ: ส่ง `true` (`bool`) กลับทาง `Navigator.pop(context, true)` (`lib/screens/detail_screen.dart:39`) ถ้ากด Back จะได้ `null` ซึ่งดักด้วย `done != true` ที่ `lib/screens/home_screen.dart:32`
- list ของหนังสืออยู่ที่ไหน ทำไมไม่เก็บใน AddScreen: เก็บเป็น `final List<Book> _books = [];` ที่ `_HomeScreenState` ที่เดียว (`lib/screens/home_screen.dart:16`) เพราะ Home เป็นหน้าหลักที่แสดงรายการทั้งหมด ส่วน AddScreen เปิดมาแค่ตอนเพิ่มหนังสือ พอ pop กลับหน้าก็ถูกปิดทิ้ง ถ้าเก็บไว้ในนั้นข้อมูลจะหายตอนปิดหน้าและหน้าอื่นก็เรียกใช้ไม่ได้
- controller ถูก dispose ที่ไหน: ใน `dispose()` ของ `_AddScreenState` (`lib/screens/add_screen.dart:19-23`) เรียก `_titleController.dispose();` (บรรทัด 20) กับ `_pagesController.dispose();` (บรรทัด 21)

## การใช้ AI และแหล่งข้อมูล (ต้องกรอก ไม่หักคะแนนที่ใช้)
- ใช้อะไร (เช่น docs.flutter.dev, โค้ด Lab L4, ChatGPT, Copilot) และใช้ทำส่วนไหน: ดูแนวโค้ดจาก Lab L3 (Form, validation, `dispose`) กับ Lab L4 (`Navigator.push`/`pop` และเช็ก `mounted`) และใช้ Antigravity ช่วยวางขั้นตอน รัน `flutter create`/`pub get` แคปภาพบน `emulator-5554` ทดสอบถอด `setState` ใน A2 และร่างคำตอบในไฟล์นี้
- ตรวจหรือแก้อะไรเองหลังได้คำตอบ: แก้โค้ดใน `lib/` ตามขั้นตอน ตรวจค่ารหัส `67116368` (`minTitle = 5`, `maxPages = 400`) เช็กภาพทั้ง 4 รูปกับเงื่อนไขโจทย์ และตรวจเลขบรรทัดในไฟล์นี้ให้ตรงโค้ดจริงก่อนส่ง
