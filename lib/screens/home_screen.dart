import 'package:material_ui/material_ui.dart';

import '../app.dart';
import '../data/task_store.dart';
import '../models/task.dart';
import '../widgets/patterned_background.dart';
import '../widgets/task_tile.dart';
import 'new_task_screen.dart';

/// Home screen: lists the tasks saved in the database.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.store});

  final TaskStore store;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Task> _tasks = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  /// Reads all tasks from the database and shows them.
  Future<void> _loadTasks() async {
    final tasks = await widget.store.getTasks();
    if (!mounted) return;
    setState(() {
      _tasks = tasks;
      _loading = false;
    });
  }

  /// Opens the New Task screen. If it returns a task (Done was tapped with
  /// a title), the task is saved in the database and the list is reloaded.
  Future<void> _openNewTask() async {
    final task = await Navigator.push<Task>(
      context,
      MaterialPageRoute(builder: (context) => const NewTaskScreen()),
    );
    if (task == null) return;
    await widget.store.insert(task);
    await _loadTasks();
  }

  /// Asks the user to confirm with an AlertDialog, then deletes the task
  /// from the database. Cancel (or tapping outside the dialog) keeps it.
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
    if (confirmed != true) return;

    await widget.store.delete(task.id!);
    await _loadTasks();
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('Deleted "${task.title}".')));
  }

  @override
  Widget build(BuildContext context) {
    final Widget body;
    if (_loading) {
      body = const Center(child: CircularProgressIndicator());
    } else if (_tasks.isEmpty) {
      body = const _EmptyState();
    } else {
      body = _buildTaskList();
    }

    return Scaffold(
      appBar: AppBar(title: const Text(SimpleTaskApp.appName)),
      body: PatternedBackground(child: body),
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
        return TaskTile(
          key: ValueKey(task.id),
          task: task,
          onLongPress: () => _confirmDelete(task),
        );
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
