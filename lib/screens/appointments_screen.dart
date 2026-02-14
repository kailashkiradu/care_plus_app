import 'package:flutter/material.dart';
import 'booking_screen.dart';

class AppointmentsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        Text(
          'Upcoming Appointments',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        Card(
          child: Column(
            children: [
              ListTile(
                title: Text('Dr. Deepa R'),
                subtitle: Text('Feb 20 - 4:30 PM'),
              ),
              ButtonBar(
                children: [
                  TextButton(onPressed: () {}, child: Text('Reschedule')),
                  TextButton(onPressed: () {}, child: Text('Cancel')),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: 20),
        ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => BookingScreen()),
            );
          },
          child: Text('Book New Appointment'),
        ),
      ],
    );
  }
}
