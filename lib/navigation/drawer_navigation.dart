import 'package:flutter/material.dart';
import '../screens/home_screen.dart';
import '../screens/appointments_screen.dart';
import '../screens/health_screen.dart';
import '../screens/reports_screen.dart';
import '../screens/profile_screen.dart';

class DrawerNavigation extends StatefulWidget {
  @override
  _DrawerNavigationState createState() => _DrawerNavigationState();
}

class _DrawerNavigationState extends State<DrawerNavigation> {
  int selectedIndex = 0;

  final List<Widget> pages = [
    HomeScreen(),
    AppointmentsScreen(),
    HealthScreen(),
    ReportsScreen(),
    ProfileScreen(),
  ];

  void selectPage(int index) {
    setState(() {
      selectedIndex = index;
    });
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Care++')),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Theme.of(context).primaryColor),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Care++',
                    style: TextStyle(color: Colors.white, fontSize: 22),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Health ID: CPX-2026-0047',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: Icon(Icons.home),
              title: Text('Home'),
              onTap: () => selectPage(0),
            ),
            ListTile(
              leading: Icon(Icons.calendar_today),
              title: Text('Appointments'),
              onTap: () => selectPage(1),
            ),
            ListTile(
              leading: Icon(Icons.favorite),
              title: Text('My Health'),
              onTap: () => selectPage(2),
            ),
            ListTile(
              leading: Icon(Icons.folder),
              title: Text('Reports'),
              onTap: () => selectPage(3),
            ),
            ListTile(
              leading: Icon(Icons.person),
              title: Text('Profile'),
              onTap: () => selectPage(4),
            ),
          ],
        ),
      ),
      body: pages[selectedIndex],
    );
  }
}
