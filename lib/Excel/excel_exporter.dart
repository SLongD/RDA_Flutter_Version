// ============================================================
// dependencies:
//   excel: ^4.0.0
//   path_provider: ^2.1.2
//   share_plus: ^12.0.1
// ============================================================

import 'dart:io';
import 'package:excel/excel.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:flutter_start/Model/attendance_model.dart';
import 'package:flutter_start/service/Hive/attendance_hive_service.dart';

// ─────────────────────────────────────────────
// 1. EXPORT FUNCTION
// ─────────────────────────────────────────────

class ExcelExporter {
  /// Call this from your existing button.
  static Future<void> export(BuildContext context) async {
    // Fetch real data from Hive
    final service = AttendanceHiveService();
    final data = await service.getAll();

    if (!context.mounted) return;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => _ExportBottomSheet(data: data),
    );
  }

  // Core file generation
  static Future<String> generateFile(List<AttendanceModel> data) async {
    final excel = Excel.createExcel();
    final sheet = excel['Attendance Report'];
    excel.delete('Sheet1');

    // ── Header style ──────────────────────────────────────────
    final headerStyle = CellStyle(
      bold: true,
      fontColorHex: ExcelColor.white,
      backgroundColorHex: ExcelColor.fromHexString('#1A73E8'),
      horizontalAlign: HorizontalAlign.Center,
      verticalAlign: VerticalAlign.Center,
    );

    final headers = [
      'No.',
      'Employee Name',
      'Date',
      'Check In',
      'Check Out',
      'Status',
    ];

    for (var i = 0; i < headers.length; i++) {
      final cell = sheet.cell(
        CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 0),
      );
      cell.value = TextCellValue(headers[i]);
      cell.cellStyle = headerStyle;
    }

    // ── Status color helper ───────────────────────────────────
    CellStyle statusStyle(String? status) {
      switch (status) {
        case 'Present':
          return CellStyle(
            fontColorHex: ExcelColor.fromHexString('#1E8B4F'),
            bold: true,
            horizontalAlign: HorizontalAlign.Center,
          );
        case 'Late':
          return CellStyle(
            fontColorHex: ExcelColor.fromHexString('#D68910'),
            bold: true,
            horizontalAlign: HorizontalAlign.Center,
          );
        case 'Absent':
          return CellStyle(
            fontColorHex: ExcelColor.fromHexString('#C0392B'),
            bold: true,
            horizontalAlign: HorizontalAlign.Center,
          );
        default:
          return CellStyle(horizontalAlign: HorizontalAlign.Center);
      }
    }

    // ── Data rows ─────────────────────────────────────────────
    for (var i = 0; i < data.length; i++) {
      final item = data[i];
      final rowIndex = i + 1;
      final rowBg = i.isEven
          ? ExcelColor.fromHexString('#F8F9FA')
          : ExcelColor.white;

      final baseStyle = CellStyle(backgroundColorHex: rowBg);
      final centerStyle = CellStyle(
        backgroundColorHex: rowBg,
        horizontalAlign: HorizontalAlign.Center,
      );

      void addCell(int col, CellValue value, {CellStyle? style}) {
        final cell = sheet.cell(
          CellIndex.indexByColumnRow(columnIndex: col, rowIndex: rowIndex),
        );
        cell.value = value;
        cell.cellStyle = style ?? baseStyle;
      }

      final userName = item.user != null
          ? '${item.user!.firstName ?? ''} ${item.user!.lastName ?? ''}'.trim()
          : '-';

      addCell(0, IntCellValue(i + 1), style: centerStyle);
      addCell(1, TextCellValue(userName));
      addCell(2, TextCellValue(item.attendanceDate ?? '-'), style: centerStyle);
      addCell(3, TextCellValue(item.checkInTime ?? '-'), style: centerStyle);
      addCell(4, TextCellValue(item.checkOutTime ?? '-'), style: centerStyle);

      // Status cell with color
      final sStyle = statusStyle(item.status).copyWith(
        backgroundColorHexVal: rowBg,
      );
      addCell(5, TextCellValue(item.status ?? '-'), style: sStyle);
    }

    // ── Summary rows ──────────────────────────────────────────
    final summaryRow = data.length + 2;
    final presentCount = data.where((a) => a.status == 'Present').length;
    final lateCount = data.where((a) => a.status == 'Late').length;
    final absentCount = data.where((a) => a.status == 'Absent').length;

    void addSummary(int row, String label, int count, String hexColor) {
      final labelCell = sheet.cell(
        CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row),
      );
      labelCell.value = TextCellValue(label);
      labelCell.cellStyle = CellStyle(
        bold: true,
        fontColorHex: ExcelColor.fromHexString(hexColor),
      );

      final countCell = sheet.cell(
        CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row),
      );
      countCell.value = IntCellValue(count);
      countCell.cellStyle = CellStyle(bold: true);
    }

    addSummary(summaryRow,     'Total Present:', presentCount, '#1E8B4F');
    addSummary(summaryRow + 1, 'Total Late:',    lateCount,    '#D68910');
    addSummary(summaryRow + 2, 'Total Absent:',  absentCount,  '#C0392B');
    addSummary(summaryRow + 3, 'Total Records:', data.length,  '#1A73E8');

    // ── Column widths ─────────────────────────────────────────
    final widths = [6.0, 24.0, 14.0, 12.0, 12.0, 12.0];
    for (var i = 0; i < widths.length; i++) {
      sheet.setColumnWidth(i, widths[i]);
    }

    // ── Save ──────────────────────────────────────────────────
    final dir = await getApplicationDocumentsDirectory();
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final path = '${dir.path}/attendance_report_$timestamp.xlsx';
    final fileBytes = excel.save();
    if (fileBytes == null) throw Exception('Failed to generate Excel bytes');
    File(path).writeAsBytesSync(fileBytes);

    debugPrint('📄 Excel saved at: $path'); // copy this path and run: open <path>
    return path;
  }
}

