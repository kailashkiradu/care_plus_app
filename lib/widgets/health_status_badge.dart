import 'package:flutter/material.dart';

class HealthStatusBadge extends StatelessWidget {
  final String status;

  HealthStatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    Color color = Colors.green;

    if (status == 'Needs Monitoring') color = Colors.orange;
    if (status == 'Urgent') color = Colors.red;

    return Container(
      padding: EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Center(
        child: Text(
          status,
          style: TextStyle(color: color, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
