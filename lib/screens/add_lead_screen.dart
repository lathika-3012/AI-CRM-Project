import 'package:flutter/material.dart';
import '../models/lead.dart';

class AddLeadScreen extends StatefulWidget {
  const AddLeadScreen({super.key});

  @override
  State<AddLeadScreen> createState() => _AddLeadScreenState();
}

class _AddLeadScreenState extends State<AddLeadScreen> {
  final nameController = TextEditingController();

final phoneController = TextEditingController();

final statusController = TextEditingController();
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Lead'),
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
  final newLead = Lead(
    name: nameController.text,
    phone: phoneController.text,
    status: statusController.text,
  );

  Navigator.pop(
    context,
    newLead,
  );
},

              child: const Text('Save Lead'),
            ),

          ],
        ),
      ),
    );
  }
}