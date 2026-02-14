import 'package:flutter/material.dart';

class MedicationHistoryScreen extends StatelessWidget {
  Widget timelineItem(String date, String medicine, String status) {
    Color color = status == 'Taken'
        ? Colors.green
        : status == 'Late'
        ? Colors.orange
        : Colors.red;

    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color,
          child: Icon(Icons.medication, color: Colors.white),
        ),
        title: Text(medicine),
        subtitle: Text(date),
        trailing: Text(status, style: TextStyle(color: color)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        Text(
          'Medication History',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 20),
        timelineItem('Feb 14 - 8:00 AM', 'Amlodipine', 'Taken'),
        timelineItem('Feb 14 - 2:00 PM', 'Metformin', 'Late'),
        timelineItem('Feb 13 - 8:00 AM', 'Amlodipine', 'Skipped'),
        timelineItem('Feb 12 - 2:00 PM', 'Metformin', 'Taken'),
      ],
    );
  }
}
