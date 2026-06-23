import 'package:flutter/material.dart';
import '../models/task.dart';
import 'edit_task_screen.dart';

class TaskDetailsScreen extends StatefulWidget {
  final Task task;

  const TaskDetailsScreen({
    super.key,
    required this.task,
  });

  @override
  State<TaskDetailsScreen> createState() =>
      _TaskDetailsScreenState();
}

class _TaskDetailsScreenState
    extends State<TaskDetailsScreen> {

  late Task currentTask;

  @override
  void initState() {
    super.initState();
    currentTask = widget.task;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Task Details'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              currentTask.title,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              'Description: ${currentTask.description}',
              style: const TextStyle(
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              'Status: ${currentTask.status}',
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
            heroTag: 'editTask',

            onPressed: () async {

              final updatedTask =
                  await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      EditTaskScreen(
                    task: currentTask,
                  ),
                ),
              );

              if (updatedTask != null) {
                setState(() {
                  currentTask = updatedTask;
                });

                Navigator.pop(
                  context,
                  updatedTask,
                );
              }
            },

            child: const Icon(
              Icons.edit,
            ),
          ),

          const SizedBox(height: 10),

          FloatingActionButton(
            heroTag: 'deleteTask',

           onPressed: () async {

  final confirm =
      await showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text(
          'Delete Task',
        ),

        content: const Text(
          'Are you sure you want to delete this Task?',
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