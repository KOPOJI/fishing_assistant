import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../widgets/app_language.dart';

class AppSettingsController extends ChangeNotifier {
  AppSettingsController(this._prefs) {
    _loadSettings();
  }

  final SharedPreferencesWithCache _prefs;

  static const _themeKey = 'app_theme_mode';
  static const _localeKey = 'app_locale_code';

  ThemeMode _themeMode = ThemeMode.system;
  Locale _locale = const Locale('ru');

  ThemeMode get themeMode => _themeMode;
  Locale get locale => _locale;

  AppLanguage get currentLanguage => _locale.languageCode == 'en'
      ? AppLanguage.en
      : AppLanguage.ru;

  void _loadSettings() {
    final savedTheme = _prefs.getString(_themeKey);
    if (savedTheme != null) {
      _themeMode = ThemeMode.values.firstWhere(
            (e) => e.name == savedTheme,
        orElse: () => ThemeMode.system,
      );
    }

    final savedLocale = _prefs.getString(_localeKey);
    if (savedLocale != null) {
      _locale = Locale(savedLocale);
    }
  }

  // Поддерживает все 3 варианта: system, light, dark
  Future<void> setThemeMode(ThemeMode mode) async {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
    await _prefs.setString(_themeKey, mode.name);
  }

  Future<void> setLanguage(AppLanguage language) async {
    final newLocale = Locale(language.name);
    if (_locale == newLocale) return;
    _locale = newLocale;
    notifyListeners();
    await _prefs.setString(_localeKey, newLocale.languageCode);
  }
}
