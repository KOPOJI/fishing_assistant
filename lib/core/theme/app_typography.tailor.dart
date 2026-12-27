// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_typography.dart';

// **************************************************************************
// TailorAnnotationsGenerator
// **************************************************************************

mixin _$AppTypographyTailorMixin on ThemeExtension<AppTypography> {
  TextStyle get screenTitle;
  TextStyle get sectionTitle;
  TextStyle get cardTitle;
  TextStyle get rowTitle;
  TextStyle get subtitle;
  TextStyle get body;
  TextStyle get bodySecondary;
  TextStyle get chip;
  TextStyle get link;
  TextStyle get caption;

  @override
  AppTypography copyWith({
    TextStyle? screenTitle,
    TextStyle? sectionTitle,
    TextStyle? cardTitle,
    TextStyle? rowTitle,
    TextStyle? subtitle,
    TextStyle? body,
    TextStyle? bodySecondary,
    TextStyle? chip,
    TextStyle? link,
    TextStyle? caption,
  }) {
    return AppTypography(
      screenTitle: screenTitle ?? this.screenTitle,
      sectionTitle: sectionTitle ?? this.sectionTitle,
      cardTitle: cardTitle ?? this.cardTitle,
      rowTitle: rowTitle ?? this.rowTitle,
      subtitle: subtitle ?? this.subtitle,
      body: body ?? this.body,
      bodySecondary: bodySecondary ?? this.bodySecondary,
      chip: chip ?? this.chip,
      link: link ?? this.link,
      caption: caption ?? this.caption,
    );
  }

  @override
  AppTypography lerp(covariant ThemeExtension<AppTypography>? other, double t) {
    if (other is! AppTypography) return this as AppTypography;
    return AppTypography(
      screenTitle: TextStyle.lerp(screenTitle, other.screenTitle, t)!,
      sectionTitle: TextStyle.lerp(sectionTitle, other.sectionTitle, t)!,
      cardTitle: TextStyle.lerp(cardTitle, other.cardTitle, t)!,
      rowTitle: TextStyle.lerp(rowTitle, other.rowTitle, t)!,
      subtitle: TextStyle.lerp(subtitle, other.subtitle, t)!,
      body: TextStyle.lerp(body, other.body, t)!,
      bodySecondary: TextStyle.lerp(bodySecondary, other.bodySecondary, t)!,
      chip: TextStyle.lerp(chip, other.chip, t)!,
      link: TextStyle.lerp(link, other.link, t)!,
      caption: TextStyle.lerp(caption, other.caption, t)!,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AppTypography &&
            const DeepCollectionEquality().equals(
              screenTitle,
              other.screenTitle,
            ) &&
            const DeepCollectionEquality().equals(
              sectionTitle,
              other.sectionTitle,
            ) &&
            const DeepCollectionEquality().equals(cardTitle, other.cardTitle) &&
            const DeepCollectionEquality().equals(rowTitle, other.rowTitle) &&
            const DeepCollectionEquality().equals(subtitle, other.subtitle) &&
            const DeepCollectionEquality().equals(body, other.body) &&
            const DeepCollectionEquality().equals(
              bodySecondary,
              other.bodySecondary,
            ) &&
            const DeepCollectionEquality().equals(chip, other.chip) &&
            const DeepCollectionEquality().equals(link, other.link) &&
            const DeepCollectionEquality().equals(caption, other.caption));
  }

  @override
  int get hashCode {
    return Object.hash(
      runtimeType.hashCode,
      const DeepCollectionEquality().hash(screenTitle),
      const DeepCollectionEquality().hash(sectionTitle),
      const DeepCollectionEquality().hash(cardTitle),
      const DeepCollectionEquality().hash(rowTitle),
      const DeepCollectionEquality().hash(subtitle),
      const DeepCollectionEquality().hash(body),
      const DeepCollectionEquality().hash(bodySecondary),
      const DeepCollectionEquality().hash(chip),
      const DeepCollectionEquality().hash(link),
      const DeepCollectionEquality().hash(caption),
    );
  }
}
