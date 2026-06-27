import 'package:flutter/material.dart';
import '../models/task.dart';

class EditTaskScreen extends StatelessWidget {
  final Task task;

  const EditTaskScreen({
    super.key,
    required this.task,
  });

  @override
  Widget build(BuildContext context) {

    final titleController =
        TextEditingController(text: task.title);

    final descriptionController =
        TextEditingController(text: task.description);

    final statusController =
        TextEditingController(text: task.status);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Task'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: 'Title',
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: descriptionController,
              decoration: const InputDecoration(
                labelText: 'Description',
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: statusController,
              decoration: const InputDecoration(
                labelText: 'Status',
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {

                final updatedTask = Task(
                  title: titleController.text,
                  description: descriptionController.text,
                  status: statusController.text,
                );

                Navigator.pop(
                  context,
                  updatedTask,
                );
              },

              child: const Text(
                'Update Task',
              ),
            ),
          ],
        ),
      ),
    );
  }
}