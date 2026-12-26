enum AppLanguage {
  ru(code: 'RU', iconPath: 'assets/icons/flags/ru.svg'),
  en(code: 'EN', iconPath: 'assets/icons/flags/gb-eng.svg');

  final String code;
  final String iconPath;

  const AppLanguage({
    required this.code,
    required this.iconPath,
  });
}