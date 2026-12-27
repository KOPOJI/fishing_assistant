import 'package:fishing_assistant/core/theme/app_colors.dart';
import 'package:fishing_assistant/l10n/l10n_extension.dart';
import 'package:material_ui/material_ui.dart';

class ExpandableText extends StatefulWidget {
  final String text;
  final int trimLines;
  final TextStyle? style;
  final double? showMoreFontSize;

  const ExpandableText({
    super.key,
    required this.text,
    this.trimLines = 3,
    this.style,
    this.showMoreFontSize,
  });

  @override
  State<ExpandableText> createState() => _ExpandableTextState();
}

class _ExpandableTextState extends State<ExpandableText> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final defaultStyle = widget.style ?? DefaultTextStyle.of(context).style;

    return LayoutBuilder(
      builder: (context, constraints) {
        // Проверяем, превышает ли текст заданное количество строк
        final textSpan = TextSpan(text: widget.text, style: defaultStyle);
        final textPainter = TextPainter(
          text: textSpan,
          maxLines: widget.trimLines,
          textDirection: TextDirection.ltr,
        )..layout(maxWidth: constraints.maxWidth);

        final isOverflowing = textPainter.didExceedMaxLines;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AnimatedSize(
              duration: const Duration(milliseconds: 200),
              alignment: Alignment.topCenter,
              child: Text(
                widget.text,
                style: defaultStyle,
                maxLines: _isExpanded ? null : widget.trimLines,
                overflow: _isExpanded
                    ? TextOverflow.visible
                    : TextOverflow.ellipsis,
              ),
            ),
            // Показываем кнопку только если текст реально обрезается
            if (isOverflowing)
              Padding(
                padding: const EdgeInsets.only(top: 1),
                child: InkWell(
                  borderRadius: BorderRadius.circular(4),
                  onTap: () => setState(() => _isExpanded = !_isExpanded),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 2.0,
                      horizontal: 2.0,
                    ),
                    child: Text(
                      _isExpanded
                          ? context.translations.collapse
                          : context.translations.readMore,
                      style: TextStyle(
                        color: context.colors.textLink,
                        fontWeight: FontWeight.w600,
                        fontSize: widget.showMoreFontSize,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
