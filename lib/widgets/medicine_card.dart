import 'package:flutter/material.dart';
import '../models/medicine_model.dart';

class MedicineCard extends StatelessWidget {
  final Medicine medicine;

  MedicineCard({required this.medicine});

  @override
  Widget build(BuildContext context) {
    Color statusColor = medicine.status == MedicineStatus.taken
        ? Colors.green
        : medicine.status == MedicineStatus.late
        ? Colors.orange
        : medicine.status == MedicineStatus.skipped
        ? Colors.red
        : medicine.status == MedicineStatus.forgot
        ? Colors.purple
        : Colors.grey;

    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              medicine.name,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Text(medicine.time),
            SizedBox(height: 8),
            Text(
              'Status: ${medicine.status.name.toUpperCase()}',
              style: TextStyle(color: statusColor),
            ),
          ],
        ),
      ),
    );
  }
}
