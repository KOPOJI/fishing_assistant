// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'manifest_dto.dart';

class ManifestDtoMapper extends ClassMapperBase<ManifestDto> {
  ManifestDtoMapper._();

  static ManifestDtoMapper? _instance;
  static ManifestDtoMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = ManifestDtoMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'ManifestDto';

  static String _$schemaVersion(ManifestDto v) => v.schemaVersion;
  static const Field<ManifestDto, String> _f$schemaVersion = Field(
    'schemaVersion',
    _$schemaVersion,
    key: r'schema_version',
  );
  static String _$modelFile(ManifestDto v) => v.modelFile;
  static const Field<ManifestDto, String> _f$modelFile = Field(
    'modelFile',
    _$modelFile,
    key: r'model_file',
  );
  static String _$labelsFile(ManifestDto v) => v.labelsFile;
  static const Field<ManifestDto, String> _f$labelsFile = Field(
    'labelsFile',
    _$labelsFile,
    key: r'labels_file',
  );
  static int _$inputWidth(ManifestDto v) => v.inputWidth;
  static const Field<ManifestDto, int> _f$inputWidth = Field(
    'inputWidth',
    _$inputWidth,
    key: r'input_width',
  );
  static int _$inputHeight(ManifestDto v) => v.inputHeight;
  static const Field<ManifestDto, int> _f$inputHeight = Field(
    'inputHeight',
    _$inputHeight,
    key: r'input_height',
  );
  static int _$inputChannels(ManifestDto v) => v.inputChannels;
  static const Field<ManifestDto, int> _f$inputChannels = Field(
    'inputChannels',
    _$inputChannels,
    key: r'input_channels',
  );
  static String _$inputDtype(ManifestDto v) => v.inputDtype;
  static const Field<ManifestDto, String> _f$inputDtype = Field(
    'inputDtype',
    _$inputDtype,
    key: r'input_dtype',
  );
  static List<double> _$inputValueRange(ManifestDto v) => v.inputValueRange;
  static const Field<ManifestDto, List<double>> _f$inputValueRange = Field(
    'inputValueRange',
    _$inputValueRange,
    key: r'input_value_range',
  );
  static String _$quantization(ManifestDto v) => v.quantization;
  static const Field<ManifestDto, String> _f$quantization = Field(
    'quantization',
    _$quantization,
  );
  static List<String> _$classNames(ManifestDto v) => v.classNames;
  static const Field<ManifestDto, List<String>> _f$classNames = Field(
    'classNames',
    _$classNames,
    key: r'class_names',
  );
  static Map<String, String> _$labelsRu(ManifestDto v) => v.labelsRu;
  static const Field<ManifestDto, Map<String, String>> _f$labelsRu = Field(
    'labelsRu',
    _$labelsRu,
    key: r'labels_ru',
  );
  static Map<String, double> _$recommendedThresholds(ManifestDto v) =>
      v.recommendedThresholds;
  static const Field<ManifestDto, Map<String, double>>
  _f$recommendedThresholds = Field(
    'recommendedThresholds',
    _$recommendedThresholds,
    key: r'recommended_thresholds',
  );

  @override
  final MappableFields<ManifestDto> fields = const {
    #schemaVersion: _f$schemaVersion,
    #modelFile: _f$modelFile,
    #labelsFile: _f$labelsFile,
    #inputWidth: _f$inputWidth,
    #inputHeight: _f$inputHeight,
    #inputChannels: _f$inputChannels,
    #inputDtype: _f$inputDtype,
    #inputValueRange: _f$inputValueRange,
    #quantization: _f$quantization,
    #classNames: _f$classNames,
    #labelsRu: _f$labelsRu,
    #recommendedThresholds: _f$recommendedThresholds,
  };

