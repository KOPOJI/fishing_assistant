import 'package:fishing_assistant/core/database/converters/coded_enum_converter.dart';
import '../../domain/entities/fish_enums.dart';
import '../../domain/entities/fish_parts.dart';
import '../../domain/entities/localized_text.dart';

/// Персистентное представление [RegionPresence].
final class RegionPresenceModel {
  const RegionPresenceModel({
    required this.name,
    this.code,
    this.abundance,
    this.isNative = true,
  });

  final int? code;
  final Map<String, String> name;
  final String? abundance;
  final bool isNative;

  factory RegionPresenceModel.fromJson(Map<String, dynamic> json) {
    final rawName = json['name'];
    final nameMap = switch (rawName) {
      Map<String, dynamic> m => {
        for (final e in m.entries)
          if (e.value is String) e.key: e.value as String,
      },
      String s when s.isNotEmpty => {'ru': s},
      _ => const <String, String>{},
    };

    return RegionPresenceModel(
      code: (json['code'] as num?)?.toInt(),
      name: nameMap,
      abundance: json['abundance'] as String?,
      isNative: json['native'] as bool? ?? json['is_native'] as bool? ?? true,
    );
  }

  factory RegionPresenceModel.fromDomain(RegionPresence entity) =>
      RegionPresenceModel(
        code: entity.code,
        name: entity.name.values,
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
    name: LocalizedText(name),
    abundance:
    decodeCodedEnum(Abundance.values, abundance) ?? Abundance.common,
    isNative: isNative,
  );
}
