import 'package:flutter/material.dart';
import '../main.dart';

class TimelineScreen extends StatelessWidget {
  const TimelineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lead Timeline'),

        actions: [
          IconButton(
            icon: Icon(
              Theme.of(context).brightness ==
                      Brightness.dark
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
            onPressed: () {
              MyApp.of(context)
                  ?.toggleTheme();
            },
          ),
        ],
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),

        children: const [

          ListTile(
            leading: CircleAvatar(
              child: Icon(Icons.person_add),
            ),
            title: Text('Lead Created'),
            subtitle: Text(
              '09:00 AM - Harish added as lead',
            ),
          ),

          Divider(),

          ListTile(
            leading: CircleAvatar(
              child: Icon(Icons.call),
            ),
            title: Text('Call Completed'),
            subtitle: Text(
              '10:30 AM - Discussed property requirements',
            ),
          ),

          Divider(),

          ListTile(
            leading: CircleAvatar(
              child: Icon(Icons.home),
            ),
            title: Text('Site Visit Scheduled'),
            subtitle: Text(
              '02:00 PM - Visit fixed for tomorrow',
            ),
          ),

          Divider(),

          ListTile(
            leading: CircleAvatar(
              child: Icon(Icons.description),
            ),
            title: Text('Proposal Sent'),
            subtitle: Text(
              '04:30 PM - Brochure emailed',
            ),
          ),
        ],
      ),
    );
  }
}