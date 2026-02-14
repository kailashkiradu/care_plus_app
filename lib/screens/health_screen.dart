import 'package:flutter/material.dart';
import '../widgets/vitals_chart.dart';

class HealthScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        Text(
          'Conditions',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        Card(
          child: ListTile(
            title: Text('Hypertension'),
            subtitle: Text('Controlled'),
          ),
        ),
        Card(
          child: ListTile(title: Text('Diabetes'), subtitle: Text('Moderate')),
        ),
        SizedBox(height: 20),
        Text(
          'Vitals Trends',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 20),
        VitalsChart(title: 'Blood Pressure'),
        SizedBox(height: 20),
        VitalsChart(title: 'Blood Sugar'),
        SizedBox(height: 20),
        Text(
          'AI Risk Insights',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        Card(
          child: ListTile(
            title: Text('Sugar trend increasing'),
            subtitle: Text('Reduce sugar intake'),
          ),
        ),
      ],
    );
  }
}
