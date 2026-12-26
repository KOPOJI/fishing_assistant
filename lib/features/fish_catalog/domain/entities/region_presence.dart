import 'fish_enums.dart';

/// Присутствие вида в регионе — строка списка «Habitats» на макете.
final class RegionPresence {
  const RegionPresence({
    required this.name,
    this.code,
    this.abundance = Abundance.common,
    this.isNative = true,
  });

  /// Код субъекта РФ (77, 50, …). null — зарубежные регионы и бассейны.
  final int? code;

  /// «Московская область», «Бассейн Волги», «Ладожское озеро».
  final String name;

  final Abundance abundance;

  /// false — интродукция/акклиматизация (бейдж «Introduced» на карте).
  final bool isNative;
}
