import 'package:flutter/material.dart';
import '../models/property.dart';
import 'edit_property_screen.dart';

class PropertyDetailsScreen extends StatefulWidget {
  final Property property;

  const PropertyDetailsScreen({
    super.key,
    required this.property,
  });

  @override
  State<PropertyDetailsScreen> createState() =>
      _PropertyDetailsScreenState();
}

class _PropertyDetailsScreenState
    extends State<PropertyDetailsScreen> {

  late Property currentProperty;

  @override
  void initState() {
    super.initState();
    currentProperty = widget.property;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Property Details'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [

            Text(
              currentProperty.name,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              'Price: ${currentProperty.price}',
              style: const TextStyle(
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              'Location: ${currentProperty.location}',
              style: const TextStyle(
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              'Type: ${currentProperty.type}',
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
            heroTag: 'editProperty',

            onPressed: () async {

              final updatedProperty =
                  await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      EditPropertyScreen(
                    property:
                        currentProperty,
                  ),
                ),
              );

              if (updatedProperty != null) {
                setState(() {
                  currentProperty =
                      updatedProperty;
                });

                Navigator.pop(
                  context,
                  updatedProperty,
                );
              }
            },

            child: const Icon(
              Icons.edit,
            ),
          ),

          const SizedBox(height: 10),

          FloatingActionButton(
            heroTag: 'deleteProperty',

            onPressed: () async {

  final confirm =
      await showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text(
          'Delete Property',
        ),

        content: const Text(
          'Are you sure you want to delete this Property?',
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

            child: const Icon(
              Icons.delete,
            ),
          ),
        ],
      ),
    );
  }
}