import '../../domain/entities/fish_parts.dart';
import '../../domain/entities/localized_text.dart';

final class ConfusableSpeciesModel {
  const ConfusableSpeciesModel({
    required this.code,
    this.labels = const {},
    this.difference = const {},
    this.image,
  });

  final String code;
  final Map<String, String> labels;
  final Map<String, String> difference;
  final String? image;

  factory ConfusableSpeciesModel.fromJson(Map<String, dynamic> json) {
    // Поддержка старого формата (ru_name) и нового (labels)
    final rawLabels = json['labels'];
    final labels = switch (rawLabels) {
      Map<String, dynamic> m => {
        for (final e in m.entries)
          if (e.value is String) e.key: e.value as String,
      },
      _ when json['ru_name'] is String => {'ru': json['ru_name'] as String},
      _ => const <String, String>{},
    };

    final rawDiff = json['difference'];
    final difference = switch (rawDiff) {
      Map<String, dynamic> m => {
        for (final e in m.entries)
          if (e.value is String) e.key: e.value as String,
      },
      String s when s.isNotEmpty => {'ru': s},
      _ => const <String, String>{},
    };

    return ConfusableSpeciesModel(
      code: json['code'] as String,
      labels: labels,
      difference: difference,
      image: json['image'] as String?,
    );
  }

  factory ConfusableSpeciesModel.fromDomain(ConfusableSpecies entity) =>
      ConfusableSpeciesModel(
        code: entity.code,
        labels: entity.names?.labels ?? const {},
        difference: entity.differenceNote?.values ?? const {},
        image: entity.imageUrl,
      );

  Map<String, dynamic> toJson() => {
    'code': code,
    if (labels.isNotEmpty) 'labels': labels,
    if (difference.isNotEmpty) 'difference': difference,
    if (image != null) 'image': image,
  };

  ConfusableSpecies toDomain() => ConfusableSpecies(
    code: code,
    names: labels.isEmpty ? null : FishNames(labels: labels),
    differenceNote: difference.isEmpty ? null : LocalizedText(difference),
    imageUrl: image,
  );
}
