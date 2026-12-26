final class ScanResult {
  static const _unset = Object();

  final int? id;
  final String code;
  final String scientificName;
  final String? customUserLabel;
  final Map<String, String> labels;
  final DateTime createdAt;
  final String imagePath;
  final int? fishId;

  String get ruName =>
      (customUserLabel != null && customUserLabel!.trim().isNotEmpty)
      ? customUserLabel!
      : (labels['ru'] ?? code);

  String get enName =>
      (customUserLabel != null && customUserLabel!.trim().isNotEmpty)
      ? customUserLabel!
      : (labels['en'] ?? code);

  bool get isUnknown => fishId == null;

  const ScanResult({
    this.id,
    required this.code,
    required this.scientificName,
    required this.labels,
    required this.imagePath,
    required this.createdAt,
    this.fishId,
    this.customUserLabel,
  });

  factory ScanResult.unknown(
    String rawLabel,
    String imagePath, [
    DateTime? createdAt,
  ]) => ScanResult(
    code: rawLabel,
    scientificName: rawLabel,
    labels: {
      'ru': 'Неизвестный вид ($rawLabel)',
      'en': 'Unknown species ($rawLabel)',
    },
    imagePath: imagePath,
    createdAt: createdAt ?? DateTime.now(),
  );

  ScanResult copyWith({
    int? id,
    String? code,
    String? scientificName,
    Object? customUserLabel = _unset,
    Map<String, String>? labels,
    DateTime? createdAt,
    String? imagePath,
    Object? fishId = _unset,
  }) {
    return ScanResult(
      id: id ?? this.id,
      code: code ?? this.code,
      scientificName: scientificName ?? this.scientificName,
      customUserLabel: customUserLabel == _unset
          ? this.customUserLabel
          : customUserLabel as String?,
      labels: labels ?? this.labels,
      createdAt: createdAt ?? this.createdAt,
      imagePath: imagePath ?? this.imagePath,
      fishId: fishId == _unset ? this.fishId : fishId as int?,
    );
  }
}
