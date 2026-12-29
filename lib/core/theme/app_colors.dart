import 'package:material_ui/material_ui.dart';
import 'package:theme_tailor_annotation/theme_tailor_annotation.dart';

part 'app_colors.tailor.dart';

// =============================================================================
// ПАЛИТРА
// Только сырые непрозрачные цвета. Приватная — в виджетах не используется.
// Прозрачность задаётся в темах через withValues(alpha:).
// =============================================================================
abstract final class _Palette {
  static const white = Color(0xFFFFFFFF);
  static const black = Color(0xFF000000);
  static const transparent = Color(0x00000000);

  // Slate — нейтральные
  static const slate100 = Color(0xFFF1F5F9);
  static const slate200 = Color(0xFFE2E8F0);
  static const slate400 = Color(0xFF94A3B8);
  static const slate500 = Color(0xFF64748B);
  static const slate600 = Color(0xFF475569);
  static const slate800 = Color(0xFF1E293B);
  static const slate900 = Color(0xFF0F172A);

  // Ink — глубокие тёмные фоны
  static const ink800 = Color(0xFF2A3547);
  static const ink850 = Color(0xFF1A2234);
  static const ink875 = Color(0xFF161F32);
  static const ink900 = Color(0xFF141D30);
  static const ink950 = Color(0xFF0B1120);

  // Ocean — hero-градиент светлой темы
  static const ocean400 = Color(0xFF0F1B2E);
  static const ocean600 = Color(0xFF0D7AB1);
  static const ocean800 = Color(0xFF0C3A5E);
  static const ocean950 = Color(0xFF0C2A45);

  // Sky
  static const sky50 = Color(0xFFF0F9FF);
  static const sky100 = Color(0xFFE0F2FE);
  static const sky200 = Color(0xFFBAE6FD);
  static const sky300 = Color(0xFF7DD3FC);
  static const sky400 = Color(0xFF38BDF8);
  static const sky500 = Color(0xFF0EA5E9);

  // Cyan
  static const cyan300 = Color(0xFF67E8F9);
  static const cyan400 = Color(0xFF22D3EE);
  static const cyan600 = Color(0xFF0E9FC0);

  // Orange
  static const orange50 = Color(0xFFFFF7ED);
  static const orange300 = Color(0xFFFDBA74);
  static const orange400 = Color(0xFFFB923C);
  static const orange500 = Color(0xFFF97316);

  // Emerald
  static const emerald200 = Color(0xFFA7F3D0);
  static const emerald300 = Color(0xFF6EE7B7);
  static const emerald400 = Color(0xFF34D399);
  static const emerald500 = Color(0xFF10B981);

  // Teal
  static const teal50 = Color(0xFFF0FDFA);
  static const teal300 = Color(0xFF5EEAD4);
  static const teal400 = Color(0xFF2DD4BF);

  // Violet
  static const violet50 = Color(0xFFF5F3FF);
  static const violet300 = Color(0xFFC4B5FD);
  static const violet500 = Color(0xFF8B5CF6);

  // Amber
  static const amber50 = Color(0xFFFFFBEB);
  static const amber200 = Color(0xFFFDE68A);
  static const amber300 = Color(0xFFFCD34D);
}

// =============================================================================
// ХЕЛПЕРЫ
// =============================================================================

/// Пустой градиент — для токенов, которые есть только в одной из тем.
const _none = LinearGradient(
  colors: [_Palette.transparent, _Palette.transparent],
);

const _noShadow = <BoxShadow>[];

BoxShadow _shadow(Color color, double blur, [double y = 0]) =>
    BoxShadow(color: color, blurRadius: blur, offset: Offset(0, y));

/// Диагональный градиент: левый верх → правый низ.
LinearGradient _diagonal(List<Color> colors) => LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: colors,
);

/// Вертикальное затухание цвета до прозрачности.
LinearGradient _verticalFade(
  Color base,
  double alpha, {
  bool fromBottom = false,
}) => LinearGradient(
  begin: fromBottom ? Alignment.bottomCenter : Alignment.topCenter,
  end: fromBottom ? Alignment.topCenter : Alignment.bottomCenter,
  colors: [
    base.withValues(alpha: alpha),
    base.withValues(alpha: 0),
  ],
);

/// Затемнение верхнего и нижнего края фото.
LinearGradient _photoScrim(Color base) => LinearGradient(
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  colors: [
    base.withValues(alpha: 0.6),
    base.withValues(alpha: 0),
    base.withValues(alpha: 0),
    base.withValues(alpha: 0.6),
  ],
  stops: const [0, 0.25, 0.75, 1],
);

