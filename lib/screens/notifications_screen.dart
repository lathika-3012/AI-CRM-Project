import 'package:flutter/material.dart';
import '../main.dart';

class NotificationsScreen
    extends StatelessWidget {

  const NotificationsScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
  title: const Text('Notifications'),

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
        children: const [

          ListTile(
            leading:
                Icon(Icons.notifications),
            title: Text(
              'New Lead Assigned',
            ),
          ),

          ListTile(
            leading:
                Icon(Icons.notifications),
            title: Text(
              'Task Due Tomorrow',
            ),
          ),

          ListTile(
            leading:
                Icon(Icons.notifications),
            title: Text(
              'Customer Follow-up Pending',
            ),
          ),
        ],
      ),
    );
  }
}