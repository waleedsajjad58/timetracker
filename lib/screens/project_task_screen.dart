import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/time_entry_provider.dart';
import '../dialogs/add_project_dialog.dart';
import '../dialogs/add_task_dialog.dart';
import '../models/project.dart';
import '../models/task.dart';

class ProjectTaskScreen extends StatelessWidget {
  const ProjectTaskScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TimeEntryProvider>(context);
    final projects = provider.projects;
    final tasks = provider.tasks;

    return Scaffold(
      appBar: AppBar(title: const Text('Manage Projects & Tasks')),
      body: ListView.builder(
        itemCount: projects.length,
        itemBuilder: (context, index) {
          final project = projects[index];
          final projectTasks =
              tasks.where((t) => t.projectId == project.id).toList();

          return ExpansionTile(
            title: Text(project.name),
            children: [
              ...projectTasks.map((task) => ListTile(
                    title: Text(task.name),
                  )),
              TextButton.icon(
                icon: const Icon(Icons.add),
                label: const Text('Add Task'),
                onPressed: () => showDialog(
                  context: context,
                  builder: (_) => AddTaskDialog(projectId: project.id),
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showDialog(
          context: context,
          builder: (_) => const AddProjectDialog(),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }
}