// =============================================================================
// СЕМАНТИЧЕСКИЕ ТОКЕНЫ
// =============================================================================
@TailorMixin(themeGetter: ThemeGetter.none)
class AppColors extends ThemeExtension<AppColors> with _$AppColorsTailorMixin {
  const AppColors({
    // Экран
    required this.bgScreen,
    required this.bgAmbientPrimary,
    required this.bgAmbientSecondary,
    required this.splashGradient,
    // Карточки
    required this.bgCard,
    required this.borderDefault,
    required this.shadowCard,
    required this.gradientFeatureCard,
    required this.borderFeatureCard,
    required this.shadowCardElevated,
    required this.gradientFeatureHalo,
    required this.bgDecorBlob,
    // Контролы
    required this.bgControl,
    required this.borderControl,
    required this.shadowControl,
    required this.bgIconTile,
    required this.borderIconTile,
    required this.borderFocused,
    required this.borderCutout,
    required this.borderCutoutCard,
    // Bottom sheet
    required this.bgSheet,
    required this.borderSheet,
    required this.bgSheetHandle,
    // Нижняя навигация
    required this.bgBottomBar,
    required this.borderBottomBar,
    required this.shadowBottomBar,
    required this.bgNavItemActive,
    required this.borderNavItemActive,
    required this.textNavItemActive,
    required this.iconNavItem,
    // Hero-карточка
    required this.gradientHero,
    required this.gradientHeroShine,
    required this.shadowHero,
    required this.bgGaugeTrack,
    required this.accentGauge,
    required this.shadowGauge,
    required this.bgHeroBadge,
    required this.borderHeroBadge,
    required this.textHeroBadge,
    required this.iconHeroBadgeDot,
    // Медиа
    required this.textOnMedia,
    required this.textOnMediaSecondary,
    required this.textOnMediaLabel,
    required this.bgMediaChip,
    required this.borderMediaChip,
    required this.bgMediaButton,
    required this.borderMediaButton,
    required this.bgMediaScrim,
    required this.gradientPhotoTop,
    required this.gradientPhotoBottom,
    required this.gradientPhotoScrim,
    // Превью скана
    required this.borderScanFrame,
    required this.borderScanCorner,
    required this.bgScanTarget,
    required this.borderScanTarget,
    required this.gradientScanScrim,
    // Кнопки
    required this.gradientButtonPrimary,
    required this.shadowButtonPrimary,
    required this.textOnPrimary,
    required this.gradientButtonCta,
    required this.shadowButtonCta,
    required this.textOnCta,
    required this.bgButtonSecondary,
    required this.borderButtonSecondary,
    required this.bgButtonContrast,
    required this.borderButtonContrast,
    required this.textOnButtonContrast,
    required this.bgButtonGhost,
    required this.borderButtonGhost,
    required this.textButtonGhost,
    // Бейджи
    required this.bgBadgeMatch,
    required this.textOnBadgeMatch,
    required this.shadowBadgeMatch,
    required this.shadowBadge,
    required this.bgBadgeWarning,
    required this.borderBadgeWarning,
    // Прогресс
    required this.bgProgressTrack,
    required this.gradientProgress,
    // Подсказки
    required this.bgTipLighting,
    required this.borderTipLighting,
    required this.bgTipFraming,
    required this.borderTipFraming,
    required this.bgTipSteady,
    required this.borderTipSteady,
    // Инструменты
    required this.gradientToolSpawning,
    required this.gradientToolWeight,
    required this.gradientToolSpecies,
    required this.gradientToolTrophies,
    required this.glowToolSpawning,
    required this.glowToolWeight,
    required this.glowToolSpecies,
    required this.glowToolTrophies,
    // Текст
    required this.textPrimary,
    required this.textSecondary,
    required this.textEmphasis,
    required this.textHint,
    required this.textLink,
    required this.textAccent,
    required this.textWarning,
    // Иконки
    required this.iconPrimary,
    required this.iconSecondary,
    required this.iconMuted,
    required this.iconAccent,
    required this.iconOnAccent,
    required this.iconWarning,
    required this.iconNotificationDot,
    // Бренд и статусы
    required this.accentPrimary,
    required this.accentSecondary,
    required this.statusSuccess,
    required this.statusWarning,
  });

  // ---------------------------------------------------------------------------
  // ЭКРАН
  // ---------------------------------------------------------------------------
  /// Фон Scaffold.
  @override
  final Color bgScreen;

