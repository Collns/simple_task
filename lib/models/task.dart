import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';

/// One task, as stored in the `tasks` table of the SQLite database.
class Task {
  /// Database id. It is null for a task that has not been saved yet.
  final int? id;
  final String title;
  final String description;
  final DateTime deadline;
  final Color color;

  /// The task's photo as JPEG/PNG bytes, saved in the `img` column.
  /// It is optional, so it can be null.
  final Uint8List? image;

  const Task({
    this.id,
    required this.title,
    required this.description,
    required this.deadline,
    required this.color,
    this.image,
  });

  /// Returns a copy with a new id, used after the database creates one.
  Task withId(int newId) => Task(
    id: newId,
    title: title,
    description: description,
    deadline: deadline,
    color: color,
    image: image,
  );

  /// Builds a Task from a database row.
  factory Task.fromMap(Map<String, Object?> map) {
    return Task(
      id: map['id'] as int?,
      title: map['title'] as String,
      description: map['description'] as String,
      deadline: DateTime.fromMillisecondsSinceEpoch(map['deadline'] as int),
      color: Color(map['color'] as int),
      image: map['img'] as Uint8List?,
    );
  }

  /// Converts this task to a database row. The id is left out when it is
  /// null, so SQLite creates one with AUTOINCREMENT.
  Map<String, Object?> toMap() {
    return {
      if (id != null) 'id': id,
      'title': title,
      'description': description,
      'deadline': deadline.millisecondsSinceEpoch,
      'color': color.toARGB32(),
      'img': image,
    };
  }
}

/// A colour the user can pick for a task, with a name for the colour picker.
class TaskColor {
  final String name;
  final Color color;

  const TaskColor(this.name, this.color);
}

/// The colours offered on the task screen. They are light so the
/// dark title text stays readable on every tile.
const List<TaskColor> taskColors = [
  TaskColor('Mint', Color(0xFFC8E6C9)),
  TaskColor('Sky', Color(0xFFBBDEFB)),
  TaskColor('Peach', Color(0xFFFFCCBC)),
  TaskColor('Lemon', Color(0xFFFFF59D)),
  TaskColor('Lilac', Color(0xFFE1BEE7)),
];
