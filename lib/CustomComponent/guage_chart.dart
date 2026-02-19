import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class GaugeChart extends StatelessWidget {
  final double score;
  final double maxScore;
  final Color fillColor;
  final Color backgroundColor;
  final double? size;
  final String? status;


  const GaugeChart({
    super.key,
    required this.score,
    this.maxScore = 30,
    this.fillColor = Colors.green,
    this.backgroundColor = const Color(0xFFE0E0E0),
    this.size,
    this.status
  });

  Color getColorByStatus() {
    switch (status) {
      case 'Present':
        return Colors.green;
      case 'Late':
        return Colors.orange;
      case 'Absent':
        return Colors.red;
      default:
        return Colors.grey; // default color
    }
  }
  
  @override
  Widget build(BuildContext context) {
    double percentage = score / maxScore;

    return LayoutBuilder(
      builder: (context, constraints) {
        // Handle infinite constraints by using a default size or provided size
        double chartSize;
        
        if (size != null) {
          chartSize = size!;
        } else if (constraints.maxWidth.isFinite && constraints.maxHeight.isFinite) {
          chartSize = constraints.maxWidth < constraints.maxHeight
              ? constraints.maxWidth
              : constraints.maxHeight;
        } else if (constraints.maxWidth.isFinite) {
          chartSize = constraints.maxWidth;
        } else if (constraints.maxHeight.isFinite) {
          chartSize = constraints.maxHeight;
        } else {
          chartSize = 180; // Default size when both are infinite
        }

        return SizedBox(
          width: chartSize,
          height: chartSize,
          child: Stack(
            alignment: Alignment.center,
            children: [
              PieChart(
                PieChartData(
                  startDegreeOffset: 90,
                  sectionsSpace: 0,
                  centerSpaceRadius: chartSize * 0.33,
                  borderData: FlBorderData(show: false),
                  pieTouchData: PieTouchData(enabled: false),
                  sections: [
                    PieChartSectionData(
                      value: percentage * 100,
                      color: getColorByStatus(),
                      radius: chartSize * 0.11,
                      showTitle: false,
                    ),
                    PieChartSectionData(
                      value: (1 - percentage) * 100,
                      color: getColorByStatus().withValues(alpha: 0.2),
                      radius: chartSize * 0.11,
                      showTitle: false,
                    ),
                  ],
                ),
              ),
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      score.toInt().toString(),
                      style: TextStyle(
                        fontSize: chartSize * 0.10,
                        fontWeight: FontWeight.bold,
                        color: getColorByStatus(),
                      ),
                    ),
                    Text(
                      status ?? "No Status",
                      style: TextStyle(
                        fontSize: chartSize * 0.10,
                        fontWeight: FontWeight.bold,
                        color: getColorByStatus(),
                      ),
                    ),
                    
                  ],
                ),
              )
            ],
          ),
        );
      },
    );
  }
}