  /// Большое размытое пятно на фоне (голубое/cyan).
  @override
  final Color bgAmbientPrimary;

  /// Большое размытое пятно на фоне (оранжевое).
  @override
  final Color bgAmbientSecondary;

  /// Фон экрана загрузки и т.п.
  @override
  final LinearGradient splashGradient;

  // ---------------------------------------------------------------------------
  // КАРТОЧКИ
  // ---------------------------------------------------------------------------
  /// Обычная карточка: инструмент, недавний скан, совпадение, подсказка.
  @override
  final Color bgCard;

  /// Обводка обычной карточки и разделители.
  @override
  final Color borderDefault;
  @override
  final List<BoxShadow> shadowCard;

  /// Выделенная карточка: сканер, результат распознавания, «Tips».
  @override
  final LinearGradient gradientFeatureCard;
  @override
  final Color borderFeatureCard;
  @override
  final List<BoxShadow> shadowCardElevated;

  /// Свечение под выделенной карточкой (только тёмная тема).
  @override
  final LinearGradient gradientFeatureHalo;

  /// Декоративный круг в углу карточки сканера.
  @override
  final Color bgDecorBlob;

  // ---------------------------------------------------------------------------
  // КОНТРОЛЫ (шапка, пилюли, плашки под иконки)
  // ---------------------------------------------------------------------------
  /// Пилюля локации, круглые кнопки в шапке.
  @override
  final Color bgControl;
  @override
  final Color borderControl;
  @override
  final List<BoxShadow> shadowControl;

  /// Плашка под иконку: точка локации, книга, «Tips».
  @override
  final Color bgIconTile;
  @override
  final Color borderIconTile;

  /// Кольцо аватара, фокус.
  @override
  final Color borderFocused;

  /// «Вырез» вокруг точки/мини-бейджа, лежащего на фоне экрана.
  @override
  final Color borderCutout;

  /// «Вырез» вокруг элемента, лежащего на карточке (стопка аватаров).
  @override
  final Color borderCutoutCard;

  // ---------------------------------------------------------------------------
  // BOTTOM SHEET
  // ---------------------------------------------------------------------------
  @override
  final Color bgSheet;
  @override
  final Color borderSheet;
  @override
  final Color bgSheetHandle;

  // ---------------------------------------------------------------------------
  // НИЖНЯЯ НАВИГАЦИЯ
  // ---------------------------------------------------------------------------
  @override
  final Color bgBottomBar;
  @override
  final Color borderBottomBar;
  @override
  final List<BoxShadow> shadowBottomBar;

  /// Активный пункт в outlined-варианте. Залитый вариант — [gradientButtonPrimary].
  @override
  final Color bgNavItemActive;
  @override
  final Color borderNavItemActive;
  @override
  final Color textNavItemActive;

  /// Неактивные пункты.
  @override
  final Color iconNavItem;

  // ---------------------------------------------------------------------------
  // HERO-КАРТОЧКА (прогноз)
  // ---------------------------------------------------------------------------
  @override
  final LinearGradient gradientHero;

  /// Блик поверх hero (только тёмная тема).
  @override
  final LinearGradient gradientHeroShine;
  @override
  final List<BoxShadow> shadowHero;

  /// Кольцо Bite Score.
  @override
  final Color bgGaugeTrack;
  @override
  final Color accentGauge;
  @override
  final List<BoxShadow> shadowGauge;

  /// Бейдж «Прогноз успеха: Высокий».
  @override
  final Color bgHeroBadge;
  @override
  final Color borderHeroBadge;
  @override
  final Color textHeroBadge;
  @override
  final Color iconHeroBadgeDot;

  // ---------------------------------------------------------------------------
  // МЕДИА (поверх фото и hero — подложка всегда тёмная)
  // ---------------------------------------------------------------------------
  @override
  final Color textOnMedia;
  @override
  final Color textOnMediaSecondary;

  /// «ПОГОДА СЕГОДНЯ», «Прогноз клёва».
  @override
  final Color textOnMediaLabel;

  /// Чипы: время клёва, луна, «Low light».
  @override
  final Color bgMediaChip;
  @override
  final Color borderMediaChip;

  /// Кнопки поверх фото: «Назад», «Заново».
  @override
  final Color bgMediaButton;
  @override
  final Color borderMediaButton;

  /// Сплошное затемнение фото.
  @override
  final Color bgMediaScrim;

