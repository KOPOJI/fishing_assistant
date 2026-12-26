import 'package:fishing_assistant/core/theme/app_colors.dart';
import 'package:fishing_assistant/core/widgets/decorated_container.dart';
import 'package:fishing_assistant/core/widgets/icons/book_icon_blue.dart';
import 'package:fishing_assistant/l10n/l10n_extension.dart';
import 'package:material_ui/material_ui.dart';

class ProTipsCard extends StatefulWidget {
  final List<String> tips;

  const ProTipsCard({super.key, required this.tips});

  @override
  State<ProTipsCard> createState() => _ProTipsCardState();
}

class _ProTipsCardState extends State<ProTipsCard> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    if (widget.tips.isEmpty) return const SizedBox.shrink();

    final hasMoreTips = widget.tips.length > 1;
    final extraCount = widget.tips.length - 1;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: hasMoreTips
          ? () => setState(() => _isExpanded = !_isExpanded)
          : null,
      child: DecoratedContainer(
        child: Column(
          spacing: 3,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const BookIconBlue(),
                const SizedBox(width: 10),
                Flexible(
                  child: Text(
                    context.translations.proTipsLabel,
                    style: TextStyle(
                      color: context.colors.textPrimary,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 7),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _TipItem(text: widget.tips.first, showBullet: hasMoreTips),
                if (hasMoreTips) ...[
                  AnimatedSize(
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeInOut,
                    alignment: Alignment.topCenter,
                    child: _isExpanded
                        ? Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              spacing: 6,
                              children: widget.tips
                                  .skip(1)
                                  .map(
                                    (tip) =>
                                        _TipItem(text: tip, showBullet: true),
                                  )
                                  .toList(),
                            ),
                          )
                        : const SizedBox.shrink(),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _isExpanded
                            ? context.translations.collapse
                            : context.translations.moreTips(extraCount),
                        style: TextStyle(
                          color: context.colors.iconAccent,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 2),
                      AnimatedRotation(
                        turns: _isExpanded ? 0.5 : 0.0,
                        duration: const Duration(milliseconds: 220),
                        child: Icon(
                          Icons.keyboard_arrow_down_rounded,
                          size: 18,
                          color: context.colors.iconAccent,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _TipItem extends StatelessWidget {
  final String text;
  final bool showBullet;

  const _TipItem({required this.text, required this.showBullet});

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      color: context.colors.textSecondary,
      fontSize: 13,
      height: 1.35,
    );

    if (!showBullet) {
      return Text(text, style: style);
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 6, right: 7),
          child: Container(
            width: 4,
            height: 4,
            decoration: BoxDecoration(
              color: context.colors.iconAccent,
              shape: BoxShape.circle,
            ),
          ),
        ),
        Expanded(child: Text(text, style: style)),
      ],
    );
  }
}
