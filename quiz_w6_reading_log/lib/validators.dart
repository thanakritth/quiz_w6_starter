import 'config.dart';

String? validateTitle(String? v) {
  final text = v?.trim() ?? '';
  if (text.isEmpty) return 'กรุณากรอกชื่อหนังสือ';
  if (text.length < minTitle) return 'ชื่อต้องยาวอย่างน้อย $minTitle ตัวอักษร';
  return null;
}

String? validatePages(String? v) {
  final text = v?.trim() ?? '';
  if (text.isEmpty) return 'กรุณากรอกจำนวนหน้า';
  final pages = int.tryParse(text);
  if (pages == null) return 'จำนวนหน้าต้องเป็นจำนวนเต็ม';
  if (pages < 1 || pages > maxPages) {
    return 'จำนวนหน้าต้องอยู่ระหว่าง 1–$maxPages';
  }
  return null;
}

String limitsText() => 'ชื่อ ≥ $minTitle ตัวอักษร · 1–$maxPages หน้า';