import 'package:dart_mappable/dart_mappable.dart';
import '../../features/recognition/domain/entities/manifest.dart';

part 'manifest_dto.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
final class ManifestDto with ManifestDtoMappable {
  final String schemaVersion;
  final String modelFile;
  final String labelsFile;
  final int inputWidth;
  final int inputHeight;
  final int inputChannels;
  final String inputDtype;
  final List<double> inputValueRange;
  final String quantization;
  final List<String> classNames;
  final Map<String, String> labelsRu;
  final Map<String, double> recommendedThresholds;

  const ManifestDto({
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
    required this.labelsRu,
    required this.recommendedThresholds,
  });

  factory ManifestDto.fromJson(String json) => ManifestDtoMapper.fromJson(json);

  Manifest toEntity() {
    if (inputValueRange.length != 2) {
      throw const FormatException(
        'input_value_range должен содержать ровно 2 элемента',
      );
    }

    return Manifest(
      schemaVersion: schemaVersion,
      modelFile: modelFile,
      labelsFile: labelsFile,
      inputWidth: inputWidth,
      inputHeight: inputHeight,
      inputChannels: inputChannels,
      inputDtype: inputDtype,
      inputValueRange: (
        minValue: inputValueRange[0],
        maxValue: inputValueRange[1],
      ),
      quantization: quantization,
      classNames: classNames,
      labels: {'ru': labelsRu},
      recommendedThresholds: recommendedThresholds,
    );
  }
}
