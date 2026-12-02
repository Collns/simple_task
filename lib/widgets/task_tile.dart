import 'package:material_ui/material_ui.dart';

import '../models/task.dart';

/// A card for one task on the Home screen, filled with the task's colour
/// and showing its title and deadline.
class TaskTile extends StatelessWidget {
  const TaskTile({super.key, required this.task, this.onLongPress});

  final Task task;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) {
    final deadline = MaterialLocalizations.of(
      context,
    ).formatMediumDate(task.deadline);

    return Card(
      color: task.color,
      elevation: 2,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        title: Text(
          task.title,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 18,
            color: Colors.black87,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Row(
            children: [
              const Icon(Icons.event, size: 16, color: Colors.black54),
              const SizedBox(width: 6),
              Text(
                'Due $deadline',
                style: const TextStyle(color: Colors.black54),
              ),
            ],
          ),
        ),
        onLongPress: onLongPress,
      ),
    );
  }
}
