import 'package:flutter/material.dart';
import '../main.dart';

class TicketsScreen extends StatelessWidget {
  const TicketsScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text('Tickets'),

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

        padding: const EdgeInsets.all(12),

        children: [

          buildTicket(
            'Property Visit Delayed',
            'Critical',
            Colors.red,
          ),

          buildTicket(
            'Customer Requested Callback',
            'High',
            Colors.orange,
          ),

          buildTicket(
            'Need Updated Brochure',
            'Medium',
            Colors.blue,
          ),

          buildTicket(
            'Email Follow-up Pending',
            'Low',
            Colors.green,
          ),
        ],
      ),
    );
  }

  Widget buildTicket(
    String title,
    String priority,
    Color color,
  ) {

    return Card(

      margin:
          const EdgeInsets.only(
        bottom: 12,
      ),

      child: ListTile(

        leading: CircleAvatar(
          backgroundColor: color,
          child: const Icon(
            Icons.confirmation_num,
            color: Colors.white,
          ),
        ),

        title: Text(title),

        subtitle: Text(
          'Priority: $priority',
        ),

        trailing: const Icon(
          Icons.arrow_forward_ios,
        ),
      ),
    );
  }
}