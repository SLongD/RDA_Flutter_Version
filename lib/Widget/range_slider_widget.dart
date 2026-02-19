import 'package:flutter/material.dart';
import 'package:flutter_start/ViewModel/location_view_model.dart';
import 'package:provider/provider.dart';

class RangeSliderWidget extends StatefulWidget {
  final ValueChanged<double?>? onValueChange;

  const RangeSliderWidget({super.key, this.onValueChange});
  @override
  _RangeSliderWidgetState createState() => _RangeSliderWidgetState();
}

class _RangeSliderWidgetState extends State<RangeSliderWidget> {
  double _currentValue = 100; 

  @override
  Widget build(BuildContext context) {
    
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
            padding: EdgeInsets.symmetric(vertical: 15),
            decoration: BoxDecoration(
                color: Colors.blue.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(8)),
            child: Center(
              child: Text(
                "$_currentValue meters",
                style: TextStyle(
                    color: Colors.blue,
                    fontSize: 28,
                    fontWeight: FontWeight.bold),
              ),
            ),
        ),
        const SizedBox(height: 20),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            trackHeight: 20,
            activeTrackColor: const Color(0xFF3B9EFF),
            inactiveTrackColor: const Color(0xFFE8E8E8),
            thumbColor: const Color(0xFF1A7FE8),
            thumbShape: const _VerticalLineThumbShape(),
            overlayShape: SliderComponentShape.noOverlay,
            tickMarkShape: const _DotTickMarkShape(),
            activeTickMarkColor: Colors.white,
            inactiveTickMarkColor: const Color(0xFFBBBBBB),
            trackShape: const RoundedRectSliderTrackShape(),
          ),
          child: Slider(
            value: _currentValue,
            min: 10,
            max: 100,
            divisions: 9,
            onChanged: (double value) {
              setState(() {
                _currentValue = value;
              });
            },
          ),
        ),
        const SizedBox(height:10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text('10m', style: TextStyle(fontSize: 14, color: Colors.black87)),
              Text('100m', style: TextStyle(fontSize: 14, color: Colors.black87)),
            ],
          ),
        ),
      ],
    );
  }
}

// Custom thumb that looks like a vertical line
class _VerticalLineThumbShape extends SliderComponentShape {
  const _VerticalLineThumbShape();

  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) {
    return const Size(4, 40);
  }

  @override
  void paint(
    PaintingContext context,
    Offset center, {
    required Animation<double> activationAnimation,
    required Animation<double> enableAnimation,
    required bool isDiscrete,
    required TextPainter labelPainter,
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required TextDirection textDirection,
    required double value,
    required double textScaleFactor,
    required Size sizeWithOverflow,
  }) {
    final canvas = context.canvas;

    // 1. White background with padding
    const double thumbHeight = 60;
    const double thumbWidth = 20;
    const double radius = 6;

    final bgPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final bgRect = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: center,
        width: thumbWidth,
        height: thumbHeight,
      ),
      const Radius.circular(radius),
    );

    canvas.drawRRect(bgRect, bgPaint);

    // final borderPaint = Paint()
    //   ..color = Colors.grey.withOpacity(0.3)
    //   ..style = PaintingStyle.stroke
    //   ..strokeWidth = 1;
    // canvas.drawRRect(bgRect, borderPaint);


    // 2. Blue vertical line on top
    final linePaint = Paint()
      ..color = const Color(0xFF1A7FE8)
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
      Offset(center.dx, center.dy - 20), 
      Offset(center.dx, center.dy + 20),
      linePaint,
    );
  }
}

// Custom tick marks that look like dots
class _DotTickMarkShape extends SliderTickMarkShape {
  const _DotTickMarkShape();

  @override
  Size getPreferredSize({required SliderThemeData sliderTheme, required bool isEnabled}) {
    return const Size(6, 6);
  }

  @override
  void paint(
    PaintingContext context,
    Offset center, {
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required Animation<double> enableAnimation,
    required TextDirection textDirection,
    required Offset thumbCenter,
    required bool isEnabled,
  }) {
    final canvas = context.canvas;
    final isActive = center.dx <= thumbCenter.dx;
    final paint = Paint()
      ..color = isActive ? Colors.white : Colors.lightBlue
      ..style = PaintingStyle.fill;

    canvas.drawCircle(center, 3, paint);
  }
}