  static ManifestDto _instantiate(DecodingData data) {
    return ManifestDto(
      schemaVersion: data.dec(_f$schemaVersion),
      modelFile: data.dec(_f$modelFile),
      labelsFile: data.dec(_f$labelsFile),
      inputWidth: data.dec(_f$inputWidth),
      inputHeight: data.dec(_f$inputHeight),
      inputChannels: data.dec(_f$inputChannels),
      inputDtype: data.dec(_f$inputDtype),
      inputValueRange: data.dec(_f$inputValueRange),
      quantization: data.dec(_f$quantization),
      classNames: data.dec(_f$classNames),
      labelsRu: data.dec(_f$labelsRu),
      recommendedThresholds: data.dec(_f$recommendedThresholds),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static ManifestDto fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<ManifestDto>(map);
  }

  static ManifestDto fromJson(String json) {
    return ensureInitialized().decodeJson<ManifestDto>(json);
  }
}

mixin ManifestDtoMappable {
  String toJson() {
    return ManifestDtoMapper.ensureInitialized().encodeJson<ManifestDto>(
      this as ManifestDto,
    );
  }

  Map<String, dynamic> toMap() {
    return ManifestDtoMapper.ensureInitialized().encodeMap<ManifestDto>(
      this as ManifestDto,
    );
  }

  ManifestDtoCopyWith<ManifestDto, ManifestDto, ManifestDto> get copyWith =>
      _ManifestDtoCopyWithImpl<ManifestDto, ManifestDto>(
        this as ManifestDto,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return ManifestDtoMapper.ensureInitialized().stringifyValue(
      this as ManifestDto,
    );
  }

  @override
  bool operator ==(Object other) {
    return ManifestDtoMapper.ensureInitialized().equalsValue(
      this as ManifestDto,
      other,
    );
  }

  @override
  int get hashCode {
    return ManifestDtoMapper.ensureInitialized().hashValue(this as ManifestDto);
  }
}

extension ManifestDtoValueCopy<$R, $Out>
    on ObjectCopyWith<$R, ManifestDto, $Out> {
  ManifestDtoCopyWith<$R, ManifestDto, $Out> get $asManifestDto =>
      $base.as((v, t, t2) => _ManifestDtoCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class ManifestDtoCopyWith<$R, $In extends ManifestDto, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  ListCopyWith<$R, double, ObjectCopyWith<$R, double, double>>
  get inputValueRange;
  ListCopyWith<$R, String, ObjectCopyWith<$R, String, String>> get classNames;
  MapCopyWith<$R, String, String, ObjectCopyWith<$R, String, String>>
  get labelsRu;
  MapCopyWith<$R, String, double, ObjectCopyWith<$R, double, double>>
  get recommendedThresholds;
  $R call({
    String? schemaVersion,
    String? modelFile,
    String? labelsFile,
    int? inputWidth,
    int? inputHeight,
    int? inputChannels,
    String? inputDtype,
    List<double>? inputValueRange,
    String? quantization,
    List<String>? classNames,
    Map<String, String>? labelsRu,
    Map<String, double>? recommendedThresholds,
  });
  ManifestDtoCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _ManifestDtoCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, ManifestDto, $Out>
    implements ManifestDtoCopyWith<$R, ManifestDto, $Out> {
  _ManifestDtoCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<ManifestDto> $mapper =
      ManifestDtoMapper.ensureInitialized();
  @override
  ListCopyWith<$R, double, ObjectCopyWith<$R, double, double>>
  get inputValueRange => ListCopyWith(
    $value.inputValueRange,
    (v, t) => ObjectCopyWith(v, $identity, t),
    (v) => call(inputValueRange: v),
  );
  @override
  ListCopyWith<$R, String, ObjectCopyWith<$R, String, String>> get classNames =>
      ListCopyWith(
        $value.classNames,
        (v, t) => ObjectCopyWith(v, $identity, t),
        (v) => call(classNames: v),
      );
  @override
  MapCopyWith<$R, String, String, ObjectCopyWith<$R, String, String>>
  get labelsRu => MapCopyWith(
    $value.labelsRu,
    (v, t) => ObjectCopyWith(v, $identity, t),
    (v) => call(labelsRu: v),
  );
  @override
  MapCopyWith<$R, String, double, ObjectCopyWith<$R, double, double>>
  get recommendedThresholds => MapCopyWith(
    $value.recommendedThresholds,
    (v, t) => ObjectCopyWith(v, $identity, t),
    (v) => call(recommendedThresholds: v),
  );
  @override
  $R call({
    String? schemaVersion,
    String? modelFile,
    String? labelsFile,
    int? inputWidth,
    int? inputHeight,
    int? inputChannels,
    String? inputDtype,
    List<double>? inputValueRange,
    String? quantization,
    List<String>? classNames,
    Map<String, String>? labelsRu,
    Map<String, double>? recommendedThresholds,
  }) => $apply(
    FieldCopyWithData({
      if (schemaVersion != null) #schemaVersion: schemaVersion,
      if (modelFile != null) #modelFile: modelFile,
      if (labelsFile != null) #labelsFile: labelsFile,
      if (inputWidth != null) #inputWidth: inputWidth,
      if (inputHeight != null) #inputHeight: inputHeight,
      if (inputChannels != null) #inputChannels: inputChannels,
      if (inputDtype != null) #inputDtype: inputDtype,
      if (inputValueRange != null) #inputValueRange: inputValueRange,
      if (quantization != null) #quantization: quantization,
      if (classNames != null) #classNames: classNames,
      if (labelsRu != null) #labelsRu: labelsRu,
      if (recommendedThresholds != null)
        #recommendedThresholds: recommendedThresholds,
    }),
  );
  @override
  ManifestDto $make(CopyWithData data) => ManifestDto(
    schemaVersion: data.get(#schemaVersion, or: $value.schemaVersion),
    modelFile: data.get(#modelFile, or: $value.modelFile),
    labelsFile: data.get(#labelsFile, or: $value.labelsFile),
    inputWidth: data.get(#inputWidth, or: $value.inputWidth),
    inputHeight: data.get(#inputHeight, or: $value.inputHeight),
    inputChannels: data.get(#inputChannels, or: $value.inputChannels),
    inputDtype: data.get(#inputDtype, or: $value.inputDtype),
    inputValueRange: data.get(#inputValueRange, or: $value.inputValueRange),
    quantization: data.get(#quantization, or: $value.quantization),
    classNames: data.get(#classNames, or: $value.classNames),
    labelsRu: data.get(#labelsRu, or: $value.labelsRu),
    recommendedThresholds: data.get(
      #recommendedThresholds,
      or: $value.recommendedThresholds,
    ),
  );

  @override
  ManifestDtoCopyWith<$R2, ManifestDto, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _ManifestDtoCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

