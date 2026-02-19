
import 'dart:math';
import 'package:flutter/material.dart';

class ProgressWavePainter extends CustomPainter {
  final double animationValue;
  final double swipeProgress; // 0.0 to 1.0
  final Color color;

  ProgressWavePainter({
    required this.animationValue,
    required this.swipeProgress,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path();
    final waveWidth = size.width * swipeProgress; // Wave covers up to swipe position
    final waveHeight = 15.0;
    
    if (waveWidth > 0) {
      path.moveTo(0, size.height * 0.5);
      
      for (double i = 0; i <= waveWidth; i += 2) {
        final wave = sin((i / 40 + animationValue * 4) * pi) * waveHeight;
        path.lineTo(i, size.height * 0.5 + wave);
      }
      
      path.lineTo(waveWidth, size.height);
      path.lineTo(0, size.height);
      path.close();
      
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(ProgressWavePainter oldDelegate) => true;
}