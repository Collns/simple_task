import 'package:material_ui/material_ui.dart';

import 'screens/home_screen.dart';
import 'theme/app_theme.dart';

/// Root widget: sets the app name, the custom theme and the Home screen.
class SimpleTaskApp extends StatelessWidget {
  const SimpleTaskApp({super.key});

  static const String appName = 'SimpleTask';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const HomeScreen(),
    );
  }
}
