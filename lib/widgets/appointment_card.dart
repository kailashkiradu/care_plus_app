import 'package:flutter/material.dart';

class AppointmentCard extends StatelessWidget {
  final String doctor;
  final String date;
  final String time;
  final String location;
  final String status;

  AppointmentCard({
    required this.doctor,
    required this.date,
    required this.time,
    required this.location,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    Color statusColor = status == 'Confirmed' ? Colors.green : Colors.blue;

    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              doctor,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text('$date – $time'),
            Text(location),
            SizedBox(height: 8),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(status, style: TextStyle(color: statusColor)),
            ),
          ],
        ),
      ),
    );
  }
}
