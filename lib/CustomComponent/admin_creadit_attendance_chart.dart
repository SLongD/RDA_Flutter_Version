import 'package:flutter/material.dart';
import 'dart:math' as math;

class AdminCreditAttendanceChart extends StatelessWidget {
  final int score;
  final int maxScore;
  final String updatedDate;

  const AdminCreditAttendanceChart({
    super.key,
    required this.score,
    this.maxScore = 30,
    this.updatedDate = 'Updated Oct 06, 2025',
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: CustomPaint(
                painter: PresentGaugePainter(
                  score: score,
                  maxScore: maxScore,
                ),
                child: Align(
                  alignment: const Alignment(0, 0.4),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '$score',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF81C784),
                        ),
                      ),
                      const SizedBox(height: 15),
                      const Text(
                        'Present',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF81C784),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          
          ],
        );
      },
    );
  }
}

class PresentGaugePainter extends CustomPainter {
  final int score;
  final int maxScore;

  static const Color _green = Color(0xFF81C784);

  PresentGaugePainter({required this.score, required this.maxScore});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.65);
    final radius = math.min(size.width, size.height) * 0.42;
    const strokeWidth = 18.0;
    final percentage = (score / maxScore).clamp(0.0, 1.0);

    // Background arc
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      math.pi,
      math.pi,
      false,
      Paint()
        ..color = _green.withValues(alpha: 0.15)
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round,
    );

    // Filled arc
    if (percentage > 0) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        math.pi,
        math.pi * percentage,
        false,
        Paint()
          ..color = _green
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth
          ..strokeCap = StrokeCap.round,
      );
    }
  }

  @override
  bool shouldRepaint(PresentGaugePainter oldDelegate) =>
      oldDelegate.score != score || oldDelegate.maxScore != maxScore;
}