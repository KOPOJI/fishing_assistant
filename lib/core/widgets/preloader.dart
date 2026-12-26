import 'package:fishing_assistant/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class Preloader extends StatelessWidget {
  const Preloader({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CircularProgressIndicator(color: context.colors.accentPrimary),
    );
  }
}
