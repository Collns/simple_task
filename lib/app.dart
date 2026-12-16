import 'package:material_ui/material_ui.dart';

import 'data/task_database.dart';
import 'data/task_store.dart';
import 'screens/home_screen.dart';
import 'theme/app_theme.dart';

/// Root widget: sets the app name, the custom theme and the Home screen.
class SimpleTaskApp extends StatelessWidget {
  /// [store] is the SQLite database in the app. Tests pass an in-memory
  /// store instead.
  SimpleTaskApp({super.key, TaskStore? store})
    : store = store ?? TaskDatabase.instance;

  final TaskStore store;

  static const String appName = 'SimpleTask';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: HomeScreen(store: store),
    );
  }
}
