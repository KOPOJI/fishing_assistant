/// Похожий вид — карточка блока «Similar species».
final class ConfusableSpecies {
  const ConfusableSpecies({
    required this.code,
    required this.ruName,
    this.differenceNote,
    this.imageUrl,
  });

  final String code;
  final String ruName;

  /// Чем отличается: «у судака клыки и два спинных плавника».
  final String? differenceNote;
  final String? imageUrl;
}