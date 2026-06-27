import 'package:flutter/material.dart';
import 'task_details_screen.dart';
import 'add_task_screen.dart';
import '../widgets/app_drawer.dart';
import '../data/app_data.dart';
import '../main.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() =>
      _TasksScreenState();
}

class _TasksScreenState
    extends State<TasksScreen> {

  final tasks = AppData.tasks;
  final TextEditingController searchController =
      TextEditingController();

  String searchText = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(),

      appBar: AppBar(
  title: const Text('Tasks'),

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
                hintText: 'Search Tasks...',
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
              itemCount: tasks.length,

              itemBuilder: (context, index) {

                final task = tasks[index];

                if (searchText.isNotEmpty &&
                    !task.title
                        .toLowerCase()
                        .contains(
                          searchText.toLowerCase(),
                        )) {
                  return const SizedBox();
                }

                return ListTile(
                  leading: const CircleAvatar(
                    child: Icon(Icons.task),
                  ),

                  title: Text(
                    task.title,
                  ),

                  subtitle: Container(
  padding: const EdgeInsets.symmetric(
    horizontal: 10,
    vertical: 4,
  ),

  decoration: BoxDecoration(
    color: task.status == 'Completed'
        ? Colors.green.shade100
        : task.status == 'In Progress'
            ? Colors.blue.shade100
            : Colors.orange.shade100,

    borderRadius: BorderRadius.circular(20),
  ),

  child: Text(
    task.status,

    style: TextStyle(
      color: task.status == 'Completed'
          ? Colors.green
          : task.status == 'In Progress'
              ? Colors.blue
              : Colors.orange,

      fontWeight: FontWeight.bold,
    ),
  ),
),

                  onTap: () async {

                    final result =
                        await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            TaskDetailsScreen(
                          task: task,
                        ),
                      ),
                    );

                    if (result == 'DELETE') {

                      setState(() {
                        tasks.removeAt(index);
                      });

                    } else if (result != null) {

                      setState(() {
                        tasks[index] = result;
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
                  const AddTaskScreen(),
            ),
          );

          if (result != null) {

            setState(() {
              tasks.add(result);
            });

          }
        },

        child: const Icon(Icons.add),
      ),
    );
  }
}