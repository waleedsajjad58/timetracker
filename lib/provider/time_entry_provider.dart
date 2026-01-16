import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/project.dart';
import '../models/task.dart';
import '../models/time_entry.dart';

class TimeEntryProvider with ChangeNotifier {
  List<Project> _projects = [];
  List<Task> _tasks = [];
  List<TimeEntry> _entries = [];

  List<Project> get projects => _projects;
  List<Task> get tasks => _tasks;
  List<TimeEntry> get entries => _entries;

  Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();
    _projects = (jsonDecode(prefs.getString('projects') ?? '[]') as List)
        .map((p) => Project(id: p['id'], name: p['name']))
        .toList();
    _tasks = (jsonDecode(prefs.getString('tasks') ?? '[]') as List)
        .map((t) =>
            Task(id: t['id'], projectId: t['projectId'], name: t['name']))
        .toList();
    _entries = (jsonDecode(prefs.getString('entries') ?? '[]') as List)
        .map((e) => TimeEntry(
              id: e['id'],
              projectId: e['projectId'],
              taskId: e['taskId'],
              projectName: e['projectName'],
              taskName: e['taskName'],
              description: e['description'],
              duration: Duration(minutes: e['duration']),
            ))
        .toList();
    notifyListeners();
  }

  Future<void> saveData() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(
        'projects',
        jsonEncode(
            _projects.map((p) => {'id': p.id, 'name': p.name}).toList()));
    prefs.setString(
        'tasks',
        jsonEncode(_tasks
            .map((t) => {'id': t.id, 'projectId': t.projectId, 'name': t.name})
            .toList()));
    prefs.setString(
        'entries',
        jsonEncode(_entries
            .map((e) => {
                  'id': e.id,
                  'projectId': e.projectId,
                  'taskId': e.taskId,
                  'projectName': e.projectName,
                  'taskName': e.taskName,
                  'description': e.description,
                  'duration': e.duration.inMinutes
                })
            .toList()));
  }

  void addProject(Project project) {
    _projects.add(project);
    saveData();
    notifyListeners();
  }

  void addTask(Task task) {
    _tasks.add(task);
    saveData();
    notifyListeners();
  }

  void addEntry(TimeEntry entry) {
    _entries.add(entry);
    saveData();
    notifyListeners();
  }

  void deleteEntry(String id) {
    _entries.removeWhere((e) => e.id == id);
    saveData();
    notifyListeners();
  }
}
