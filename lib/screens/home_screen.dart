import 'package:flutter/material.dart';
import '../services/medicine_service.dart';
import '../widgets/section_title.dart';
import '../widgets/health_status_badge.dart';
import '../widgets/summary_card.dart';
import '../widgets/animated_gradient_background.dart';

class HomeScreen extends StatelessWidget {
  final service = MedicineService();

  @override
  Widget build(BuildContext context) {
    return AnimatedGradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: ListView(
            padding: EdgeInsets.all(16),
            children: [
              Text(
                'Good Evening, Kailash 👋',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 5),
              Text('Health ID: CPX-2026-0047'),
              SizedBox(height: 20),
              HealthStatusBadge(status: 'Stable'),
              SizedBox(height: 20),
              SummaryCard(
                title: 'Medicine Streak',
                value: '${service.getStreak()} Days',
                icon: Icons.local_fire_department,
                color: Colors.orange,
              ),
              SummaryCard(
                title: 'Upcoming Appointment',
                value: 'Tomorrow 4:30 PM',
                icon: Icons.calendar_today,
                color: Colors.blue,
              ),
              SummaryCard(
                title: 'Pending Medicines',
                value: '2 Pending',
                icon: Icons.medication,
                color: Colors.red,
              ),
              SizedBox(height: 20),
              SectionTitle(title: 'AI Health Insights'),
              Card(
                child: ListTile(
                  leading: Icon(Icons.analytics),
                  title: Text('Blood sugar slightly elevated'),
                ),
              ),
              Card(
                child: ListTile(
                  leading: Icon(Icons.favorite),
                  title: Text('BP stable for 2 weeks'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
