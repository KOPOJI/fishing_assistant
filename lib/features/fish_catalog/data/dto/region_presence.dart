/// Присутствие вида в регионе (строка списка «Habitats» на макете)
final class RegionPresence {
  /// Код субъекта РФ (77, 50, ...). null — для зарубежных регионов/бассейнов.
  final int? code;

  /// Отображаемое имя: «Московская область», «Бассейн Волги», «Ладожское озеро».
  final String name;

  /// abundant | common | local | rare
  final String abundance;

  /// true — нативный ареал, false — интродукция/акклиматизация
  final bool isNative;

  const RegionPresence({
    this.code,
    required this.name,
    this.abundance = 'common',
    this.isNative = true,
  });

  factory RegionPresence.fromJson(Map<String, dynamic> json) => RegionPresence(
    code: (json['code'] as num?)?.toInt(),
    name: json['name'] as String,
    abundance: json['abundance'] as String? ?? 'common',
    isNative: json['native'] as bool? ?? json['is_native'] as bool? ?? true,
  );

  Map<String, dynamic> toJson() => {
    if (code != null) 'code': code,
    'name': name,
    'abundance': abundance,
    'native': isNative,
  };
}
