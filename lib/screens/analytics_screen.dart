import 'package:flutter/material.dart';
import '../main.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Analytics'),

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

          Card(
            child: ListTile(
              leading: Icon(Icons.people),
              title: Text('Total Leads'),
              trailing: Text('25'),
            ),
          ),

          Card(
            child: ListTile(
              leading: Icon(Icons.home),
              title: Text('Properties Sold'),
              trailing: Text('8'),
            ),
          ),

          Card(
            child: ListTile(
              leading: Icon(Icons.trending_up),
              title: Text('Conversion Rate'),
              trailing: Text('68%'),
            ),
          ),

          Card(
            child: ListTile(
              leading: Icon(Icons.attach_money),
              title: Text('Revenue'),
              trailing: Text('₹1.2 Cr'),
            ),
          ),
        ],
      ),
    );
  }
}