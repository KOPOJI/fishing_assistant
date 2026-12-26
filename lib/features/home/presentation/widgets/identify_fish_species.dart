import 'package:fishing_assistant/core/theme/app_colors.dart';
import 'package:fishing_assistant/l10n/l10n_extension.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/icons/filled_icon_button.dart';

class IdentifyFishSpecies extends StatelessWidget {
  final VoidCallback? onTakePhoto;
  final VoidCallback? onPickFromGallery;

  const IdentifyFishSpecies({
    super.key,
    this.onTakePhoto,
    this.onPickFromGallery,
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(7),
      constraints: const BoxConstraints(minHeight: 150),
      decoration: BoxDecoration(
        gradient: context.colors.gradientFeatureCard,
        border: Border.all(color: context.colors.borderFeatureCard),
        borderRadius: BorderRadius.circular(24),
        boxShadow: context.colors.shadowCardElevated,
      ),
      child: Column(
        spacing: 16,
        children: [
          Row(
            spacing: 7,
            children: [
              Image.asset(
                'assets/icons/fish_identify.png',
                width: 50,
                height: 50,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 3,
                  children: [
                    Text(
                      context.translations.recognizeFish,
                      style: TextStyle(
                        color: context.colors.textPrimary,
                        fontWeight: FontWeight.w800,
                        fontSize: 17,
                      ),
                    ),
                    Text(
                      context.translations.recognizeFishSubtitle,
                      style: TextStyle(color: context.colors.textSecondary, fontSize: 12.5),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Row(
            spacing: 4,
            children: [
              Expanded(
                child: FilledIconButton(
                  icon: const Icon(Icons.camera_alt),
                  text: context.translations.takePicture,
                  gradient: context.colors.gradientButtonCta,
                  boxShadow: context.colors.shadowButtonCta,
                  foregroundColor: context.colors.textOnCta,
                  onPressed: onTakePhoto,
                ),
              ),
              Expanded(
                child: FilledIconButton(
                  icon: const Icon(Icons.image_outlined),
                  text: context.translations.chooseFromGallery,
                  color: context.colors.bgButtonContrast,
                  border: Border.all(color: context.colors.borderButtonContrast),
                  foregroundColor: context.colors.textOnButtonContrast,
                  onPressed: onPickFromGallery,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
