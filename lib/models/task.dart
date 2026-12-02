import 'package:material_ui/material_ui.dart';

/// One task. Tasks are only kept in memory, so they are gone when the app
/// is closed (no database in this lab).
class Task {
  final String title;
  final String description;
  final DateTime deadline;
  final Color color;

  const Task({
    required this.title,
    required this.description,
    required this.deadline,
    required this.color,
  });
}

/// A colour the user can pick for a task, with a name for the colour picker.
class TaskColor {
  final String name;
  final Color color;

  const TaskColor(this.name, this.color);
}

/// The colours offered on the New Task screen. They are light so the
/// dark title text stays readable on every tile.
const List<TaskColor> taskColors = [
  TaskColor('Mint', Color(0xFFC8E6C9)),
  TaskColor('Sky', Color(0xFFBBDEFB)),
  TaskColor('Peach', Color(0xFFFFCCBC)),
  TaskColor('Lemon', Color(0xFFFFF59D)),
  TaskColor('Lilac', Color(0xFFE1BEE7)),
];
