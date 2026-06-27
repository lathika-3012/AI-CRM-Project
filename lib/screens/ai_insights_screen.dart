import 'package:flutter/material.dart';
import '../main.dart';

class AIInsightsScreen extends StatelessWidget {
  const AIInsightsScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text('AI Insights'),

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

        children: [

          Card(
            child: ListTile(
              leading: const Icon(
                Icons.psychology,
                color: Colors.blue,
              ),
              title: const Text(
                'Lead Recommendation',
              ),
              subtitle: const Text(
                'Follow up with Rahul today. Conversion probability is high.',
              ),
            ),
          ),

          const SizedBox(height: 10),

          Card(
            child: ListTile(
              leading: const Icon(
                Icons.trending_up,
                color: Colors.green,
              ),
              title: const Text(
                'Lead Score',
              ),
              subtitle: const Text(
                'Harish - 92/100',
              ),
            ),
          ),

          const SizedBox(height: 10),

          Card(
            child: ListTile(
              leading: const Icon(
                Icons.sentiment_satisfied,
                color: Colors.orange,
              ),
              title: const Text(
                'Sentiment Analysis',
              ),
              subtitle: const Text(
                'Customer sentiment is positive.',
              ),
            ),
          ),

          const SizedBox(height: 10),

          Card(
            child: ListTile(
              leading: const Icon(
                Icons.task_alt,
                color: Colors.purple,
              ),
              title: const Text(
                'Suggested Action',
              ),
              subtitle: const Text(
                'Schedule a property visit within 48 hours.',
              ),
            ),
          ),
        ],
      ),
    );
  }
}