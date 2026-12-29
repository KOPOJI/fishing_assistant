import 'package:fishing_assistant/core/di/injection.dart';
import 'package:material_ui/material_ui.dart';

import 'fishing_assistant_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await setupDependencies();

  runApp(const FishAssistantApp());
}
