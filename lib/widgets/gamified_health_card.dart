import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';

class GamifiedHealthCard extends StatelessWidget {
  final double progress;

  GamifiedHealthCard({required this.progress});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              'Weekly Health Score',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            CircularPercentIndicator(
              radius: 80,
              lineWidth: 12,
              percent: progress,
              center: Text(
                '${(progress * 100).toInt()}%',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              progressColor: Colors.blue,
              animation: true,
              animationDuration: 800,
            ),
            SizedBox(height: 10),
            Text('🔥 5 Day Streak'),
          ],
        ),
      ),
    );
  }
}
