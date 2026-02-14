import 'package:flutter/material.dart';

class ReportsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        Text(
          'Medical Reports',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        Card(
          child: ExpansionTile(
            title: Text('Blood Test - Jan 14'),
            children: [
              ListTile(title: Text('Hemoglobin: Normal')),
              ListTile(title: Text('Cholesterol: High')),
              ListTile(title: Text('Doctor: Improve diet')),
            ],
          ),
        ),
        Card(
          child: ExpansionTile(
            title: Text('Chest X-Ray - Jan 10'),
            children: [
              ListTile(title: Text('Result: Clear')),
              ListTile(title: Text('Doctor: No issues')),
            ],
          ),
        ),
      ],
    );
  }
}
