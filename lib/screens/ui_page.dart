import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_management_provider.dart';
import '../widgets/task_card_widget.dart';

class UiPage extends StatelessWidget {
  const UiPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TaskManagementProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("TASK UI PAGE"),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),

      body: RefreshIndicator(
        onRefresh: () async {
          provider.addTaskAuto();
        },
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: provider.tasks.length,
          itemBuilder: (context, index) {
            final task = provider.tasks[index];

            return TaskCardWidget(
              title: task.title,
              subtitle: task.subtitle,
              icon: task.icon,
            );
          },
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.teal,
        onPressed: () {
          provider.addTaskAuto();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}