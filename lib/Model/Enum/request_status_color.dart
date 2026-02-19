import 'package:flutter/material.dart';

enum RequestStatusColor {
  approved('Approved'),
  pending('Pending'),
  rejected('Rejected'),
  unknown('Unknown');

  final String status;
  const RequestStatusColor(this.status);

  // 🔹 Convert String → Enum
  static RequestStatusColor fromStatus(String? status) {
    return RequestStatusColor.values.firstWhere(
      (e) => e.status.toLowerCase() == status?.toLowerCase(),
      orElse: () => RequestStatusColor.unknown,
    );
  }

  Color getStatusColor() {
    switch (this) {
      case RequestStatusColor.approved:
        return Colors.lightBlue;
      case RequestStatusColor.pending:
        return const Color.fromARGB(255, 255, 153, 0);
      case RequestStatusColor.rejected:
        return const Color.fromARGB(255, 255, 0, 0);
      default:
        return Colors.grey;
    }
  }

  Color getStatusBackgroundColor() {
    switch (this) {
      case RequestStatusColor.approved:
        return Colors.lightBlue.withValues(alpha: 0.1);
      case RequestStatusColor.pending:
        return const Color.fromARGB(18, 255, 153, 0);
      case RequestStatusColor.rejected:
        return const Color.fromARGB(18, 255, 0, 0);
      default:
        return Colors.grey.withValues(alpha: 0.1);
    }
  }
}
