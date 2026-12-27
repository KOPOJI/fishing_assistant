import 'package:material_ui/material_ui.dart';
import 'package:theme_tailor_annotation/theme_tailor_annotation.dart';

import 'app_colors.dart';

part 'app_typography.tailor.dart';

@TailorMixin(themeGetter: ThemeGetter.none)
class AppTypography extends ThemeExtension<AppTypography>
    with _$AppTypographyTailorMixin {
  const AppTypography({
    required this.screenTitle,
    required this.sectionTitle,
    required this.cardTitle,
    required this.rowTitle,
    required this.body,
    required this.bodySecondary,
    required this.chip,
    required this.link,
    required this.caption,
  });

  /// Крупный заголовок экрана / название вида рыбы (22, w800).
  @override
  final TextStyle screenTitle;

  /// Заголовок секции и AppBar (18, w800).
  @override
  final TextStyle sectionTitle;

  /// Заголовок крупной карточки / модалки (16, w700).
  @override
  final TextStyle cardTitle;

  /// Заголовок строки внутри карточки, например в InfoCardRow (14, w700).
  @override
  final TextStyle rowTitle;

  /// Основной текст описаний и советов (14, w400).
  @override
  final TextStyle body;

  /// Подзаголовки строк и второстепенный текст (14, w400, textSecondary).
  @override
  final TextStyle bodySecondary;

  /// Текст внутри чипов и пилюль, например AlternativeNames (13, w500).
  @override
  final TextStyle chip;

  /// Ссылки и кнопки действия: «Читать далее», «Подробнее» (14, w600).
  @override
  final TextStyle link;

  /// Мелкие подписи, бейджи, хинты (12, w500).
  @override
  final TextStyle caption;

  factory AppTypography.fromColors(AppColors c) {
    const family = 'Plus Jakarta Sans';
    return AppTypography(
      screenTitle: TextStyle(
        fontFamily: family,
        fontSize: 22,
        fontWeight: FontWeight.w800,
        height: 1.2,
        color: c.textPrimary,
      ),
      sectionTitle: TextStyle(
        fontFamily: family,
        fontSize: 18,
        fontWeight: FontWeight.w800,
        height: 1.25,
        color: c.textPrimary,
      ),
      cardTitle: TextStyle(
        fontFamily: family,
        fontSize: 16,
        fontWeight: FontWeight.w700,
        height: 1.25,
        color: c.textPrimary,
      ),
      rowTitle: TextStyle(
        fontFamily: family,
        fontSize: 14,
        fontWeight: FontWeight.w700,
        height: 1.2,
        color: c.textPrimary,
      ),
      body: TextStyle(
        fontFamily: family,
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.45,
        color: c.textPrimary,
      ),
      bodySecondary: TextStyle(
        fontFamily: family,
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.35,
        color: c.textSecondary,
      ),
      chip: TextStyle(
        fontFamily: family,
        fontSize: 13,
        fontWeight: FontWeight.w500,
        color: c.textPrimary,
      ),
      link: TextStyle(
        fontFamily: family,
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: c.textLink,
      ),
      caption: TextStyle(
        fontFamily: family,
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: c.textHint,
      ),
    );
  }
}

/// Доступ из виджетов: `context.typo.sectionTitle`.
extension AppTypographyX on BuildContext {
  AppTypography get typo => Theme.of(this).extension<AppTypography>()!;
}