  /// Затемнение верха фото под кнопками (только тёмная тема).
  @override
  final LinearGradient gradientPhotoTop;

  /// Переход фото в фон экрана (только тёмная тема).
  @override
  final LinearGradient gradientPhotoBottom;

  /// Затемнение верхнего и нижнего края превью распознавания.
  @override
  final LinearGradient gradientPhotoScrim;

  // ---------------------------------------------------------------------------
  // ПРЕВЬЮ СКАНА (ошибка распознавания)
  // ---------------------------------------------------------------------------
  @override
  final Color borderScanFrame;

  /// Уголки видоискателя.
  @override
  final Color borderScanCorner;

  /// Центральная плашка с рыбкой.
  @override
  final Color bgScanTarget;
  @override
  final Color borderScanTarget;

  /// Затемнение низа превью под чипами.
  @override
  final LinearGradient gradientScanScrim;

  // ---------------------------------------------------------------------------
  // КНОПКИ
  // ---------------------------------------------------------------------------
  /// Primary: «Try Again», активный пункт навбара.
  @override
  final LinearGradient gradientButtonPrimary;
  @override
  final List<BoxShadow> shadowButtonPrimary;
  @override
  final Color textOnPrimary;

  /// CTA: «Сделать снимок», «Сохранить улов».
  @override
  final LinearGradient gradientButtonCta;
  @override
  final List<BoxShadow> shadowButtonCta;
  @override
  final Color textOnCta;

  /// Secondary: «Рассчитать размер», «Choose from Gallery». Текст — [textPrimary].
  @override
  final Color bgButtonSecondary;
  @override
  final Color borderButtonSecondary;

  /// Contrast: «Выбрать из галереи» на главной.
  @override
  final Color bgButtonContrast;
  @override
  final Color borderButtonContrast;
  @override
  final Color textOnButtonContrast;

  /// Ghost: «Показать ещё варианты».
  @override
  final Color bgButtonGhost;
  @override
  final Color borderButtonGhost;
  @override
  final Color textButtonGhost;

  // ---------------------------------------------------------------------------
  // БЕЙДЖИ
  // ---------------------------------------------------------------------------
  /// «98% match» на превью улова.
  @override
  final Color bgBadgeMatch;
  @override
  final Color textOnBadgeMatch;
  @override
  final List<BoxShadow> shadowBadgeMatch;

  /// Тень success-бейджа «Вероятность: 68%» (фон — [statusSuccess]).
  @override
  final List<BoxShadow> shadowBadge;

  /// «Scan failed».
  @override
  final Color bgBadgeWarning;
  @override
  final Color borderBadgeWarning;

  // ---------------------------------------------------------------------------
  // ПРОГРЕСС
  // ---------------------------------------------------------------------------
  @override
  final Color bgProgressTrack;
  @override
  final LinearGradient gradientProgress;

  // ---------------------------------------------------------------------------
  // ПОДСКАЗКИ (Tips for a better scan)
  // ---------------------------------------------------------------------------
  @override
  final Color bgTipLighting;
  @override
  final Color borderTipLighting;
  @override
  final Color bgTipFraming;
  @override
  final Color borderTipFraming;
  @override
  final Color bgTipSteady;
  @override
  final Color borderTipSteady;

  // ---------------------------------------------------------------------------
  // ИНСТРУМЕНТЫ (плитки с иконками)
  // ---------------------------------------------------------------------------
  @override
  final LinearGradient gradientToolSpawning;
  @override
  final LinearGradient gradientToolWeight;
  @override
  final LinearGradient gradientToolSpecies;
  @override
  final LinearGradient gradientToolTrophies;

  /// Цвет тени под плиткой инструмента.
  @override
  final Color glowToolSpawning;
  @override
  final Color glowToolWeight;
  @override
  final Color glowToolSpecies;
  @override
  final Color glowToolTrophies;

  // ---------------------------------------------------------------------------
  // ТЕКСТ
  // ---------------------------------------------------------------------------
  @override
  final Color textPrimary;
  @override
  final Color textSecondary;

  /// Цифры и выводы: «19%», «Scans in good lighting succeed…».
  @override
  final Color textEmphasis;

  /// Приглушённый вспомогательный: «ИИ всё равно думает, что это…».
  @override
  final Color textHint;

  /// «Подробнее», «See all», «Select species manually».
  @override
  final Color textLink;

  /// Акцентные подписи: «Under 20%», «High».
  @override
  final Color textAccent;

  /// «Scan failed».
  @override
  final Color textWarning;

