import 'fish_enums.dart';
import 'fish_parts.dart';
import 'value_ranges.dart';

/// Карточка вида для списков, пикера и результатов распознавания.
///
/// Отдельный тип, а не «Fish с незаполненными полями»: раньше список
/// отдавал ту же `Fish`, где три четверти полей молча равны null, и
/// отличить «данных нет» от «их не выбирали запросом» было нельзя.
final class FishSummary {
  const FishSummary({
    required this.id,
    required this.code,
    required this.scientificName,
    required this.names,
    this.family,
    this.waterSalinity = WaterSalinity.freshwater,
    this.dietType = DietType.peaceful,
    this.protectionLevel = ProtectionLevel.none,
    this.isProtected = false,
    this.referenceImageUrl,
    this.lengthCm = emptyIntRange,
    this.lengthWeight,
    this.popularity = 0,
  });

  final int id;
  final String code;
  final String scientificName;
  final FishNames names;
  final String? family;

  final WaterSalinity waterSalinity;
  final DietType dietType;
  final ProtectionLevel protectionLevel;
  final bool isProtected;

  final String? referenceImageUrl;
  final ValueRange<int> lengthCm;
  final LengthWeightModel? lengthWeight;
  final int popularity;

  String get ruName => names.label('ru', fallback: code);
  String get enName => names.label('en', fallback: code);

  /// Совпадение по любому из известных названий — для поиска в пикере.
  bool matches(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return true;
    if (code.toLowerCase().contains(q)) return true;
    if (scientificName.toLowerCase().contains(q)) return true;
    for (final label in names.labels.values) {
      if (label.toLowerCase().contains(q)) return true;
    }
    for (final list in names.aliases.values) {
      for (final alias in list) {
        if (alias.toLowerCase().contains(q)) return true;
      }
    }
    return false;
  }
}
