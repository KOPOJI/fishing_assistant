import 'package:fishing_assistant/core/router/app_router.dart';
import 'package:fishing_assistant/core/theme/app_colors.dart';
import 'package:fishing_assistant/l10n/l10n_extension.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/location/presentation/bloc/location_cubit.dart';
import '../settings/app_settings_controller.dart';
import 'app_language.dart';
import 'city_search_bottom_sheet.dart';
import 'language_switcher.dart';
import 'region_switcher.dart';

class FishingAssistantAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  final VoidCallback? onBackPressed;

  const FishingAssistantAppBar({super.key, this.onBackPressed});

  @override
  Widget build(BuildContext context) {
    final settings = GetIt.instance<AppSettingsController>();
    final canPop = context.canPop();

    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 220),
              transitionBuilder: (child, animation) {
                return ScaleTransition(
                  scale: animation,
                  child: FadeTransition(opacity: animation, child: child),
                );
              },
              child: canPop
                  ? _BackButton(
                      key: const ValueKey('back_button'),
                      onTap: onBackPressed ?? () => context.pop(),
                    )
                  : const _AppLogoAvatar(key: ValueKey('app_logo')),
            ),
            const SizedBox(width: 8),

            Expanded(
              child: Align(
                alignment: Alignment.centerLeft,
                child: BlocBuilder<LocationCubit, LocationState>(
                  buildWhen: (prev, curr) =>
                      prev.selectedCity != curr.selectedCity,
                  builder: (context, state) {
                    return RegionSwitcher(
                      cityName: state.selectedCity?.name,
                      onTap: () => CitySearchBottomSheet.show(context),
                    );
                  },
                ),
              ),
            ),
            ListenableBuilder(
              listenable: settings,
              builder: (context, _) {
                return LanguageSwitcher(
                  selectedLanguage: settings.currentLanguage,
                  onChanged: (AppLanguage? value) {
                    if (value != null) {
                      settings.setLanguage(value);
                    }
                  },
                );
              },
            ),
            const _ThemeSwitcherButton(),
            const _NotificationButton(hasUnread: true),
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(60);
}

class _AppLogoAvatar extends StatelessWidget {
  const _AppLogoAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    final isHome = GoRouterState.of(context).uri.path == AppRoutes.home;
    return Container(
      width: 35,
      height: 35,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: context.colors.shadowControl,
      ),
      child: Material(
        color: context.colors.bgControl,
        shape: CircleBorder(
          side: BorderSide(color: context.colors.borderControl),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: isHome ? null : () => context.go(AppRoutes.home),
          child: Center(
            child: Icon(
              Icons.phishing_rounded,
              color: context.colors.iconAccent,
              size: 23,
            ),
          ),
        ),
      ),
    );
  }
}

class _BackButton extends StatelessWidget {
  final VoidCallback onTap;
  const _BackButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 35,
      height: 35,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: context.colors.shadowControl,
      ),
      child: Material(
        color: context.colors.bgControl,
        shape: CircleBorder(
          side: BorderSide(color: context.colors.borderControl),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: context.colors.iconPrimary,
            size: 16,
          ),
        ),
      ),
    );
  }
}

class _ThemeSwitcherButton extends StatelessWidget {
  const _ThemeSwitcherButton();

  @override
  Widget build(BuildContext context) {
    final settings = GetIt.instance<AppSettingsController>();

    return ListenableBuilder(
      listenable: settings,
      builder: (_, _) {
        final currentMode = settings.themeMode;

        return PopupMenuButton<ThemeMode>(
          initialValue: currentMode,
          tooltip: context.translations.selectTheme,
          position: PopupMenuPosition.under,
          color: context.colors.bgControl,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: context.colors.borderControl),
          ),
          onSelected: (ThemeMode mode) {
            settings.setThemeMode(mode);
          },
          itemBuilder: (context) => [
            _buildMenuItem(
              context,
              value: ThemeMode.system,
              icon: Icons.brightness_auto_rounded,
              label: context.translations.themeSystem,
              isSelected: currentMode == ThemeMode.system,
            ),
            _buildMenuItem(
              context,
              value: ThemeMode.light,
              icon: Icons.light_mode_rounded,
              label: context.translations.themeLight,
              isSelected: currentMode == ThemeMode.light,
            ),
            _buildMenuItem(
              context,
              value: ThemeMode.dark,
              icon: Icons.dark_mode_rounded,
              label: context.translations.themeDark,
              isSelected: currentMode == ThemeMode.dark,
            ),
          ],
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 7),
            margin: const EdgeInsets.symmetric(horizontal: 8),
            child: Icon(
              _getIconForMode(currentMode),
              color: context.colors.iconPrimary,
              size: 18,
            ),
          ),
        );
      },
    );
  }

  IconData _getIconForMode(ThemeMode mode) {
    return switch (mode) {
      ThemeMode.system => Icons.brightness_auto_rounded,
      ThemeMode.light => Icons.light_mode_rounded,
      ThemeMode.dark => Icons.dark_mode_rounded,
    };
  }

  PopupMenuItem<ThemeMode> _buildMenuItem(
    BuildContext context, {
    required ThemeMode value,
    required IconData icon,
    required String label,
    required bool isSelected,
  }) {
    return PopupMenuItem<ThemeMode>(
      value: value,
      height: 40,
      child: Row(
        children: [
          Icon(icon, size: 18, color: context.colors.iconPrimary),
          const SizedBox(width: 10),
          Text(
            label,
            style: TextStyle(
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}

class _NotificationButton extends StatelessWidget {
  const _NotificationButton({this.hasUnread = false});

  final bool hasUnread;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 35,
      height: 35,
      decoration: BoxDecoration(
        color: context.colors.bgControl,
        shape: BoxShape.circle,
        border: Border.all(color: context.colors.borderControl),
        boxShadow: context.colors.shadowControl,
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(
            Icons.notifications_none_rounded,
            color: context.colors.iconPrimary,
            size: 18,
          ),
          if (hasUnread)
            Positioned(
              top: 6,
              right: 8,
              child: Container(
                width: 9,
                height: 9,
                decoration: BoxDecoration(
                  color: context.colors.iconNotificationDot,
                  shape: BoxShape.circle,
                  // «вырез» цветом подложки кнопки
                  border: Border.all(color: context.colors.bgControl, width: 2),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