  // ---------------------------------------------------------------------------
  // ИКОНКИ
  // ---------------------------------------------------------------------------
  @override
  final Color iconPrimary;
  @override
  final Color iconSecondary;
  @override
  final Color iconMuted;
  @override
  final Color iconAccent;
  @override
  final Color iconOnAccent;
  @override
  final Color iconWarning;
  @override
  final Color iconNotificationDot;

  // ---------------------------------------------------------------------------
  // БРЕНД И СТАТУСЫ
  // ---------------------------------------------------------------------------
  @override
  final Color accentPrimary;
  @override
  final Color accentSecondary;
  @override
  final Color statusSuccess;
  @override
  final Color statusWarning;

  // ===========================================================================
  // СВЕТЛАЯ ТЕМА
  // ===========================================================================
  static final light = AppColors(
    // Экран
    bgScreen: _Palette.slate100,
    bgAmbientPrimary: _Palette.sky400.withValues(alpha: 0.16),
    bgAmbientSecondary: _Palette.orange400.withValues(alpha: 0.12),
    splashGradient: _diagonal(const [_Palette.slate100, _Palette.sky100, _Palette.sky200]),

    // Карточки
    bgCard: _Palette.white,
    borderDefault: _Palette.slate200,
    shadowCard: [_shadow(_Palette.slate900.withValues(alpha: 0.04), 10, 2)],
    gradientFeatureCard: _diagonal(const [_Palette.white, _Palette.white]),
    borderFeatureCard: _Palette.slate200,
    shadowCardElevated: [
      _shadow(_Palette.slate900.withValues(alpha: 0.08), 32, 12),
    ],
    gradientFeatureHalo: _none,
    bgDecorBlob: _Palette.sky100.withValues(alpha: 0.70),

    // Контролы
    bgControl: _Palette.white,
    borderControl: _Palette.slate200,
    shadowControl: [_shadow(_Palette.slate900.withValues(alpha: 0.05), 8, 2)],
    bgIconTile: _Palette.sky50,
    borderIconTile: _Palette.sky100,
    borderFocused: _Palette.sky400,
    borderCutout: _Palette.white,
    borderCutoutCard: _Palette.white,

    // Bottom sheet
    bgSheet: _Palette.slate100,
    borderSheet: _Palette.transparent,
    bgSheetHandle: _Palette.slate200,

    // Нижняя навигация
    bgBottomBar: _Palette.white,
    borderBottomBar: _Palette.slate200,
    shadowBottomBar: [
      _shadow(_Palette.slate900.withValues(alpha: 0.15), 32, 12),
    ],
    bgNavItemActive: _Palette.sky50,
    borderNavItemActive: _Palette.sky400,
    textNavItemActive: _Palette.sky500,
    iconNavItem: _Palette.slate400,

    // Hero-карточка
    gradientHero: _diagonal(const [
      _Palette.slate900,
      _Palette.ocean800,
      _Palette.ocean600,
    ]),
    gradientHeroShine: _none,
    shadowHero: [_shadow(_Palette.sky500.withValues(alpha: 0.25), 30, 12)],
    bgGaugeTrack: _Palette.white.withValues(alpha: 0.15),
    accentGauge: _Palette.sky400,
    shadowGauge: [_shadow(_Palette.sky500.withValues(alpha: 0.70), 24)],
    bgHeroBadge: _Palette.emerald400.withValues(alpha: 0.20),
    borderHeroBadge: _Palette.emerald300.withValues(alpha: 0.40),
    textHeroBadge: _Palette.emerald200,
    iconHeroBadgeDot: _Palette.emerald300,

    // Медиа
    textOnMedia: _Palette.white,
    textOnMediaSecondary: _Palette.white,
    textOnMediaLabel: _Palette.sky200,
    bgMediaChip: _Palette.white.withValues(alpha: 0.10),
    borderMediaChip: _Palette.white.withValues(alpha: 0.15),
    bgMediaButton: _Palette.white.withValues(alpha: 0.30),
    borderMediaButton: _Palette.white.withValues(alpha: 0.40),
    bgMediaScrim: _Palette.slate900.withValues(alpha: 0.50),
    gradientPhotoTop: _none,
    gradientPhotoBottom: _none,
    gradientPhotoScrim: _photoScrim(_Palette.slate900),

    // Превью скана
    borderScanFrame: _Palette.orange400.withValues(alpha: 0.50),
    borderScanCorner: _Palette.orange400,
    bgScanTarget: _Palette.white.withValues(alpha: 0.92),
    borderScanTarget: _Palette.orange400.withValues(alpha: 0.60),
    gradientScanScrim: _verticalFade(_Palette.slate900, 0.75, fromBottom: true),

    // Кнопки
    gradientButtonPrimary: const LinearGradient(
      colors: [_Palette.sky500, _Palette.sky400],
    ),
    shadowButtonPrimary: [
      _shadow(_Palette.sky500.withValues(alpha: 0.35), 18, 8),
    ],
    textOnPrimary: _Palette.white,
    gradientButtonCta: const LinearGradient(
      colors: [_Palette.orange500, _Palette.orange400],
    ),
    shadowButtonCta: [
      _shadow(_Palette.orange500.withValues(alpha: 0.35), 18, 8),
    ],
    textOnCta: _Palette.white,
    bgButtonSecondary: _Palette.white,
    borderButtonSecondary: _Palette.slate200,
    bgButtonContrast: _Palette.slate900,
    borderButtonContrast: _Palette.slate900,
    textOnButtonContrast: _Palette.white,
    bgButtonGhost: _Palette.white,
    borderButtonGhost: _Palette.slate200,
    textButtonGhost: _Palette.slate500,

    // Бейджи
    bgBadgeMatch: _Palette.emerald500,
    textOnBadgeMatch: _Palette.white,
    shadowBadgeMatch: _noShadow,
    shadowBadge: [_shadow(_Palette.emerald500.withValues(alpha: 0.30), 10, 4)],
    bgBadgeWarning: _Palette.white.withValues(alpha: 0.92),
    borderBadgeWarning: _Palette.orange400.withValues(alpha: 0.55),

    // Прогресс
    bgProgressTrack: _Palette.slate100,
    gradientProgress: const LinearGradient(
      colors: [_Palette.sky400, _Palette.sky500],
    ),

    // Подсказки
    bgTipLighting: _Palette.amber50,
    borderTipLighting: _Palette.amber200,
    bgTipFraming: _Palette.sky50,
    borderTipFraming: _Palette.sky100,
    bgTipSteady: _Palette.sky50,
    borderTipSteady: _Palette.sky100,

    // Инструменты
    gradientToolSpawning: _diagonal(const [
      _Palette.orange50,
      _Palette.orange300,
    ]),
    gradientToolWeight: _diagonal(const [_Palette.sky50, _Palette.sky300]),
    gradientToolSpecies: _diagonal(const [_Palette.teal50, _Palette.teal300]),
    gradientToolTrophies: _diagonal(const [
      _Palette.violet50,
      _Palette.violet300,
    ]),
    glowToolSpawning: _Palette.orange400.withValues(alpha: 0.35),
    glowToolWeight: _Palette.sky400.withValues(alpha: 0.35),
    glowToolSpecies: _Palette.teal400.withValues(alpha: 0.35),
    glowToolTrophies: _Palette.violet500.withValues(alpha: 0.35),

    // Текст
    textPrimary: _Palette.slate900,
    textSecondary: _Palette.slate500,
    textEmphasis: _Palette.slate500,
    textHint: _Palette.slate400,
    textLink: _Palette.sky500,
    textAccent: _Palette.sky500,
    textWarning: _Palette.orange500,

    // Иконки
    iconPrimary: _Palette.slate900,
    iconSecondary: _Palette.slate500,
    iconMuted: _Palette.slate400,
    iconAccent: _Palette.sky500,
    iconOnAccent: _Palette.white,
    iconWarning: _Palette.orange500,
    iconNotificationDot: _Palette.orange500,

    // Бренд и статусы
    accentPrimary: _Palette.sky500,
    accentSecondary: _Palette.orange500,
    statusSuccess: _Palette.emerald500,
    statusWarning: _Palette.orange500,
  );

