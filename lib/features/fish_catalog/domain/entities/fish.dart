import 'confusable_species.dart';
import 'fish_enums.dart';
import 'fish_parts.dart';

/// Полный профиль вида — экран детализации.
///
/// Поля сгруппированы по блокам макета: конструктор из семидесяти
/// именованных аргументов не читается и не расширяется, а частично
/// заполненный экземпляр невозможно отличить от полного.
final class Fish {
  const Fish({
    this.id,
    required this.code,
    required this.scientificName,
    required this.names,
    this.taxonomy = const FishTaxonomy(),
    this.waterSalinity = WaterSalinity.freshwater,
    this.dietType = DietType.peaceful,
    this.description = const FishDescription(),
    this.conservation = const FishConservation(),
    this.habitat = const FishHabitat(),
    this.range = const FishRange(),
    this.habits = const FishHabits(),
    this.spawning = const FishSpawning(),
    this.biology = const FishBiology(),
    this.angling = const FishAngling(),
    this.media = const FishMedia(),
    this.confusableWith = const [],
    this.lengthWeight,
    this.popularity = 0,
  });

  final int? id;

  /// Слаг вида, он же класс модели распознавания: `esox_lucius`.
  final String code;
  final String scientificName;

  final FishNames names;
  final FishTaxonomy taxonomy;
  final WaterSalinity waterSalinity;
  final DietType dietType;

  final FishDescription description;
  final FishConservation conservation;
  final FishHabitat habitat;
  final FishRange range;
  final FishHabits habits;
  final FishSpawning spawning;
  final FishBiology biology;
  final FishAngling angling;
  final FishMedia media;

  final List<ConfusableSpecies> confusableWith;
  final LengthWeightModel? lengthWeight;

  /// Вес сортировки в каталоге: щуку ищут чаще горчака.
  final int popularity;

  String get ruName => names.label('ru', fallback: code);
  String get enName => names.label('en', fallback: code);

  List<String> get confusableCodes =>
      confusableWith.map((e) => e.code).toList(growable: false);

  /// Оценка массы по длине. null — у вида нет коэффициентов.
  double? estimateWeightKg(double lengthCm) =>
      lengthWeight?.estimateWeightKg(lengthCm);
}