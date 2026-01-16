import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../models/project.dart';
import '../provider/time_entry_provider.dart';

class AddProjectDialog extends StatefulWidget {
  const AddProjectDialog({Key? key}) : super(key: key);

  @override
  State<AddProjectDialog> createState() => _AddProjectDialogState();
}

class _AddProjectDialogState extends State<AddProjectDialog> {
  final _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add Project'),
      content: TextField(
        controller: _controller,
        decoration: const InputDecoration(hintText: 'Enter project name'),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            if (_controller.text.isEmpty) return;
            final project =
                Project(id: const Uuid().v4(), name: _controller.text);
            Provider.of<TimeEntryProvider>(context, listen: false)
                .addProject(project);
            Navigator.pop(context);
          },
          child: const Text('Add'),
        ),
      ],
    );
  }
}