  // ===========================================================================
  // ТЁМНАЯ ТЕМА
  // ===========================================================================
  static final dark = AppColors(
    // Экран
    bgScreen: _Palette.ink950,
    bgAmbientPrimary: _Palette.cyan400.withValues(alpha: 0.10),
    bgAmbientSecondary: _Palette.orange400.withValues(alpha: 0.08),
    splashGradient: _diagonal(const [_Palette.ink950, _Palette.ocean400, _Palette.ocean950]),

    // Карточки
    bgCard: _Palette.slate800.withValues(alpha: 0.90),
    borderDefault: _Palette.cyan400.withValues(alpha: 0.14),
    shadowCard: [
      _shadow(_Palette.black.withValues(alpha: 0.30), 20, 8),
      _shadow(_Palette.cyan400.withValues(alpha: 0.05), 20),
    ],
    gradientFeatureCard: _diagonal([
      _Palette.cyan400.withValues(alpha: 0.16),
      _Palette.slate800,
      _Palette.ink900,
    ]),
    borderFeatureCard: _Palette.cyan400.withValues(alpha: 0.30),
    shadowCardElevated: [_shadow(_Palette.cyan400.withValues(alpha: 0.12), 26)],
    gradientFeatureHalo: _diagonal([
      _Palette.cyan400.withValues(alpha: 0.35),
      _Palette.cyan400.withValues(alpha: 0),
    ]),
    bgDecorBlob: _Palette.cyan400.withValues(alpha: 0.12),

    // Контролы
    bgControl: _Palette.slate800,
    borderControl: _Palette.cyan400.withValues(alpha: 0.20),
    shadowControl: [_shadow(_Palette.cyan400.withValues(alpha: 0.08), 18)],
    bgIconTile: _Palette.cyan400.withValues(alpha: 0.12),
    borderIconTile: _Palette.cyan400.withValues(alpha: 0.25),
    borderFocused: _Palette.cyan400,
    borderCutout: _Palette.ink950,
    borderCutoutCard: _Palette.slate800,

    // Bottom sheet
    bgSheet: _Palette.ink875.withValues(alpha: 0.97),
    borderSheet: _Palette.cyan400.withValues(alpha: 0.28),
    bgSheetHandle: _Palette.slate400.withValues(alpha: 0.45),

    // Нижняя навигация
    bgBottomBar: _Palette.slate800.withValues(alpha: 0.95),
    borderBottomBar: _Palette.cyan400.withValues(alpha: 0.25),
    shadowBottomBar: [
      _shadow(_Palette.black.withValues(alpha: 0.60), 32, 12),
      _shadow(_Palette.cyan400.withValues(alpha: 0.12), 26),
    ],
    bgNavItemActive: _Palette.cyan400.withValues(alpha: 0.14),
    borderNavItemActive: _Palette.cyan400,
    textNavItemActive: _Palette.white,
    iconNavItem: _Palette.slate400,

    // Hero-карточка
    gradientHero: _diagonal(const [
      _Palette.slate600,
      _Palette.ink800,
      _Palette.ink850,
      _Palette.slate900,
    ]),
    gradientHeroShine: _diagonal([
      _Palette.white.withValues(alpha: 0.16),
      _Palette.white.withValues(alpha: 0),
      _Palette.white.withValues(alpha: 0),
      _Palette.cyan400.withValues(alpha: 0.10),
    ]),
    shadowHero: [
      _shadow(_Palette.black.withValues(alpha: 0.50), 30, 12),
      _shadow(_Palette.cyan400.withValues(alpha: 0.14), 32),
    ],
    bgGaugeTrack: _Palette.white.withValues(alpha: 0.12),
    accentGauge: _Palette.cyan400,
    shadowGauge: [_shadow(_Palette.cyan400.withValues(alpha: 0.50), 30)],
    bgHeroBadge: _Palette.cyan400.withValues(alpha: 0.15),
    borderHeroBadge: _Palette.cyan400.withValues(alpha: 0.50),
    textHeroBadge: _Palette.cyan300,
    iconHeroBadgeDot: _Palette.cyan400,

    // Медиа
    textOnMedia: _Palette.white,
    textOnMediaSecondary: _Palette.slate400,
    textOnMediaLabel: _Palette.sky300,
    bgMediaChip: _Palette.white.withValues(alpha: 0.08),
    borderMediaChip: _Palette.white.withValues(alpha: 0.15),
    bgMediaButton: _Palette.slate900.withValues(alpha: 0.45),
    borderMediaButton: _Palette.white.withValues(alpha: 0.25),
    bgMediaScrim: _Palette.ink950.withValues(alpha: 0.68),
    gradientPhotoTop: _verticalFade(_Palette.ink950, 0.85),
    gradientPhotoBottom: _verticalFade(_Palette.ink950, 1, fromBottom: true),
    gradientPhotoScrim: _photoScrim(_Palette.ink950),

    // Превью скана
    borderScanFrame: _Palette.orange400.withValues(alpha: 0.40),
    borderScanCorner: _Palette.orange400,
    bgScanTarget: _Palette.slate900.withValues(alpha: 0.70),
    borderScanTarget: _Palette.orange400.withValues(alpha: 0.55),
    gradientScanScrim: _verticalFade(_Palette.ink950, 0.90, fromBottom: true),

    // Кнопки
    gradientButtonPrimary: const LinearGradient(
      begin: Alignment.bottomCenter,
      end: Alignment.topCenter,
      colors: [_Palette.cyan600, _Palette.cyan400],
    ),
    shadowButtonPrimary: [
      _shadow(_Palette.cyan400.withValues(alpha: 0.35), 18, 8),
      _shadow(_Palette.cyan400.withValues(alpha: 0.60), 26),
    ],
    textOnPrimary: _Palette.white,
    gradientButtonCta: const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [_Palette.cyan400, _Palette.sky500],
    ),
    shadowButtonCta: [_shadow(_Palette.cyan400.withValues(alpha: 0.50), 24)],
    textOnCta: _Palette.ink950,
    bgButtonSecondary: _Palette.white.withValues(alpha: 0.06),
    borderButtonSecondary: _Palette.white.withValues(alpha: 0.18),
    bgButtonContrast: _Palette.white.withValues(alpha: 0.06),
    borderButtonContrast: _Palette.white.withValues(alpha: 0.18),
    textOnButtonContrast: _Palette.white,
    bgButtonGhost: _Palette.cyan400.withValues(alpha: 0.06),
    borderButtonGhost: _Palette.cyan400.withValues(alpha: 0.50),
    textButtonGhost: _Palette.cyan300,

