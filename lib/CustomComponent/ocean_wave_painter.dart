

import 'package:flutter/material.dart';
import 'dart:math';

class OceanWavePainter extends CustomPainter {
  final double animationValue;
  final Color color;

  OceanWavePainter({required this.animationValue, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path();
    final waveHeight = 15.0;
    
    path.moveTo(0, size.height * 0.6);
    
    // Create multiple overlapping waves
    for (double i = 0; i <= size.width; i++) {
      final wave1 = sin((i / 50 + animationValue * 4) * pi) * waveHeight;
      final wave2 = sin((i / 30 + animationValue * 3) * pi) * waveHeight * 0.5;
      final y = size.height * 0.6 + wave1 + wave2;
      path.lineTo(i, y);
    }
    
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();
    
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(OceanWavePainter oldDelegate) => true;
}