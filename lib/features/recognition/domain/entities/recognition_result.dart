import 'fish_prediction.dart';

final class RecognitionResult {
  final int? id;
  final FishPrediction bestMatch;
  final List<FishPrediction> alternatives;
  final bool isFishDetected;
  final String? imagePath;

  const RecognitionResult({
    this.id,
    required this.bestMatch,
    required this.alternatives,
    required this.isFishDetected,
    this.imagePath,
  });

  RecognitionResult copyWith({
    int? id,
    bool? isFishDetected,
    String? imagePath,
    FishPrediction? bestMatch,
    List<FishPrediction>? alternatives,
  }) => RecognitionResult(
    id: id ?? this.id,
    bestMatch: bestMatch ?? this.bestMatch,
    alternatives: alternatives ?? this.alternatives,
    isFishDetected: isFishDetected ?? this.isFishDetected,
    imagePath: imagePath ?? this.imagePath,
  );
}
