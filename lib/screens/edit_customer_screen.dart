import 'package:flutter/material.dart';
import '../models/customer.dart';

class EditCustomerScreen extends StatelessWidget {
  final Customer customer;

  const EditCustomerScreen({
    super.key,
    required this.customer,
  });

  @override
  Widget build(BuildContext context) {

    final nameController =
        TextEditingController(text: customer.name);

    final phoneController =
        TextEditingController(text: customer.phone);

    final emailController =
        TextEditingController(text: customer.email);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Customer'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Name',
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: phoneController,
              decoration: const InputDecoration(
                labelText: 'Phone',
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: 'Email',
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {

                final updatedCustomer =
                    Customer(
                  name: nameController.text,
                  phone: phoneController.text,
                  email: emailController.text,
                );

                Navigator.pop(
                  context,
                  updatedCustomer,
                );
              },

              child: const Text(
                'Update Customer',
              ),
            ),
          ],
        ),
      ),
    );
  }
}