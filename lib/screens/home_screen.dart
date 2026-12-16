import 'package:material_ui/material_ui.dart';

import '../app.dart';
import '../models/task.dart';
import '../widgets/patterned_background.dart';
import 'new_task_screen.dart';
import '../widgets/task_tile.dart';

/// Home screen: lists the tasks added since the app was opened.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  /// The tasks live only in this state, so they are cleared when the app
  /// is closed.
  final List<Task> _tasks = [];

  /// Opens the New Task screen and waits for it to close. If it returns a
  /// task (Done was tapped with a title), the task is added to the list.
  /// The back arrow returns null, so nothing is added.
  Future<void> _openNewTask() async {
    final task = await Navigator.push<Task>(
      context,
      MaterialPageRoute(builder: (context) => const NewTaskScreen()),
    );
    if (task != null) {
      setState(() => _tasks.add(task));
    }
  }

  /// Asks the user to confirm with an AlertDialog, then removes the task.
  /// Cancel (or tapping outside the dialog) keeps it.
  Future<void> _confirmDelete(Task task) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        icon: const Icon(Icons.delete_outline),
        title: const Text('Delete task?'),
        content: Text('"${task.title}" will be removed from your list.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    setState(() => _tasks.remove(task));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('Deleted "${task.title}".')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(SimpleTaskApp.appName)),
      body: PatternedBackground(
        child: _tasks.isEmpty ? const _EmptyState() : _buildTaskList(),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openNewTask,
        icon: const Icon(Icons.add),
        label: const Text('New Task'),
      ),
    );
  }

  Widget _buildTaskList() {
    return ListView.builder(
      padding: const EdgeInsets.only(top: 12, bottom: 96),
      itemCount: _tasks.length,
      itemBuilder: (context, index) {
        final task = _tasks[index];
        return TaskTile(task: task, onLongPress: () => _confirmDelete(task));
      },
    );
  }
}

/// Shown when there are no tasks: an image from the assets and a message.
class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('assets/images/no_tasks.png', width: 200),
            const SizedBox(height: 16),
            Text(
              'No tasks here.',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
