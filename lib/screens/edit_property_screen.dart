import 'package:flutter/material.dart';
import '../models/property.dart';

class EditPropertyScreen extends StatelessWidget {
  final Property property;

  const EditPropertyScreen({
    super.key,
    required this.property,
  });

  @override
  Widget build(BuildContext context) {

    final nameController =
        TextEditingController(text: property.name);

    final priceController =
        TextEditingController(text: property.price);

    final locationController =
        TextEditingController(text: property.location);

    final typeController =
        TextEditingController(text: property.type);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Property'),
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

                final updatedProperty =
                    Property(
                  name: nameController.text,
                  price: priceController.text,
                  location: locationController.text,
                  type: typeController.text,
                );

                Navigator.pop(
                  context,
                  updatedProperty,
                );
              },

              child: const Text(
                'Update Property',
              ),
            ),
          ],
        ),
      ),
    );
  }
}