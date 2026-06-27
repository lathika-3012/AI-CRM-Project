import 'package:flutter/material.dart';
import '../main.dart';

class PipelineScreen extends StatelessWidget {
  const PipelineScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
  title: const Text('Sales Pipeline'),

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

      body: SingleChildScrollView(
        scrollDirection: Axis.horizontal,

        child: Row(
          children: [

            buildColumn(
              'New Lead',
              Colors.blue,
              [
                'Harish',
                'Rahul',
              ],
            ),

            buildColumn(
              'Contacted',
              Colors.orange,
              [
                'John Doe',
              ],
            ),

            buildColumn(
              'Proposal Sent',
              Colors.purple,
              [
                'ACME Corp',
              ],
            ),

            buildColumn(
              'Negotiation',
              Colors.teal,
              [
                'Skyline Builders',
              ],
            ),

            buildColumn(
              'Won',
              Colors.green,
              [
                'Luxury Villa Deal',
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget buildColumn(
    String title,
    Color color,
    List<String> leads,
  ) {

    return Container(
      width: 250,
      margin: const EdgeInsets.all(10),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          Container(
            width: double.infinity,
            padding:
                const EdgeInsets.all(12),

            decoration: BoxDecoration(
              color: color,
              borderRadius:
                  BorderRadius.circular(10),
            ),

            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight:
                    FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 10),

          ...leads.map(

            (lead) => Card(
              child: ListTile(
                title: Text(lead),
              ),
            ),

          ),
        ],
      ),
    );
  }
}