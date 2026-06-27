import 'package:flutter/material.dart';
import 'leads_screen.dart';
import 'properties_screen.dart';
import 'customers_screen.dart';
import 'tasks_screen.dart';
import '../widgets/app_drawer.dart';
import '../data/app_data.dart';
import '../main.dart';
import 'notifications_screen.dart';
import 'tickets_screen.dart';
import 'ai_insights_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(),
      
      appBar: AppBar(
  title: const Text('CRM Dashboard'),
  centerTitle: true,

  actions: [

IconButton(
  icon: const Icon(
    Icons.notifications,
  ),

  onPressed: () {

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            const NotificationsScreen(),
      ),
    );

  },
),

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

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              'Welcome Back 👋',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            Row(
              children: [

                Expanded(
  child: InkWell(
    borderRadius:
        BorderRadius.circular(16),

    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) =>
              const LeadsScreen(),
        ),
      );
    },

    child: Container(
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: Colors.blue,
      borderRadius: BorderRadius.circular(16),
    ),

    child:  Column(
      children: [

        const Icon(
          Icons.people,
          size: 40,
          color: Colors.white,
        ),

        const SizedBox(height: 10),

        Text(
  AppData.leads.length.toString(),
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),

        Text(
          'Leads',
          style: TextStyle(
            color: Colors.white,
          ),
        ),
            ],
    ),
  ),
),
),
                const SizedBox(width: 10),

                Expanded(
  child: InkWell(
    borderRadius:
        BorderRadius.circular(16),

    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) =>
              const PropertiesScreen(),
        ),
      );
    },

    child: Container(
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: Colors.green,
      borderRadius: BorderRadius.circular(16),
    ),
    child:  Column(
      children: [
        const Icon(
          Icons.home,
          size: 40,
          color: Colors.white,
        ),
        const SizedBox(height: 10),
        Text(
  AppData.properties.length.toString(),
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        Text(
          'Properties',
          style: TextStyle(
            color: Colors.white,
          ),
        ),
           ],
    ),
  ),
),
),
              ],
            ),

            const SizedBox(height: 10),

            Row(
              children: [

               Expanded(
  child: InkWell(
    borderRadius:
        BorderRadius.circular(16),

    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) =>
              const CustomersScreen(),
        ),
      );
    },

    child: Container(
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: Colors.purple,
      borderRadius: BorderRadius.circular(16),
    ),
    child:  Column(
      children: [
        const Icon(
          Icons.person,
          size: 40,
          color: Colors.white,
        ),
        const SizedBox(height: 10),
        Text(
  AppData.customers.length.toString(),
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        Text(
          'Customers',
          style: TextStyle(
            color: Colors.white,
          ),
        ),
            ],
    ),
  ),
),
),
                const SizedBox(width: 10),

                Expanded(
  child: InkWell(
    borderRadius:
        BorderRadius.circular(16),

    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) =>
              const TasksScreen(),
        ),
      );
    },

    child: Container(
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: Colors.orange,
      borderRadius: BorderRadius.circular(16),
    ),
    child: Column(
      children: [
        const Icon(
          Icons.task,
          size: 40,
          color: Colors.white,
        ),
        const SizedBox(height: 10),
        Text(
  AppData.tasks.length.toString(),
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        Text(
          'Tasks',
          style: TextStyle(
            color: Colors.white,
          ),
        ),
            ],
    ),
  ),
),
),
              ],
            ),

const SizedBox(height: 10),

Row(
  children: [

    Expanded(
      child: InkWell(
        borderRadius:
            BorderRadius.circular(16),

        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  const TicketsScreen(),
            ),
          );
        },

        child: Container(
          padding: const EdgeInsets.all(20),

          decoration: BoxDecoration(
            color: Colors.red,
            borderRadius:
                BorderRadius.circular(16),
          ),

          child: const Column(
            children: [

              Icon(
                Icons.confirmation_num,
                size: 40,
                color: Colors.white,
              ),

              SizedBox(height: 10),

              Text(
                '4',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight:
                      FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              Text(
                'Tickets',
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    ),

    const SizedBox(width: 10),

    Expanded(
      child: InkWell(
        borderRadius:
            BorderRadius.circular(16),

        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  const AIInsightsScreen(),
            ),
          );
        },

        child: Container(
          padding: const EdgeInsets.all(20),

          decoration: BoxDecoration(
            color: Colors.teal,
            borderRadius:
                BorderRadius.circular(16),
          ),

          child: const Column(
            children: [

              Icon(
                Icons.psychology,
                size: 40,
                color: Colors.white,
              ),

              SizedBox(height: 10),

              Text(
                '3',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight:
                      FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              Text(
                'AI Alerts',
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  ],
),

            const SizedBox(height: 30),

            const Text(
              'Quick Actions',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.people),
                label: const Text('Manage Leads'),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const LeadsScreen(),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.home),
                label: const Text('Manage Properties'),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const PropertiesScreen(),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.person),
                label: const Text('Manage Customers'),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const CustomersScreen(),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.task),
                label: const Text('Manage Tasks'),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const TasksScreen(),
                    ),
                  );
                },
              ),
            ),

const SizedBox(height: 30),

const Text(
  'Recent Activities',
  style: TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
  ),
),

const SizedBox(height: 10),

Card(
  child: ListTile(
    leading: Icon(Icons.person_add),
    title: Text('New Lead Added'),
    subtitle: Text(
      'Harish was added as a lead',
    ),
  ),
),

const SizedBox(height: 10),

Card(
  child: ListTile(
    leading: Icon(Icons.task_alt),
    title: Text('Task Completed'),
    subtitle: Text(
      'Site Visit marked complete',
    ),
  ),
),

const SizedBox(height: 10),

Card(
  child: ListTile(
    leading: Icon(Icons.people),
    title: Text('Customer Updated'),
    subtitle: Text(
      'Rahul customer details updated',
    ),
  ),
),

          ],
        ),
      ),
    );
  }
}