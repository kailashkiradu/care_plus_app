import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class BookingScreen extends StatefulWidget {
  @override
  _BookingScreenState createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  DateTime selectedDay = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Book Appointment')),
      body: Column(
        children: [
          TableCalendar(
            focusedDay: DateTime.now(),
            firstDay: DateTime(2023),
            lastDay: DateTime(2030),
            selectedDayPredicate: (day) => isSameDay(selectedDay, day),
            onDaySelected: (selected, focused) {
              setState(() {
                selectedDay = selected;
              });
            },
          ),
          SizedBox(height: 20),
          Text(
            'Available Slots',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          Wrap(
            spacing: 10,
            children: [
              ChoiceChip(label: Text('10:00 AM'), selected: false),
              ChoiceChip(label: Text('12:00 PM'), selected: false),
              ChoiceChip(label: Text('4:00 PM'), selected: false),
            ],
          ),
          SizedBox(height: 20),
          ElevatedButton(onPressed: () {}, child: Text('Confirm Booking')),
        ],
      ),
    );
  }
}
