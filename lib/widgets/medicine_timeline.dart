import 'package:flutter/material.dart';

class MedicineTimeline extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Today's Medicines",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text('8:00 AM – ✅ Taken'),
            Text('2:00 PM – ⏳ Pending'),
            Text('8:00 PM – 🔵 Upcoming'),
          ],
        ),
      ),
    );
  }
}
