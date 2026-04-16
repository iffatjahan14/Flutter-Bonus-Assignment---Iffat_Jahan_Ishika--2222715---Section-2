import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/card_data_model.dart';
import '../providers/task_management_provider.dart';

class AddTaskPage extends StatefulWidget {
  const AddTaskPage({super.key});

  @override
  State<AddTaskPage> createState() => _AddTaskPageState();
}

class _AddTaskPageState extends State<AddTaskPage> {
  final titleController = TextEditingController();
  final subtitleController = TextEditingController();

  void saveTask() {
    final title = titleController.text.trim();
    final subtitle = subtitleController.text.trim();

    if (title.isEmpty || subtitle.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields")),
      );
      return;
    }

    final newTask = CardDataModel(
      title: title,
      subtitle: subtitle,
      icon: Icons.check_circle,
    );

    Provider.of<TaskManagementProvider>(context, listen: false)
        .addTaskExternal(newTask);

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Task"),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: "Task Title",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: subtitleController,
              decoration: const InputDecoration(
                labelText: "Task Subtitle",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 25),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: saveTask,
              child: const Text("Save Task"),
            ),
          ],
        ),
      ),
    );
  }
}