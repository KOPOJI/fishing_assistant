import 'package:fishing_assistant/features/fish_catalog/domain/entities/localized_text.dart';
import 'package:flutter/widgets.dart';
import 'app_localizations.dart';

extension LocalizationExtension on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this)!;
  AppLocalizations get translations => AppLocalizations.of(this)!;

  String get langCode => Localizations.localeOf(this).languageCode;

  String tr(LocalizedText? text, {String fallback = ''}) =>
      text?.resolve(langCode, fallback: fallback) ?? fallback;

  String? trOrNull(LocalizedText? text) => text?.resolveOrNull(langCode);

  List<String> trList(LocalizedList? list) =>
      list?.resolve(langCode) ?? const [];
}
