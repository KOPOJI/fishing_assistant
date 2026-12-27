import 'package:material_ui/material_ui.dart';
import 'package:fishing_assistant/core/theme/app_theme.dart';

class SectionTitle extends StatelessWidget {
  final String title;
  const SectionTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: context.typo.cardTitle.copyWith(
        fontWeight: FontWeight.w900,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}
