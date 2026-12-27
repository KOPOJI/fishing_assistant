import 'package:material_ui/material_ui.dart';

class SectionTitle extends StatelessWidget {
  final String title;
  const SectionTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontWeight: FontWeight.w900,
        fontSize: 17,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}
