import 'package:flutter/material.dart';
import '../models/medicine_model.dart';
import '../services/medicine_service.dart';
import '../widgets/medicine_detail_card.dart';
import '../widgets/section_title.dart';

class MedicinesScreen extends StatefulWidget {
  @override
  _MedicinesScreenState createState() => _MedicinesScreenState();
}

class _MedicinesScreenState extends State<MedicinesScreen> {
  final service = MedicineService();

  final List<Medicine> medicines = [
    Medicine(
      id: 'bp1',
      name: 'Amlodipine',
      dosage: '5mg',
      time: '8:00 AM',
      reason: 'Controls blood pressure',
    ),
    Medicine(
      id: 'sugar1',
      name: 'Metformin',
      dosage: '500mg',
      time: '2:00 PM',
      reason: 'Controls blood sugar',
    ),
  ];

  @override
  void initState() {
    super.initState();
    for (var med in medicines) {
      med.status = service.getStatus(med.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        SectionTitle(title: "Today's Schedule"),
        ...medicines.map((med) {
          return MedicineDetailCard(
            medicine: med,
            onStatusChange: (status) {
              setState(() {
                med.status = status;
                service.saveStatus(med.id, status);
              });
            },
          );
        }),
        SizedBox(height: 20),
        SectionTitle(title: 'Adherence Statistics'),
        Card(
          child: ListTile(
            title: Text('Weekly Adherence'),
            subtitle: Text('85%'),
            trailing: Icon(Icons.trending_up, color: Colors.green),
          ),
        ),
      ],
    );
  }
}