// ─────────────────────────────────────────────
// 2. EXPORT BOTTOM SHEET UI
// ─────────────────────────────────────────────

class _ExportBottomSheet extends StatefulWidget {
  final List<AttendanceModel> data;
  const _ExportBottomSheet({required this.data});

  @override
  State<_ExportBottomSheet> createState() => _ExportBottomSheetState();
}

class _ExportBottomSheetState extends State<_ExportBottomSheet>
    with SingleTickerProviderStateMixin {
  _ExportState _state = _ExportState.loading;
  String? _filePath;
  String _errorMessage = '';

  late final AnimationController _checkController;
  late final Animation<double> _checkAnimation;

  @override
  void initState() {
    super.initState();
    _checkController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _checkAnimation = CurvedAnimation(
      parent: _checkController,
      curve: Curves.elasticOut,
    );
    _startExport();
  }

  @override
  void dispose() {
    _checkController.dispose();
    super.dispose();
  }

  Future<void> _startExport() async {
    try {
      await Future.delayed(const Duration(milliseconds: 600));
      final path = await ExcelExporter.generateFile(widget.data);
      if (!mounted) return;
      setState(() {
        _filePath = path;
        _state = _ExportState.success;
      });
      _checkController.forward();
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = e.toString();
        _state = _ExportState.error;
      });
    }
  }

  Future<void> _shareFile() async {
    if (_filePath == null) return;
    await Share.shareXFiles(
      [XFile(_filePath!)],
      subject: 'Attendance Report',
    );
  }

  @override
  Widget build(BuildContext context) {
    // Count summary for display
    final presentCount = widget.data.where((a) => a.status == 'Present').length;
    final lateCount    = widget.data.where((a) => a.status == 'Late').length;
    final absentCount  = widget.data.where((a) => a.status == 'Absent').length;

    return Container(
      margin: const EdgeInsets.fromLTRB(12, 0, 12, 24),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 30,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Drag handle
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 28),
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 400),
              child: _buildContent(presentCount, lateCount, absentCount),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContent(int present, int late, int absent) {
    switch (_state) {
      case _ExportState.loading:
        return _LoadingContent(
          key: const ValueKey('loading'),
          rowCount: widget.data.length,
        );
      case _ExportState.success:
        return _SuccessContent(
          key: const ValueKey('success'),
          checkAnimation: _checkAnimation,
          rowCount: widget.data.length,
          present: present,
          late: late,
          absent: absent,
          onShare: _shareFile,
          onDismiss: () => Navigator.pop(context),
        );
      case _ExportState.error:
        return _ErrorContent(
          key: const ValueKey('error'),
          message: _errorMessage,
          onRetry: () {
            setState(() => _state = _ExportState.loading);
            _startExport();
          },
        );
    }
  }
}

