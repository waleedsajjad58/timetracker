class TimeEntry {
  final String id;
  final String projectId;
  final String taskId;
  final String projectName;
  final String taskName;
  final String description;
  final Duration duration;

  TimeEntry({
    required this.id,
    required this.projectId,
    required this.taskId,
    required this.projectName,
    required this.taskName,
    required this.description,
    required this.duration,
  });
}
