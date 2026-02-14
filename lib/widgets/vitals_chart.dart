import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class VitalsChart extends StatelessWidget {
  final String title;

  VitalsChart({required this.title});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(
          title,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        subtitle: Padding(
          padding: EdgeInsets.only(top: 12),
          child: SizedBox(
            height: 200,
            child: LineChart(
              LineChartData(
                borderData: FlBorderData(show: false),
                titlesData: FlTitlesData(show: false),
                gridData: FlGridData(show: true),
                lineBarsData: [
                  LineChartBarData(
                    isCurved: true,
                    gradient: LinearGradient(
                      colors: [Colors.blue, Colors.teal],
                    ),
                    barWidth: 4,
                    belowBarData: BarAreaData(
                      show: true,
                      gradient: LinearGradient(
                        colors: [
                          Colors.blue.withOpacity(0.3),
                          Colors.transparent,
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                    spots: [
                      FlSpot(0, 120),
                      FlSpot(1, 125),
                      FlSpot(2, 118),
                      FlSpot(3, 130),
                      FlSpot(4, 122),
                    ],
                  ),
                ],
              ),
              duration: Duration(milliseconds: 800),
              curve: Curves.easeInOut,
            ),
          ),
        ),
      ),
    );
  }
}
