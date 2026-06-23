import 'package:flutter/material.dart';
import '../models/customer.dart';
import 'edit_customer_screen.dart';

class CustomerDetailsScreen extends StatefulWidget {
  final Customer customer;

  const CustomerDetailsScreen({
    super.key,
    required this.customer,
  });

  @override
  State<CustomerDetailsScreen> createState() =>
      _CustomerDetailsScreenState();
}

class _CustomerDetailsScreenState
    extends State<CustomerDetailsScreen> {

  late Customer currentCustomer;

  @override
  void initState() {
    super.initState();
    currentCustomer = widget.customer;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Customer Details'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [

            Text(
              currentCustomer.name,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              'Phone: ${currentCustomer.phone}',
              style: const TextStyle(
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              'Email: ${currentCustomer.email}',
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
            heroTag: 'editCustomer',

            onPressed: () async {

              final updatedCustomer =
                  await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      EditCustomerScreen(
                    customer: currentCustomer,
                  ),
                ),
              );

              if (updatedCustomer != null) {
                setState(() {
                  currentCustomer =
                      updatedCustomer;
                });

                Navigator.pop(
                  context,
                  updatedCustomer,
                );
              }
            },

            child: const Icon(
              Icons.edit,
            ),
          ),

          const SizedBox(height: 10),

          FloatingActionButton(
            heroTag: 'deleteCustomer',

            onPressed: () async {

  final confirm =
      await showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text(
          'Delete Customer',
        ),

        content: const Text(
          'Are you sure you want to delete this Customer?',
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