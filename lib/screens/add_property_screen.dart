import 'package:flutter/material.dart';
import '../models/property.dart';

class AddPropertyScreen extends StatefulWidget {
  const AddPropertyScreen({super.key});

  @override
  State<AddPropertyScreen> createState() =>
      _AddPropertyScreenState();
}

class _AddPropertyScreenState
    extends State<AddPropertyScreen> {

  final nameController =
      TextEditingController();

  final priceController =
      TextEditingController();

  final locationController =
      TextEditingController();

  final typeController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Property'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Property Name',
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: priceController,
              decoration: const InputDecoration(
                labelText: 'Price',
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: locationController,
              decoration: const InputDecoration(
                labelText: 'Location',
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: typeController,
              decoration: const InputDecoration(
                labelText: 'Type',
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {

  final newProperty = Property(
    name: nameController.text,
    price: priceController.text,
    location: locationController.text,
    type: typeController.text,
  );

  Navigator.pop(
    context,
    newProperty,
  );
},

              child: const Text(
                'Save Property',
              ),
            ),
          ],
        ),
      ),
    );
  }
}