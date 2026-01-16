import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/time_entry_provider.dart';
import '../widgets/empty_state_widget.dart';
import '../models/time_entry.dart';
import '../models/project.dart';
import '../models/task.dart';
import 'add_time_entry_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const DefaultTabController(
      length: 2,
      child: HomeScaffold(),
    );
  }
}

class HomeScaffold extends StatelessWidget {
  const HomeScaffold({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(),
      appBar: AppBar(
        title: const Text('Time Tracker'),
        bottom: const TabBar(
          tabs: [
            Tab(text: 'All Entries'),
            Tab(text: 'Grouped by Project'),
          ],
        ),
      ),
      body: const HomeScreenBody(),
      floatingActionButton: const AddEntryFAB(),
    );
  }
}

class HomeScreenBody extends StatelessWidget {
  const HomeScreenBody({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TimeEntryProvider>(context);
    final entries = provider.entries;
    final projects = provider.projects;
    final tasks = provider.tasks;

    return TabBarView(
      children: [
        // === Tab 1: All Entries ===
        entries.isEmpty
            ? const EmptyStateWidget()
            : ListView.builder(
                itemCount: entries.length,
                itemBuilder: (context, index) {
                  final entry = entries[index];
                  return ListTile(
                    title: Text('${entry.projectName} - ${entry.taskName}'),
                    subtitle: Text(entry.description),
                    trailing: Text('${entry.duration.inMinutes} min'),
                    onLongPress: () => provider.deleteEntry(entry.id),
                  );
                },
              ),

        // === Tab 2: Grouped by Project ===
        projects.isEmpty
            ? const Center(child: Text('No Projects Found'))
            : ListView(
                children: projects.map((project) {
                  final projectEntries =
                      entries.where((e) => e.projectId == project.id).toList();

                  return ExpansionTile(
                    title: Text(project.name),
                    children: projectEntries.isEmpty
                        ? [
                            const ListTile(
                                title: Text('No entries for this project')),
                          ]
                        : projectEntries.map((entry) {
                            return ListTile(
                              title: Text(entry.taskName),
                              subtitle: Text(entry.description),
                              trailing: Text('${entry.duration.inMinutes} min'),
                              onLongPress: () => provider.deleteEntry(entry.id),
                            );
                          }).toList(),
                  );
                }).toList(),
              ),
      ],
    );
  }
}

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),
            child: Text('Time Tracker Menu',
                style: TextStyle(color: Colors.white, fontSize: 20)),
          ),
          ListTile(
            leading: const Icon(Icons.timer),
            title: const Text('Time Entries'),
            onTap: () {
              Navigator.pop(context); // just close drawer
            },
          ),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Manage Projects/Tasks'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/project-task');
            },
          ),
        ],
      ),
    );
  }
}

class AddEntryFAB extends StatelessWidget {
  const AddEntryFAB({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const AddTimeEntryScreen(),
          ),
        );
      },
      child: const Icon(Icons.add),
    );
  }
}
