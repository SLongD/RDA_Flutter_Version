// lib/Service/excel_upload_service.dart

import 'dart:io';
import 'package:excel/excel.dart';
import 'package:file_picker/file_picker.dart';

class ExcelUploadService {
  /// Opens file picker, reads the Excel file, and returns parsed rows.
  /// Each row is a Map<String, dynamic> where key = column header.
  static Future<List<Map<String, dynamic>>?> pickAndParseExcel() async {
    try {
      // Open file picker filtered to Excel files only
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['xlsx', 'xls'],
        withData: true, // important for reading bytes directly
      );

      if (result == null || result.files.isEmpty) return null; // User cancelled

      final file = result.files.first;

      // Read bytes — works on all platforms
      List<int> bytes;
      if (file.bytes != null) {
        bytes = file.bytes!;
      } else if (file.path != null) {
        bytes = await File(file.path!).readAsBytes();
      } else {
        throw Exception('Could not read file');
      }

      // Parse with the excel package
      final excel = Excel.decodeBytes(bytes);

      // Use the first sheet
      final sheetName = excel.tables.keys.first;
      final sheet = excel.tables[sheetName]!;

      final rows = sheet.rows;
      if (rows.isEmpty) return [];

      // First row = headers
      final headers = rows.first
          .map((cell) => cell?.value?.toString() ?? '')
          .toList();

      // Map remaining rows to List<Map<String, dynamic>>
      final data = <Map<String, dynamic>>[];
      for (int i = 1; i < rows.length; i++) {
        final row = rows[i];
        final map = <String, dynamic>{};
        for (int j = 0; j < headers.length; j++) {
          map[headers[j]] = j < row.length ? row[j]?.value?.toString() ?? '' : '';
        }
        data.add(map);
      }

      return data;
    } catch (e) {
      throw Exception('Failed to parse Excel: $e');
    }
  }
}