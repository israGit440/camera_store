import 'dart:io';
import 'package:excel/excel.dart';
import 'package:file_picker/file_picker.dart';
import 'package:uuid/uuid.dart';
import '../models/product_model.dart';

class ExcelService {
  static Future<List<ProductModel>?> pickAndReadExcel() async {
    // فتح File Picker
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['xlsx', 'xls'],
    );

    if (result == null) return null;

    final file = File(result.files.single.path!);
    final bytes = file.readAsBytesSync();
    final excel = Excel.decodeBytes(bytes);

    final List<ProductModel> products = [];
    const uuid = Uuid();

    // قراءة أول شيت
    final sheet = excel.tables[excel.tables.keys.first];
    if (sheet == null) return null;

    // نبدأ من السطر الثاني (السطر الأول عناوين)
    for (int i = 1; i < sheet.maxRows; i++) {
      final row = sheet.row(i);
      if (row.isEmpty) continue;

      products.add(ProductModel(
        id: uuid.v4(),
        name: row[0]?.value?.toString() ?? '',
        brand: row[1]?.value?.toString() ?? '',
        price: double.tryParse(row[2]?.value?.toString() ?? '0') ?? 0,
        quantity: int.tryParse(row[3]?.value?.toString() ?? '0') ?? 0,
        imageUrl: row[4]?.value?.toString() ?? '',
        category: row[5]?.value?.toString() ?? '',
      ));
    }

    return products;
  }
}