import 'package:flutter/material.dart';
import '../models/medicine_model.dart';

class MedicineDetailCard extends StatelessWidget {
  final Medicine medicine;
  final Function(MedicineStatus) onStatusChange;

  MedicineDetailCard({required this.medicine, required this.onStatusChange});

  Color getStatusColor() {
    switch (medicine.status) {
      case MedicineStatus.taken:
        return Colors.green;
      case MedicineStatus.late:
        return Colors.orange;
      case MedicineStatus.skipped:
        return Colors.red;
      case MedicineStatus.forgot:
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(medicine.id),
      background: _swipeLeftBackground(),
      secondaryBackground: _swipeRightBackground(),
      confirmDismiss: (direction) async {
        if (direction == DismissDirection.startToEnd) {
          onStatusChange(MedicineStatus.taken);
        } else {
          onStatusChange(MedicineStatus.skipped);
        }
        return false;
      },
      child: Card(
        margin: EdgeInsets.only(bottom: 16),
        child: ListTile(
          title: Text(medicine.name),
          subtitle: Text('${medicine.dosage} • ${medicine.time}'),
          trailing: Icon(Icons.swipe),
        ),
      ),
    );
  }

  Widget _swipeLeftBackground() {
    return Container(
      color: Colors.green,
      padding: EdgeInsets.only(left: 20),
      alignment: Alignment.centerLeft,
      child: Icon(Icons.check, color: Colors.white),
    );
  }

  Widget _swipeRightBackground() {
    return Container(
      color: Colors.red,
      padding: EdgeInsets.only(right: 20),
      alignment: Alignment.centerRight,
      child: Icon(Icons.close, color: Colors.white),
    );
  }

  Widget _buildChip(String label, MedicineStatus status) {
    return ChoiceChip(
      label: Text(label),
      selected: medicine.status == status,
      onSelected: (_) => onStatusChange(status),
    );
  }
}
