import 'package:fishing_assistant/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class FilledIconButton extends StatelessWidget {
  final Widget icon;
  final String? text;
  final VoidCallback? onPressed;
  final Gradient? gradient;
  final Color? color;

  /// Цвет текста и иконки. По умолчанию — [AppColors.textOnPrimary].
  final Color? foregroundColor;
  final BoxBorder? border;
  final List<BoxShadow>? boxShadow;
  final BorderRadius borderRadius;
  final EdgeInsets padding;
  final double height;

  const FilledIconButton({
    super.key,
    required this.icon,
    this.text,
    this.onPressed,
    this.gradient,
    this.color,
    this.foregroundColor,
    this.border,
    this.boxShadow,
    this.borderRadius = const BorderRadius.all(Radius.circular(16)),
    this.padding = const EdgeInsets.symmetric(horizontal: 10),
    this.height = 48,
  });

  @override
  Widget build(BuildContext context) {
    final fg = foregroundColor ?? context.colors.textOnPrimary;

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: gradient,
        color: color,
        borderRadius: borderRadius,
        border: border,
        boxShadow: boxShadow,
      ),
      child: SizedBox(
        height: height,
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            disabledBackgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            foregroundColor: fg,
            elevation: 0,
            padding: padding,
            shape: RoundedRectangleBorder(borderRadius: borderRadius),
          ),
          child: IconTheme.merge(
            data: IconThemeData(color: fg, size: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              spacing: 5,
              children: [
                icon,
                if (text != null)
                  Flexible(
                    child: Text(
                      text!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: fg,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
