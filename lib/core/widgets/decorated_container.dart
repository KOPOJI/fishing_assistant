import 'package:fishing_assistant/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class DecoratedContainer extends StatelessWidget {
  final Widget child;
  const DecoratedContainer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: context.colors.bgCard,
        borderRadius: BorderRadius.circular(24),
        border: BoxBorder.all(color: context.colors.borderIconTile),
      ),
      child: child,
    );
  }
}
