import 'package:flutter/material.dart';
import 'property_details_screen.dart';
import 'add_property_screen.dart';
import '../widgets/app_drawer.dart';
import '../data/app_data.dart';
import '../main.dart';

class PropertiesScreen extends StatefulWidget {
  const PropertiesScreen({super.key});

  @override
  State<PropertiesScreen> createState() =>
      _PropertiesScreenState();
}

class _PropertiesScreenState
    extends State<PropertiesScreen> {

  final properties = AppData.properties;

  final TextEditingController searchController =
      TextEditingController();

  String searchText = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(),

      appBar: AppBar(
  title: const Text('Properties'),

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
                hintText: 'Search Properties...',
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
              itemCount: properties.length,

              itemBuilder: (context, index) {

                final property = properties[index];

                if (searchText.isNotEmpty &&
                    !property.name
                        .toLowerCase()
                        .contains(
                          searchText.toLowerCase(),
                        )) {
                  return const SizedBox();
                }

                return ListTile(
                  leading: const CircleAvatar(
                    child: Icon(Icons.home),
                  ),

                  title: Text(
                    property.name,
                  ),

                  subtitle: Text(
                    property.price,
                  ),

                  onTap: () async {

                    final result =
                        await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            PropertyDetailsScreen(
                          property: property,
                        ),
                      ),
                    );

                    if (result == 'DELETE') {

                      setState(() {
                        properties.removeAt(index);
                      });

                    } else if (result != null) {

                      setState(() {
                        properties[index] = result;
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
                  const AddPropertyScreen(),
            ),
          );

          if (result != null) {

            setState(() {
              properties.add(result);
            });

          }
        },

        child: const Icon(Icons.add),
      ),
    );
  }
}