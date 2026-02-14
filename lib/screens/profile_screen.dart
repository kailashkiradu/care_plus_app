import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        CircleAvatar(
          radius: 50,
          backgroundColor: Colors.blue,
          child: Icon(Icons.person, size: 50, color: Colors.white),
        ),
        SizedBox(height: 20),
        ListTile(title: Text('Name'), subtitle: Text('Kailash')),
        ListTile(title: Text('Age'), subtitle: Text('24')),
        ListTile(title: Text('Blood Group'), subtitle: Text('O+')),
        ListTile(
          title: Text('Emergency Contact'),
          subtitle: Text('+91 XXXXXXX'),
        ),
        Divider(),
        ListTile(
          leading: Icon(Icons.security),
          title: Text('Privacy & Consent'),
        ),
        ListTile(
          leading: Icon(Icons.notifications),
          title: Text('Notification Settings'),
        ),
      ],
    );
  }
}
