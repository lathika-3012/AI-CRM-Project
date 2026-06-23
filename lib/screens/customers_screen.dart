import 'package:flutter/material.dart';
import 'customer_details_screen.dart';
import 'add_customer_screen.dart';
import '../widgets/app_drawer.dart';
import '../data/app_data.dart';
import '../main.dart';

class CustomersScreen extends StatefulWidget {
  const CustomersScreen({super.key});

  @override
  State<CustomersScreen> createState() =>
      _CustomersScreenState();
}

class _CustomersScreenState
    extends State<CustomersScreen> {

  final customers = AppData.customers;

  final TextEditingController searchController =
      TextEditingController();

  String searchText = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(),

      appBar: AppBar(
  title: const Text('Customers'),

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

      body: Column(
        children: [

          Padding(
            padding: const EdgeInsets.all(10),

            child: TextField(
              controller: searchController,

              decoration: const InputDecoration(
                hintText: 'Search Customers...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),

              onChanged: (value) {
                setState(() {
                  searchText = value;
                });
              },
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: customers.length,

              itemBuilder: (context, index) {

                final customer = customers[index];

                if (searchText.isNotEmpty &&
                    !customer.name
                        .toLowerCase()
                        .contains(
                          searchText.toLowerCase(),
                        )) {
                  return const SizedBox();
                }

                return ListTile(

                  leading: CircleAvatar(
                    child: Text(
                      customer.name.isNotEmpty
                          ? customer.name[0]
                          : '?',
                    ),
                  ),

                  title: Text(
                    customer.name,
                  ),

                  subtitle: Text(
                    customer.email,
                  ),

                  onTap: () async {

                    final result =
                        await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            CustomerDetailsScreen(
                          customer: customer,
                        ),
                      ),
                    );

                    if (result == 'DELETE') {

                      setState(() {
                        customers.removeAt(index);
                      });

                    } else if (result != null) {

                      setState(() {
                        customers[index] = result;
                      });

                    }
                  },
                );
              },
            ),
          ),
        ],
      ),

      floatingActionButton:
          FloatingActionButton(

        onPressed: () async {

          final result =
              await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  const AddCustomerScreen(),
            ),
          );

          if (result != null) {

            setState(() {
              customers.add(result);
            });

          }
        },

        child: const Icon(Icons.add),
      ),
    );
  }
}