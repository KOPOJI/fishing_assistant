import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_typography.dart';

export 'app_colors.dart';
export 'app_typography.dart';

abstract final class AppTheme {
  static final ThemeData light = _build(Brightness.light, AppColors.light);
  static final ThemeData dark = _build(Brightness.dark, AppColors.dark);

  static const _fontFamily = 'Plus Jakarta Sans';

  static ThemeData _build(Brightness brightness, AppColors c) {
    final base = ThemeData(
      brightness: brightness,
      useMaterial3: true,
      fontFamily: _fontFamily,
    );

    final typo = AppTypography.fromColors(c);

    // -------------------------------------------------------------------------
    // ColorScheme — для стандартных Material-виджетов
    // -------------------------------------------------------------------------
    final scheme =
        ColorScheme.fromSeed(
          seedColor: c.accentPrimary,
          brightness: brightness,
        ).copyWith(
          primary: c.accentPrimary,
          onPrimary: c.textOnPrimary,
          secondary: c.accentSecondary,
          onSecondary: c.textOnPrimary,
          error: c.statusWarning,
          onError: c.textOnPrimary,
          surface: c.bgScreen,
          onSurface: c.textPrimary,
          onSurfaceVariant: c.textSecondary,
          surfaceTint: Colors.transparent,
          outline: c.borderDefault,
          outlineVariant: c.borderDefault,
        );

    return base.copyWith(
      colorScheme: scheme,
      extensions: [c, typo],

      // -----------------------------------------------------------------------
      // Экран
      // -----------------------------------------------------------------------
      scaffoldBackgroundColor: c.bgScreen,
      canvasColor: c.bgScreen,
      appBarTheme: AppBarTheme(
        backgroundColor: c.bgScreen,
        foregroundColor: c.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        titleTextStyle: typo.sectionTitle,
      ),

      // -----------------------------------------------------------------------
      // Текст и иконки
      // -----------------------------------------------------------------------
      textTheme: base.textTheme
          .apply(bodyColor: c.textPrimary, displayColor: c.textPrimary)
          .copyWith(
            headlineSmall: typo.screenTitle,
            titleLarge: typo.sectionTitle,
            titleMedium: typo.cardTitle,
            titleSmall: typo.rowTitle,
            bodyMedium: typo.body,
            bodySmall: typo.caption,
            labelLarge: typo.link,
          ),
      iconTheme: IconThemeData(color: c.iconPrimary, size: 20),

      // -----------------------------------------------------------------------
      // Карточки и разделители
      // -----------------------------------------------------------------------
      cardTheme: CardThemeData(
        color: c.bgCard,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: c.borderDefault),
        ),
      ),
      dividerTheme: DividerThemeData(color: c.borderDefault, thickness: 1),

      // -----------------------------------------------------------------------
      // Кнопки
      // -----------------------------------------------------------------------
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: c.textLink,
          textStyle: const TextStyle(
            fontFamily: _fontFamily,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: c.bgButtonSecondary,
          foregroundColor: c.textPrimary,
          elevation: 0,
          shadowColor: Colors.transparent,
          side: BorderSide(color: c.borderButtonSecondary),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(
            fontFamily: _fontFamily,
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(foregroundColor: c.iconPrimary),
      ),

      // -----------------------------------------------------------------------
      // Прогресс
      // -----------------------------------------------------------------------
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: c.accentPrimary,
        linearTrackColor: c.bgProgressTrack,
        circularTrackColor: Colors.transparent,
      ),

      // -----------------------------------------------------------------------
      // Меню и выпадающие списки
      // -----------------------------------------------------------------------
      popupMenuTheme: PopupMenuThemeData(
        color: c.bgCard,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: c.borderDefault),
        ),
        textStyle: TextStyle(fontFamily: _fontFamily, color: c.textPrimary),
      ),

      // -----------------------------------------------------------------------
      // Bottom sheet
      // -----------------------------------------------------------------------
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: c.bgSheet,
        modalBackgroundColor: c.bgSheet,
        surfaceTintColor: Colors.transparent,
        dragHandleColor: c.bgSheetHandle,
        dragHandleSize: const Size(44, 5),
        showDragHandle: true,
        shape: RoundedRectangleBorder(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
          side: BorderSide(color: c.borderSheet),
        ),
      ),

      // -----------------------------------------------------------------------
      // Уведомления
      // -----------------------------------------------------------------------
      snackBarTheme: SnackBarThemeData(
        backgroundColor: c.bgControl,
        contentTextStyle: TextStyle(
          fontFamily: _fontFamily,
          color: c.textPrimary,
          fontWeight: FontWeight.w600,
        ),
        actionTextColor: c.textLink,
        behavior: SnackBarBehavior.floating,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: c.borderControl),
        ),
      ),
    );
  }
}
