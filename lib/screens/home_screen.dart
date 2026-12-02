import 'package:material_ui/material_ui.dart';

import '../app.dart';
import '../models/task.dart';
import '../widgets/patterned_background.dart';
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(SimpleTaskApp.appName)),
      body: PatternedBackground(
        child: _tasks.isEmpty ? const _EmptyState() : _buildTaskList(),
      ),
    );
  }

  Widget _buildTaskList() {
    return ListView.builder(
      padding: const EdgeInsets.only(top: 12, bottom: 96),
      itemCount: _tasks.length,
      itemBuilder: (context, index) => TaskTile(task: _tasks[index]),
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
