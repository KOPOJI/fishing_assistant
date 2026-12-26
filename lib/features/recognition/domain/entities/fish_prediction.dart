import '../../../fish_catalog/domain/entities/scan_result.dart';

final class FishPrediction {
  final ScanResult candidate;
  final double confidence;

  const FishPrediction({required this.candidate, required this.confidence});
}
