import 'package:flutter/material.dart';
import '../models/lead.dart';

class EditLeadScreen extends StatelessWidget {
  final Lead lead;

  const EditLeadScreen({
    super.key,
    required this.lead,
  });

 @override
Widget build(BuildContext context) {

  final nameController =
      TextEditingController(text: lead.name);

  final phoneController =
      TextEditingController(text: lead.phone);

  final statusController =
      TextEditingController(text: lead.status);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Lead'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: 'Name',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: phoneController,
              decoration: InputDecoration(
                labelText: 'Phone',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: statusController,
              decoration: InputDecoration(
                labelText: 'Status',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
             onPressed: () {
  print("UPDATE BUTTON CLICKED");

  final updatedLead = Lead(
    name: nameController.text,
    phone: phoneController.text,
    status: statusController.text,
  );

  Navigator.pop(
    context,
    updatedLead,
  );
},

              child: const Text('Update Lead'),
            ),

          ],
        ),
      ),
    );
  }
}