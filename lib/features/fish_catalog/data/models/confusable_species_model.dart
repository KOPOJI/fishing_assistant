import '../../domain/entities/confusable_species.dart';

final class ConfusableSpeciesModel {
  const ConfusableSpeciesModel({
    required this.code,
    required this.ruName,
    this.difference,
    this.image,
  });

  final String code;
  final String ruName;
  final String? difference;
  final String? image;

  factory ConfusableSpeciesModel.fromJson(Map<String, dynamic> json) =>
      ConfusableSpeciesModel(
        code: json['code'] as String,
        ruName: json['ru_name'] as String,
        difference: json['difference'] as String?,
        image: json['image'] as String?,
      );

  factory ConfusableSpeciesModel.fromDomain(ConfusableSpecies entity) =>
      ConfusableSpeciesModel(
        code: entity.code,
        ruName: entity.ruName,
        difference: entity.differenceNote,
        image: entity.imageUrl,
      );

  Map<String, dynamic> toJson() => {
    'code': code,
    'ru_name': ruName,
    if (difference != null) 'difference': difference,
    if (image != null) 'image': image,
  };

  ConfusableSpecies toDomain() => ConfusableSpecies(
    code: code,
    ruName: ruName,
    differenceNote: difference,
    imageUrl: image,
  );
}