    // Бейджи
    bgBadgeMatch: _Palette.cyan400,
    textOnBadgeMatch: _Palette.ink950,
    shadowBadgeMatch: [_shadow(_Palette.cyan400.withValues(alpha: 0.60), 12)],
    shadowBadge: [_shadow(_Palette.emerald500.withValues(alpha: 0.50), 14)],
    bgBadgeWarning: _Palette.orange400.withValues(alpha: 0.16),
    borderBadgeWarning: _Palette.orange400.withValues(alpha: 0.55),

    // Прогресс
    bgProgressTrack: _Palette.slate400.withValues(alpha: 0.18),
    gradientProgress: const LinearGradient(
      colors: [_Palette.cyan400, _Palette.sky500],
    ),

    // Подсказки
    bgTipLighting: _Palette.amber300.withValues(alpha: 0.14),
    borderTipLighting: _Palette.amber300.withValues(alpha: 0.30),
    bgTipFraming: _Palette.sky500.withValues(alpha: 0.14),
    borderTipFraming: _Palette.cyan400.withValues(alpha: 0.30),
    bgTipSteady: _Palette.sky300.withValues(alpha: 0.14),
    borderTipSteady: _Palette.sky300.withValues(alpha: 0.30),

    // Инструменты
    gradientToolSpawning: _diagonal(const [
      _Palette.orange50,
      _Palette.orange300,
    ]),
    gradientToolWeight: _diagonal(const [_Palette.sky50, _Palette.sky300]),
    gradientToolSpecies: _diagonal(const [_Palette.teal50, _Palette.teal300]),
    gradientToolTrophies: _diagonal(const [
      _Palette.violet50,
      _Palette.violet300,
    ]),
    glowToolSpawning: _Palette.orange400.withValues(alpha: 0.40),
    glowToolWeight: _Palette.cyan400.withValues(alpha: 0.40),
    glowToolSpecies: _Palette.teal400.withValues(alpha: 0.40),
    glowToolTrophies: _Palette.violet500.withValues(alpha: 0.40),

    // Текст
    textPrimary: _Palette.white,
    textSecondary: _Palette.slate400,
    textEmphasis: _Palette.slate200,
    textHint: _Palette.slate500,
    textLink: _Palette.cyan400,
    textAccent: _Palette.cyan300,
    textWarning: _Palette.orange400,

    // Иконки
    iconPrimary: _Palette.white,
    iconSecondary: _Palette.slate400,
    iconMuted: _Palette.slate400,
    iconAccent: _Palette.cyan400,
    iconOnAccent: _Palette.white,
    iconWarning: _Palette.orange400,
    iconNotificationDot: _Palette.orange400,

    // Бренд и статусы
    accentPrimary: _Palette.cyan400,
    accentSecondary: _Palette.orange400,
    statusSuccess: _Palette.emerald500,
    statusWarning: _Palette.orange400,
  );
}

/// Доступ из виджетов: `context.colors.bgCard`.
extension AppColorsX on BuildContext {
  AppColors get colors => Theme.of(this).extension<AppColors>()!;
}