enum _ExportState { loading, success, error }

// ── Loading ───────────────────────────────────

class _LoadingContent extends StatelessWidget {
  final int rowCount;
  const _LoadingContent({super.key, required this.rowCount});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(
          width: 56,
          height: 56,
          child: CircularProgressIndicator(strokeWidth: 3),
        ),
        const SizedBox(height: 20),
        Text('Building Attendance Report…',
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        Text('Processing $rowCount records',
            style: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(color: Colors.grey)),
        const SizedBox(height: 8),
      ],
    );
  }
}

// ── Success ───────────────────────────────────

class _SuccessContent extends StatelessWidget {
  final Animation<double> checkAnimation;
  final int rowCount, present, late, absent;
  final VoidCallback onShare, onDismiss;

  const _SuccessContent({
    super.key,
    required this.checkAnimation,
    required this.rowCount,
    required this.present,
    required this.late,
    required this.absent,
    required this.onShare,
    required this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF1E8B4F);
    return Column(
      children: [
        ScaleTransition(
          scale: checkAnimation,
          child: Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: green.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.check_circle_rounded, color: green, size: 44),
          ),
        ),
        const SizedBox(height: 20),
        Text('Export Complete!',
            style: Theme.of(context)
                .textTheme
                .titleLarge
                ?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Text('$rowCount attendance records exported',
            style: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(color: Colors.grey)),
        const SizedBox(height: 24),

        // Attendance summary chips
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _StatusChip(label: 'Present', count: present, color: green),
            const SizedBox(width: 8),
            _StatusChip(label: 'Late',    count: late,    color: const Color(0xFFD68910)),
            const SizedBox(width: 8),
            _StatusChip(label: 'Absent',  count: absent,  color: const Color(0xFFC0392B)),
          ],
        ),

        const SizedBox(height: 28),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: onDismiss,
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Close'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 2,
              child: ElevatedButton.icon(
                onPressed: onShare,
                icon: const Icon(Icons.ios_share_rounded, size: 18),
                label: const Text('Share / Save'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1A73E8),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
      ],
    );
  }
}

class _StatusChip extends StatelessWidget {
  final String label;
  final int count;
  final Color color;
  const _StatusChip({required this.label, required this.count, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        //border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Text('$count',
              style: TextStyle(
                  fontWeight: FontWeight.bold, color: color, fontSize: 16)),
          Text(label,
              style: TextStyle(fontSize: 11, color: color.withOpacity(0.8))),
        ],
      ),
    );
  }
}

// ── Error ─────────────────────────────────────

class _ErrorContent extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  const _ErrorContent({super.key, required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(
            color: Colors.red.shade50,
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.error_outline_rounded,
              color: Colors.red.shade400, size: 44),
        ),
        const SizedBox(height: 20),
        Text('Export Failed',
            style: Theme.of(context)
                .textTheme
                .titleLarge
                ?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Text(message,
            textAlign: TextAlign.center,
            style: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(color: Colors.grey)),
        const SizedBox(height: 28),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh_rounded, size: 18),
            label: const Text('Try Again'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.shade400,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ),
        const SizedBox(height: 4),
      ],
    );
  }
}
