import 'package:flutter/material.dart';

class HealthScoreCard extends StatelessWidget {
  final int score;

  HealthScoreCard({required this.score});

  @override
  Widget build(BuildContext context) {
    Color color = score > 70
        ? Colors.green
        : score > 40
        ? Colors.orange
        : Colors.red;

    return Card(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Text('Weekly Health Score'),
            SizedBox(height: 10),
            Text(
              '$score / 100',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
