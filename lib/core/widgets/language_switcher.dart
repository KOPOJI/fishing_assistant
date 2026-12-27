import 'package:material_ui/material_ui.dart';

import 'app_language.dart';
import 'icons/svg_icon.dart';
import 'package:fishing_assistant/core/theme/app_theme.dart';

class LanguageSwitcher extends StatelessWidget {
  final List<AppLanguage> languages;
  final AppLanguage? selectedLanguage;
  final ValueChanged<AppLanguage?>? onChanged;

  const LanguageSwitcher({
    super.key,
    this.languages = AppLanguage.values,
    required this.selectedLanguage,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<AppLanguage>(
          icon: const SizedBox.shrink(),
          iconSize: 0,
          dropdownColor: context.colors.bgCard,
          focusColor: Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          style: context.typo.link.copyWith(color: context.colors.textPrimary),
          value: selectedLanguage,
          items: languages.map((lang) {
            return DropdownMenuItem<AppLanguage>(
              value: lang,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgIcon(lang.iconPath, size: 12),
                  const SizedBox(width: 8),
                  Text(lang.code),
                ],
              ),
            );
          }).toList(),
          selectedItemBuilder: (context) => languages.map((lang) {
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgIcon(lang.iconPath, size: 12),
                const SizedBox(width: 6),
                Text(lang.code),
              ],
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
