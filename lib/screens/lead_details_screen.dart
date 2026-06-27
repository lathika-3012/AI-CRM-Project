import 'package:flutter/material.dart';
import '../models/lead.dart';
import 'edit_lead_screen.dart';

class LeadDetailsScreen extends StatefulWidget {
  final Lead lead;

  const LeadDetailsScreen({
    super.key,
    required this.lead,
  });

  @override
  State<LeadDetailsScreen> createState() =>
      _LeadDetailsScreenState();
}

class _LeadDetailsScreenState
    extends State<LeadDetailsScreen> {

  late Lead currentLead;

  @override
  void initState() {
    super.initState();
    currentLead = widget.lead;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lead Details'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              currentLead.name,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              'Phone: ${currentLead.phone}',
              style: const TextStyle(
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              'Status: ${currentLead.status}',
              style: const TextStyle(
                fontSize: 18,
              ),
            ),
          ],
        ),
      ),

      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [

          FloatingActionButton(
            heroTag: 'edit',

            onPressed: () async {

              final updatedLead =
                  await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      EditLeadScreen(
                    lead: currentLead,
                  ),
                ),
              );

              if (updatedLead != null) {
                setState(() {
                  currentLead = updatedLead;
                });

                Navigator.pop(
                  context,
                  updatedLead,
                );
              }
            },

            child: const Icon(Icons.edit),
          ),

          const SizedBox(height: 10),

          FloatingActionButton(
            heroTag: 'delete',

            onPressed: () async {

  final confirm =
      await showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text(
          'Delete Lead',
        ),

        content: const Text(
          'Are you sure you want to delete this lead?',
        ),

        actions: [

          TextButton(
            onPressed: () {
              Navigator.pop(
                context,
                false,
              );
            },

            child: const Text(
              'Cancel',
            ),
          ),

          TextButton(
            onPressed: () {
              Navigator.pop(
                context,
                true,
              );
            },

            child: const Text(
              'Delete',
            ),
          ),
        ],
      );
    },
  );

  if (confirm == true) {
    Navigator.pop(
      context,
      'DELETE',
    );
  }
},

            child: const Icon(Icons.delete),
          ),

        ],
      ),
    );
  }
}