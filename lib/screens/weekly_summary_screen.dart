import 'package:flutter/material.dart';

class WeeklySummaryScreen extends StatelessWidget {
  Widget summaryItem(String label, String value, Color color) {
    return Card(
      child: ListTile(
        title: Text(label),
        trailing: Text(
          value,
          style: TextStyle(color: color, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        Text(
          'Weekly Health Summary',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 20),
        summaryItem('Medicine Adherence', '85%', Colors.green),
        summaryItem('Appointments Attended', '1 / 1', Colors.blue),
        summaryItem('Avg BP', '122/80', Colors.green),
        summaryItem('Avg Sugar', '145 mg/dL', Colors.orange),
        summaryItem('Health Score', '78 / 100', Colors.blue),
        SizedBox(height: 20),
        Card(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'AI Summary:\n\n'
              'You maintained good blood pressure control this week.\n'
              'Your sugar levels slightly increased.\n'
              'Continue medication regularly.',
            ),
          ),
        ),
      ],
    );
  }
}
