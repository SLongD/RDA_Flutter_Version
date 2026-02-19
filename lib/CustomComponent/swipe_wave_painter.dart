
import 'dart:math';
import 'package:flutter/material.dart';

class SwipeWavePainter extends CustomPainter {
  final double animationValue;
  final Color color;

  SwipeWavePainter({required this.animationValue, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, 3);

    final path = Path();
    
    // Wave parameters
    final waveHeight = 12.0;
    final waveFrequency = 2.0;
    
    // Start from left
    path.moveTo(0, size.height * 0.5);
    
    // Create flowing wave across the button
    for (double i = 0; i <= size.width; i += 2) {
      final x = i;
      final wave1 = sin((i / size.width * waveFrequency * 2 * pi) + 
                        (animationValue * 2 * pi)) * waveHeight;
      final wave2 = cos((i / size.width * waveFrequency * 3 * pi) + 
                        (animationValue * 3 * pi)) * (waveHeight * 0.5);
      final y = size.height * 0.5 + wave1 + wave2;
      
      path.lineTo(x, y);
    }
    
    // Complete the path
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();
    
    canvas.drawPath(path, paint);
    
    // Add a second layer for depth
    final paint2 = Paint()
      ..color = color.withValues(alpha: 0.2)
      ..style = PaintingStyle.fill;
      
    final path2 = Path();
    path2.moveTo(0, size.height * 0.3);
    
    for (double i = 0; i <= size.width; i += 2) {
      final wave = sin((i / size.width * 3 * pi) - (animationValue * 2 * pi)) * 8;
      path2.lineTo(i, size.height * 0.3 + wave);
    }
    
    path2.lineTo(size.width, size.height);
    path2.lineTo(0, size.height);
    path2.close();
    
    canvas.drawPath(path2, paint2);
  }

  @override
  bool shouldRepaint(SwipeWavePainter oldDelegate) => true;
}