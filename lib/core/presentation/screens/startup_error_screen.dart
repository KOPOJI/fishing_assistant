import 'package:fishing_assistant/l10n/l10n_extension.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../theme/app_theme.dart';
import '../bloc/app_startup_cubit.dart';

final class StartupErrorScreen extends StatelessWidget {
  const StartupErrorScreen({super.key, required this.failure});

  final StartupFailed failure;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.bgScreen,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.error_outline_rounded,
                  size: 56,
                  color: context.colors.bgBadgeWarning,
                ),
                const SizedBox(height: 16),
                Text(
                  failure.showRetry
                      ? context.translations.startupErrorRetryTitle
                      : context.translations.startupErrorFatalTitle,
                  style: context.typo.rowTitle.copyWith(
                    color: context.colors.textOnPrimary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  failure.reason,
                  style: context.typo.bodySecondary.copyWith(
                    color: context.colors.textOnMedia,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),
                if (failure.showRetry)
                  FilledButton.icon(
                    onPressed: () =>
                        context.read<AppStartupCubit>().init(),
                    icon: const Icon(Icons.refresh_rounded),
                    label: Text(context.translations.startupRetry),
                  )
                else
                  Text(context.translations.startupReinstall),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
