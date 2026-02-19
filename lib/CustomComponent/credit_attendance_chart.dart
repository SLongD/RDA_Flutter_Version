import 'package:flutter/material.dart';
import 'dart:math' as math;

class CreditAttendanceChart extends StatelessWidget {
  final int score;
  final String updatedDate;
  final int maxScore;

  const CreditAttendanceChart({
    super.key,
    required this.score,
    this.updatedDate = 'Updated Oct 06, 2025',
    this.maxScore = 10,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'Statistics',
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey,
            fontWeight: FontWeight.w400,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Credit Attitude',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 16),
        
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return CustomPaint(
                painter: GaugePainter(score: score, maxScore: maxScore),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 20),
                      Text(
                        '$score',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1A1F36),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        Center(
          child: Text(
            'Your score is $score',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
        ),
      ],
    );
  }
}

class GaugePainter extends CustomPainter {
  final int score;
  final int maxScore;

  GaugePainter({required this.score, this.maxScore = 10});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.7);
    final radius = size.width * 0.45;
    final strokeWidth = 12.0;
    final gapAngle = 0.10;

    // Define the segments with colors and gaps
    final segments = [
      _GaugeSegment(
        color: const Color(0xFFFF6B9D),
        startAngle: math.pi,
        sweepAngle: math.pi * 0.35 - gapAngle,
      ),
      _GaugeSegment(
        color: const Color(0xFFFFB3C7),
        startAngle: math.pi + math.pi * 0.35 + gapAngle,
        sweepAngle: math.pi * 0.15 - gapAngle * 2,
      ),
      _GaugeSegment(
        color: const Color(0xFFFFF176),
        startAngle: math.pi + math.pi * 0.5 + gapAngle,
        sweepAngle: math.pi * 0.25 - gapAngle * 2,
      ),
      _GaugeSegment(
        color: const Color(0xFF81C784),
        startAngle: math.pi + math.pi * 0.75 + gapAngle,
        sweepAngle: math.pi * 0.25 - gapAngle,
      ),
    ];

    // Draw each segment
    for (var segment in segments) {
      final paint = Paint()
        ..color = segment.color
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        segment.startAngle,
        segment.sweepAngle,
        false,
        paint,
      );
    }

    // Draw current score indicator
    _drawScoreIndicator(canvas, center, radius, strokeWidth);
  }

  void _drawScoreIndicator(Canvas canvas, Offset center, double radius, double strokeWidth) {
    // Calculate angle for current score
    final scoreAngle = math.pi + (math.pi * score / maxScore);
    
    // Determine which color segment the score is in
    Color indicatorColor;
    if (score <= 3.5) {
      indicatorColor = const Color(0xFFFF6B9D); // Pink
    } else if (score <= 5) {
      indicatorColor = const Color(0xFFFFB3C7); // Light Pink
    } else if (score <= 7.5) {
      indicatorColor = const Color(0xFFFFF176); // Yellow
    } else {
      indicatorColor = const Color(0xFF81C784); // Green
    }
    
    // Draw indicator dot on the arc
    final indicatorRadius = radius;
    final indicatorX = center.dx + indicatorRadius * math.cos(scoreAngle);
    final indicatorY = center.dy + indicatorRadius * math.sin(scoreAngle);

    // Draw shadow first
    final shadowPaint = Paint()
      ..color = Colors.black.withValues(alpha:  0.3)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);
    canvas.drawCircle(Offset(indicatorX + 1, indicatorY + 2), 10, shadowPaint);

    // Draw outer ring (lighter color)
    final outerRingPaint = Paint()
      ..color = indicatorColor.withValues(alpha:  0.7)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(indicatorX, indicatorY), 10, outerRingPaint);

    // Draw inner dot with the segment color
    final dotPaint = Paint()
      ..color = indicatorColor
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(indicatorX, indicatorY), 6, dotPaint);
  }

  @override
  bool shouldRepaint(GaugePainter oldDelegate) => 
      oldDelegate.score != score || oldDelegate.maxScore != maxScore;
}

class _GaugeSegment {
  final Color color;
  final double startAngle;
  final double sweepAngle;

  _GaugeSegment({
    required this.color,
    required this.startAngle,
    required this.sweepAngle,
  });
}