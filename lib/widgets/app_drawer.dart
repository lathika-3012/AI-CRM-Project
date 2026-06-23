import 'package:flutter/material.dart';

import '../screens/dashboard_screen.dart';
import '../screens/leads_screen.dart';
import '../screens/properties_screen.dart';
import '../screens/customers_screen.dart';
import '../screens/tasks_screen.dart';
import '../screens/login_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/pipeline_screen.dart';
import '../screens/tickets_screen.dart';
import '../screens/ai_insights_screen.dart';
import '../screens/timeline_screen.dart';
import '../screens/analytics_screen.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [

          const DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.indigo,
            ),
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              mainAxisAlignment:
                  MainAxisAlignment.end,
              children: [

                Icon(
                  Icons.business,
                  color: Colors.white,
                  size: 50,
                ),

                SizedBox(height: 10),

                Text(
                  'ESTATEFLOW CRM',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          // MAIN MODULES

          ListTile(
            leading: const Icon(
              Icons.dashboard,
            ),
            title: const Text(
              'Dashboard',
            ),
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const DashboardScreen(),
                ),
              );
            },
          ),

          ListTile(
            leading: const Icon(
              Icons.people,
            ),
            title: const Text(
              'Leads',
            ),
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const LeadsScreen(),
                ),
              );
            },
          ),

          ListTile(
            leading: const Icon(
              Icons.person,
            ),
            title: const Text(
              'Customers',
            ),
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const CustomersScreen(),
                ),
              );
            },
          ),

          ListTile(
            leading: const Icon(
              Icons.home,
            ),
            title: const Text(
              'Properties',
            ),
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const PropertiesScreen(),
                ),
              );
            },
          ),

          ListTile(
            leading: const Icon(
              Icons.task,
            ),
            title: const Text(
              'Tasks',
            ),
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const TasksScreen(),
                ),
              );
            },
          ),

          const Divider(),

          // ADVANCED FEATURES

          ListTile(
            leading: const Icon(
              Icons.view_kanban,
            ),
            title: const Text(
              'Pipeline',
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const PipelineScreen(),
                ),
              );
            },
          ),

          ListTile(
            leading: const Icon(
              Icons.confirmation_num,
            ),
            title: const Text(
              'Tickets',
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const TicketsScreen(),
                ),
              );
            },
          ),

          ListTile(
            leading: const Icon(
              Icons.psychology,
            ),
            title: const Text(
              'AI Insights',
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const AIInsightsScreen(),
                ),
              );
            },
          ),

          ListTile(
            leading: const Icon(
              Icons.timeline,
            ),
            title: const Text(
              'Timeline',
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const TimelineScreen(),
                ),
              );
            },
          ),

          ListTile(
            leading: const Icon(
              Icons.bar_chart,
            ),
            title: const Text(
              'Analytics',
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const AnalyticsScreen(),
                ),
              );
            },
          ),

          const Divider(),

          // PROFILE

          ListTile(
            leading: const Icon(
              Icons.person,
            ),
            title: const Text(
              'Profile',
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const ProfileScreen(),
                ),
              );
            },
          ),

          const Divider(),

          // LOGOUT

          ListTile(
            leading: const Icon(
              Icons.logout,
            ),
            title: const Text(
              'Logout',
            ),
            onTap: () async {

              final confirm =
                  await showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: const Text(
                      'Logout',
                    ),
                    content: const Text(
                      'Are you sure you want to logout?',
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
                          'Logout',
                        ),
                      ),
                    ],
                  );
                },
              );

              if (confirm == true) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const LoginScreen(),
                  ),
                );
              }
            },
          ),
        ],
      ),
    );
  }
}