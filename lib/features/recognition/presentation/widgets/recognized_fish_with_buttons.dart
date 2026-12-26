import 'package:fishing_assistant/core/theme/app_colors.dart';
import 'package:fishing_assistant/l10n/l10n_extension.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/app_router.dart';
import '../../domain/entities/recognition_result.dart';
import '../../../../core/widgets/preview_image_big.dart';

class RecognizedFishWithButtons extends StatelessWidget {
  final RecognitionResult result;
  final String imagePath;
  const RecognizedFishWithButtons({
    super.key,
    required this.result,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        PreviewImageBig(imagePath: imagePath),
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 7, horizontal: 7),
          child: _HeaderButtons(),
        ),
      ],
    );
  }
}

class _HeaderButtons extends StatelessWidget {
  const _HeaderButtons();

  @override
  Widget build(BuildContext context) {
    final side = BorderSide(color: context.colors.borderMediaButton);

    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        ElevatedButton.icon(
          onPressed: () => context.go(AppRoutes.home),
          style: ElevatedButton.styleFrom(
            backgroundColor: context.colors.bgMediaButton,
            foregroundColor: context.colors.textOnMedia,
            elevation: 0,
            side: side,
            shape: const StadiumBorder(),
            minimumSize: const Size(0, 44),
            padding: const EdgeInsets.symmetric(horizontal: 16),
          ),
          icon: const Icon(Icons.camera_alt, size: 18),
          label: Text(
            context.translations.retake,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
          ),
        ),
      ],
    );
  }
}
