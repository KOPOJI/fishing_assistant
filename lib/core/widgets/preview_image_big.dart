import 'dart:io' show File;

import 'package:fishing_assistant/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class PreviewImageBig extends StatelessWidget {
  const PreviewImageBig({super.key, this.imagePath});

  final String? imagePath;

  @override
  Widget build(BuildContext context) {
    final dpr = MediaQuery.devicePixelRatioOf(context);

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: DecoratedBox(
        position: DecorationPosition.foreground,
        decoration: BoxDecoration(gradient: context.colors.gradientPhotoScrim),
        child: AspectRatio(
          aspectRatio: 1,
          child: imagePath == null
              ? ColoredBox(
                  color: context.colors.bgTipLighting.withValues(alpha: 0.1),
                  child: Icon(
                    Icons.image_not_supported_rounded,
                    size: 110,
                    color: context.colors.bgTipLighting,
                  ),
                )
              : LayoutBuilder(
                  builder: (context, constraints) {
                    final cachePx = (constraints.maxWidth * dpr).round().clamp(
                      100,
                      800,
                    );

                    return imagePath!.startsWith('assets')
                        ? Image.asset(
                            imagePath!,
                            fit: BoxFit.cover,
                            cacheWidth: cachePx,
                            cacheHeight: cachePx,
                          )
                        : Image.file(
                            File(imagePath!),
                            fit: BoxFit.cover,
                            cacheWidth: cachePx,
                            cacheHeight: cachePx,
                          );
                  },
                ),
        ),
      ),
    );
  }
}
