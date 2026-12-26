final class Manifest {
  final String schemaVersion;
  final String modelFile;
  final String labelsFile;
  final int inputWidth;
  final int inputHeight;
  final int inputChannels;
  final String inputDtype;
  final ({double minValue, double maxValue}) inputValueRange;
  final String quantization;
  final List<String> classNames;
  final Map<String, Map<String, String>> labels;
  final Map<String, double> recommendedThresholds;

  const Manifest({
    required this.schemaVersion,
    required this.modelFile,
    required this.labelsFile,
    required this.inputWidth,
    required this.inputHeight,
    required this.inputChannels,
    required this.inputDtype,
    required this.inputValueRange,
    required this.quantization,
    required this.classNames,
    required this.labels,
    required this.recommendedThresholds,
  });
}
