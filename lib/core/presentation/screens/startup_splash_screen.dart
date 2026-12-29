
import 'package:fishing_assistant/core/theme/app_typography.dart';
import 'package:fishing_assistant/l10n/l10n_extension.dart';
import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';

/// Сплэш на время сеяния каталога и прогрева ML-модели.
final class StartupSplashScreen extends StatelessWidget {
  const StartupSplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.bgScreen,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Логотип приложения — подставьте ваш asset или иконку
            Icon(
              Icons.phishing_rounded,
              size: 72,
              color: context.colors.iconAccent,
            ),
            const SizedBox(height: 16),
            Text(
              context.translations.appName,
              style: context.typo.rowTitle.copyWith(
                color: context.colors.textOnPrimary,
              ),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: 28,
              height: 28,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                color: context.colors.iconAccent,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              context.translations.startupPreparing,
              style: context.typo.bodySecondary.copyWith(
                color: context.colors.textOnMedia,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
