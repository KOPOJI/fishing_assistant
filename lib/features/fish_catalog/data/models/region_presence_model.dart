import 'package:fishing_assistant/core/database/converters/coded_enum_converter.dart';
import '../../domain/entities/fish_enums.dart';
import '../../domain/entities/region_presence.dart';

/// Персистентное представление [RegionPresence].
///
/// Домен не должен знать ни о ключах JSON, ни о том, что регионы вообще
/// лежат в текстовой колонке.
final class RegionPresenceModel {
  const RegionPresenceModel({
    required this.name,
    this.code,
    this.abundance,
    this.isNative = true,
  });

  final int? code;
  final String name;
  final String? abundance;
  final bool isNative;

  factory RegionPresenceModel.fromJson(Map<String, dynamic> json) =>
      RegionPresenceModel(
        code: (json['code'] as num?)?.toInt(),
        name: json['name'] as String,
        abundance: json['abundance'] as String?,
        isNative: json['native'] as bool? ?? json['is_native'] as bool? ?? true,
      );

  factory RegionPresenceModel.fromDomain(RegionPresence entity) =>
      RegionPresenceModel(
        code: entity.code,
        name: entity.name,
        abundance: entity.abundance.code,
        isNative: entity.isNative,
      );

  Map<String, dynamic> toJson() => {
    if (code != null) 'code': code,
    'name': name,
    if (abundance != null) 'abundance': abundance,
    'native': isNative,
  };

  RegionPresence toDomain() => RegionPresence(
    code: code,
    name: name,
    abundance: decodeCodedEnum(Abundance.values, abundance) ?? Abundance.common,
    isNative: isNative,
  );
}
