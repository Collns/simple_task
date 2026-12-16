import 'package:material_ui/material_ui.dart';

import 'app.dart';

/// Entry point of the SimpleTask app.
void main() {
  // sqflite uses a platform channel, so Flutter must be ready before the
  // database is opened.
  WidgetsFlutterBinding.ensureInitialized();
  runApp(SimpleTaskApp());
}
