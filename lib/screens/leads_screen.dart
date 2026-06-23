import 'package:flutter/material.dart';
import 'lead_details_screen.dart';
import 'add_lead_screen.dart';
import '../widgets/app_drawer.dart';
import '../data/app_data.dart';
import '../main.dart';

class LeadsScreen extends StatefulWidget {
  const LeadsScreen({super.key});

  @override
  State<LeadsScreen> createState() => _LeadsScreenState();
}

class _LeadsScreenState extends State<LeadsScreen> {

final leads = AppData.leads;

  final TextEditingController searchController =
      TextEditingController();

  String searchText = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(),
      appBar: AppBar(
  title: const Text('Leads'),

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
                hintText: 'Search Leads...',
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
              itemCount: leads.length,

              itemBuilder: (context, index) {

                final lead = leads[index];

                if (searchText.isNotEmpty &&
                    !lead.name
                        .toLowerCase()
                        .contains(
                          searchText.toLowerCase(),
                        )) {
                  return const SizedBox();
                }

                return ListTile(

                  leading: CircleAvatar(
                    child: Text(
                      lead.name.isNotEmpty
                          ? lead.name[0]
                          : '?',
                    ),
                  ),

                  title: Text(
                    lead.name,
                  ),

                  subtitle: Container(
                    padding:
                        const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),

                    decoration: BoxDecoration(
                      color:
                          lead.status == 'Hot Lead'
                              ? Colors.red.shade100
                              : Colors.green.shade100,

                      borderRadius:
                          BorderRadius.circular(20),
                    ),

                    child: Text(
                      lead.status,

                      style: TextStyle(
                        color:
                            lead.status == 'Hot Lead'
                                ? Colors.red
                                : Colors.green,

                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                  ),

                  onTap: () async {

                    final updatedLead =
                        await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            LeadDetailsScreen(
                          lead: lead,
                        ),
                      ),
                    );

                    if (updatedLead == 'DELETE') {

                      setState(() {
                        leads.removeAt(index);
                      });

                    } else if (updatedLead != null) {

                      setState(() {
                        leads[index] = updatedLead;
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
                  const AddLeadScreen(),
            ),
          );

          if (result != null) {

            setState(() {
              leads.add(result);
            });

          }
        },

        child: const Icon(Icons.add),
      ),
    );
  }
}