import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class ShowLineChart extends StatelessWidget {
  const ShowLineChart({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: LineChart(
        LineChartData(
          lineTouchData: LineTouchData(enabled: false),
          gridData: FlGridData(show: false),
          titlesData: FlTitlesData(
            bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          ),
          borderData: FlBorderData(show: false),
          minX: 0,
          maxX: 12,
          minY: 0,
          maxY: 4,
          lineBarsData: [
            LineChartBarData(
              spots: const [
                FlSpot(1, 1.7),
                FlSpot(3, 2.5),
                FlSpot(6, 2.4),
                FlSpot(8, 2.8),
                FlSpot(10, 2.5),
                FlSpot(11, 2.6),
              ],
              isCurved: true,
              color: Colors.orangeAccent,
              barWidth: 4,
              isStrokeCapRound: true,
              dotData: FlDotData(show: false),
              belowBarData: BarAreaData(
                show: true,
                color: Colors.amber.shade50,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
