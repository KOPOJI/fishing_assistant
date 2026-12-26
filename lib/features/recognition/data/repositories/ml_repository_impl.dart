import 'dart:async';
import 'dart:io' show Directory, File, FileSystemException, Platform;
import 'dart:isolate';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' show Rect;

import 'package:fishing_assistant/core/constants/general.dart';
import 'package:fishing_assistant/core/error/failures.dart';
import 'package:google_mlkit_object_detection/google_mlkit_object_detection.dart';
import 'package:image/image.dart' as img;
import 'package:path/path.dart' as path;
import 'package:tflite_flutter/tflite_flutter.dart';

import '../../domain/entities/label_prediction.dart';
import '../../domain/entities/manifest.dart';
import '../../domain/repositories/ml_repository.dart';

/// Результат "ворот" (gate) ML Kit ObjectDetector перед классификатором.
enum GateStatus {
  /// Найден объект категории Food — почти наверняка рыба/еда.
  confirmed,

  /// Объект не найден либо категория неизвестна — обычный режим.
  neutral,

  /// Явный бытовой мусор (одежда, мебель, интерьер) — требуем очень
  /// высокую уверенность классификатора, но предсказания всё равно отдаём.
  suspicious,
}

/// Что делать, когда пригодного бокса нет.
enum CropFallbackMode {
  /// Центральный квадрат доли `fallbackFraction`. Повторяет
  /// `centered_square()` из fishcrop.
  centerSquare,

  /// Весь кадр целиком, без вырезания.
  ///
  /// Для изображений, которые уже обрезаны: ручной кроп пользователя
  /// либо файлы из обучающего набора при проверке паритета. Повторное
  /// вырезание центра дало бы вход, которого модель не видела.
  fullFrame,
}

/// Прямоугольник кропа в пикселях исходника.
final class CropRect {
  const CropRect({
    required this.x,
    required this.y,
    required this.width,
    required this.height,
    required this.usedBox,
  });

  final int x;
  final int y;
  final int width;
  final int height;

  /// Кроп построен по боксу детектора, а не по запасному правилу.
  final bool usedBox;

  @override
  String toString() => '${width}x$height@$x,$y${usedBox ? '' : ' (fallback)'}';
}

/// Геометрия подготовки кадра. Значения обязаны совпадать с параметрами
/// прогона `fishcrop`, которым собиралась обучающая выборка: модель видела
/// именно такие кропы, и любое расхождение здесь — систематический сдвиг
/// распределения, который не лечится ни порогами, ни дообучением головы.
final class CropGeometryConfig {
  const CropGeometryConfig({
    this.expandMargin = 0.08,
    this.maxCropAspect = 2.0,
    this.minBoxAreaRatio = 0.008,
    this.maxBoxAreaRatio = 0.97,
    this.fallbackFraction = 0.85,
    this.minCropSidePx = 160,
    this.trainCropLongSidePx = 448,
  });

  /// Запас вокруг бокса с КАЖДОЙ стороны (fishcrop `--margin`).
  final double expandMargin;

  /// Предельная вытянутость кропа в пикселях (fishcrop `--max-crop-aspect`).
  final double maxCropAspect;

  /// Минимальная доля площади кадра (fishcrop `--min-area`).
  final double minBoxAreaRatio;

  /// Максимальная доля площади (fishcrop `--max-area`).
  final double maxBoxAreaRatio;

  /// Доля короткой стороны для центрального кропа, когда бокса нет.
  final double fallbackFraction;

  /// Кропы мельче этого размера удалялись из обучающей выборки.
  final int minCropSidePx;

  /// Длинная сторона, до которой `PillowCropWriter` сохранял кропы
  /// (fishcrop `--output-size`).
  ///
  /// Через эту ступень прошли ВСЕ обучающие кадры: сначала LANCZOS до
  /// 448, затем билинейно до 224. Пропуск промежуточного шага оставляет
  /// на чешуе алиасинг, которого в обучении не было, — и это ровно та
  /// текстура, по которой различаются близкие виды.
  final int trainCropLongSidePx;
}

/// Геометрия кропа, повторяющая `expanded()` + `normalize_shape()` из
/// fishcrop.
///
/// Выделена из воркера, поскольку это чистая арифметика: её нужно
/// проверять unit-тестами против эталона `crop_golden.json`, а не через
/// полный инференс, где расхождение геометрии неотличимо от ошибки модели.
final class CropGeometry {
  const CropGeometry([this.config = const CropGeometryConfig()]);

  final CropGeometryConfig config;

  /// Защита от мусорных боксов: вырожденные, не бьющиеся с размерами
  /// кадра и те, кроп по которым выпадает из распределения обучающей
  /// выборки.
  bool isBoxUsable(Rect box, int imageWidth, int imageHeight) {
    if (box.width < 2 || box.height < 2) return false;

    final frameArea = imageWidth * imageHeight;
    final area = box.width * box.height;
    if (area < frameArea * config.minBoxAreaRatio) return false;
    if (area > frameArea * config.maxBoxAreaRatio) return false;

    // Рассинхрон EXIF между ML Kit и декодером проявляется как бокс,
    // который не влезает в кадр, но идеально влезает в транспонированный.
    if (box.width > imageWidth * 1.05) return false;
    if (box.height > imageHeight * 1.05) return false;
    if (box.left > imageWidth || box.top > imageHeight) return false;
    if (box.left + box.width < 0 || box.top + box.height < 0) return false;

    final shorter = math.min(box.width, box.height);
    if (math.min(imageWidth, imageHeight) >= config.minCropSidePx &&
        shorter < config.minCropSidePx * 0.5) {
      return false;
    }

    return true;
  }

  CropRect resolve({
    required Rect? box,
    required int imageWidth,
    required int imageHeight,
    CropFallbackMode fallbackMode = CropFallbackMode.centerSquare,
  }) {
    if (box != null && isBoxUsable(box, imageWidth, imageHeight)) {
      // expanded(): запас с КАЖДОЙ стороны, обрезанный границей кадра.
      //
      // Обрезка принципиальна: у бокса, прижатого к краю, расширение
      // выходит асимметричным, и длинная сторона получается короче, чем
      // при симметричном росте. Именно от неё считается, насколько
      // дотягивать короткую ось.
      final padX = box.width * config.expandMargin;
      final padY = box.height * config.expandMargin;
      final left = math.max(0.0, box.left - padX);
      final top = math.max(0.0, box.top - padY);
      final right = math.min(imageWidth.toDouble(), box.right + padX);
      final bottom = math.min(imageHeight.toDouble(), box.bottom + padY);

      var cropW = right - left;
      var cropH = bottom - top;

      // normalize_shape(): короткая ось дотягивается ровно настолько,
      // чтобы уложиться в предельную вытянутость, и ни пикселем больше.
      final longer = math.max(cropW, cropH);
      final shorter = math.min(cropW, cropH);
      final targetShorter = math.max(shorter, longer / config.maxCropAspect);
      if (cropW >= cropH) {
        cropH = targetShorter;
      } else {
        cropW = targetShorter;
      }

      // Размер ограничивается кадром ДО позиционирования: независимый
      // clamp координат нарушил бы заданную форму.
      final width = cropW.round().clamp(2, imageWidth);
      final height = cropH.round().clamp(2, imageHeight);

      // Центр берётся у РАСШИРЕННОЙ области: обрезка границей смещает
      // его, и старый центр увёл бы кроп в сторону.
      final centerX = (left + right) / 2.0;
      final centerY = (top + bottom) / 2.0;
      final x = (centerX - width / 2.0).round().clamp(0, imageWidth - width);
      final y = (centerY - height / 2.0).round().clamp(0, imageHeight - height);

      return CropRect(x: x, y: y, width: width, height: height, usedBox: true);
    }

    if (fallbackMode == CropFallbackMode.fullFrame) {
      return CropRect(
        x: 0,
        y: 0,
        width: imageWidth,
        height: imageHeight,
        usedBox: false,
      );
    }

    // centered_square(fallbackFraction): квадрат по короткой стороне.
    final shortSide = math.min(imageWidth, imageHeight);
    final side =
    (shortSide * config.fallbackFraction).round().clamp(2, shortSide);
    return CropRect(
      x: (imageWidth - side) ~/ 2,
      y: (imageHeight - side) ~/ 2,
      width: side,
      height: side,
      usedBox: false,
    );
  }
}

// =======================================================================
// Таксономия: различение «путаницы внутри родни» и «размазанного шума».
// =======================================================================

/// Семейство по роду (первое слово латинского бинома).
///
/// Нужно не для биологии, а для различения двух ситуаций с ОДИНАКОВОЙ
/// суммой top-2: «модель уверена в карповой рыбе, но путает вид»
/// (голавль/лещ/плотва — реальная трудность, кадр засчитываем) и
/// «масса расползлась между неродственными классами» (щука/окунь/сом —
/// признак того, что на входе вообще не рыба).
const Map<String, String> _familyByGenus = {
  'rutilus': 'cyprinidae',
  'abramis': 'cyprinidae',
  'blicca': 'cyprinidae',
  'squalius': 'cyprinidae',
  'leuciscus': 'cyprinidae',
  'scardinius': 'cyprinidae',
  'alburnus': 'cyprinidae',
  'aspius': 'cyprinidae',
  'vimba': 'cyprinidae',
  'cyprinus': 'cyprinidae',
  'carassius': 'cyprinidae',
  'tinca': 'cyprinidae',
  'gobio': 'cyprinidae',
  'perca': 'percidae',
  'sander': 'percidae',
  'gymnocephalus': 'percidae',
  'esox': 'esocidae',
  'silurus': 'siluridae',
  'lota': 'lotidae',
  'salmo': 'salmonidae',
  'oncorhynchus': 'salmonidae',
  'salvelinus': 'salmonidae',
  'thymallus': 'salmonidae',
  'coregonus': 'salmonidae',
  'anguilla': 'anguillidae',
  'acipenser': 'acipenseridae',
};

/// Неизвестный род образует отдельную группу: родство не подтверждено,
/// значит послабление не выдаём.
String _familyOf(String code) {
  final genus = code.split('_').first.toLowerCase();
  return _familyByGenus[genus] ?? 'unknown:$genus';
}

/// Пороги принятия решения «это рыба».
///
/// Основное правило — порог по top-1. Суммы top-2/top-3 образуют НЕ
/// альтернативный вход, а узкое исключение: они срабатывают только
/// вместе со сниженным (но не нулевым) top-1 и только когда верхние
/// классы принадлежат одному семейству.
final class DecisionThresholds {
  const DecisionThresholds({
    this.confirmedTop1 = 0.30,
    this.confirmedRescueTop1 = 0.20,
    this.confirmedPairSum = 0.50,
    this.confirmedTripleSum = 0.65,
    this.neutralTop1 = 0.48,
    this.neutralRescueTop1 = 0.25,
    this.neutralPairSum = 0.60,
    this.neutralTripleSum = 0.78,
    this.suspiciousTop1 = 0.70,
    this.suspiciousPairSum = 0.80,
    this.uniformFactor = 2.0,
  });

  /// Сборка из `manifest.json → recommended_thresholds`.
  ///
  /// Читается ТОЛЬКО `reject_threshold` — единственное поле, снятое с
  /// реального распределения max-softmax на тесте. Уровни
  /// `threshold_45/55/70` — это точки, в которых замерено покрытие:
  /// они равны 0.45/0.55/0.70 у любой модели, и код, читавший их,
  /// зашивал три константы, лишь выглядевшие калибровкой.
  ///
  /// [recallBias] — единственная ручка для сдвига всей калибровки.
  /// Порог снят под точность 90%, то есть оптимизирован под precision;
  /// продуктовое требование смещено в сторону полноты. Сдвиг применяется
  /// здесь, а не правкой самого порога, чтобы после переобучения он не
  /// потерялся, и НЕ применяется к строгому уровню: `suspicious` —
  /// единственный режим, где ложное срабатывание обходится дорого.
  factory DecisionThresholds.fromMap(
      Map<String, double> values, {
        double recallBias = 0.05,
        void Function(String message)? logger,
      }) {
    final calibrated = values['reject_threshold'];
    if (calibrated == null) {
      logger?.call(
        'manifest.recommended_thresholds без reject_threshold — '
            'калибровка не применена, пороги взяты по умолчанию. '
            'Перезапусти fishtrain export.',
      );
    }

    final normal = math.max(0.20, (calibrated ?? 0.55) - recallBias);

    return DecisionThresholds(
      // Подтверждённая сцена: ошибка здесь почти всегда путаница между
      // близкими видами, а не «не рыба».
      confirmedTop1: math.max(0.15, normal - 0.10),
      confirmedRescueTop1: math.max(0.12, normal - 0.22),
      neutralTop1: normal,
      neutralRescueTop1: math.max(0.15, normal - 0.20),
      suspiciousTop1: math.min(0.95, normal + 0.20),
    );
  }

  /// Порог основного правила: одного top-1 достаточно.
  final double confirmedTop1;

  /// Нижняя граница для послабления по сумме. Не ноль: распределение,
  /// где максимум ниже этой величины, концентрированным не является.
  final double confirmedRescueTop1;
  final double confirmedPairSum;
  final double confirmedTripleSum;

  final double neutralTop1;
  final double neutralRescueTop1;
  final double neutralPairSum;
  final double neutralTripleSum;

  /// В подозрительном режиме послаблений нет: оба условия обязательны.
  final double suspiciousTop1;
  final double suspiciousPairSum;

  /// Нижняя граница в единицах равномерного распределения
  /// (`uniformFactor / numClasses`).
  final double uniformFactor;
}

/// Верхушка распределения в готовом для решения виде.
final class _TopStats {
  _TopStats(List<LabelPrediction> predictions, this.numClasses)
      : topCode = predictions.isNotEmpty ? predictions[0].code : '',
        top1 = predictions.isNotEmpty ? predictions[0].confidence : 0.0,
        top2 = predictions.length > 1 ? predictions[1].confidence : 0.0,
        top3 = predictions.length > 2 ? predictions[2].confidence : 0.0,
        families = [for (final p in predictions.take(3)) _familyOf(p.code)];

  /// Код победившего класса. Нужен, чтобы отличить отказ модели
  /// (класс-отказник на первом месте) от низкой уверенности.
  final String topCode;

  final double top1;
  final double top2;
  final double top3;
  final int numClasses;

  /// Семейства первых трёх классов — в том же порядке.
  final List<String> families;

  double get pairSum => top1 + top2;

  double get tripleSum => top1 + top2 + top3;

  /// Первые [count] классов принадлежат одному известному семейству.
  bool sameFamily(int count) {
    if (count < 2 || families.length < count) return false;
    final first = families.first;
    if (first.startsWith('unknown:')) return false;
    for (var i = 1; i < count; i++) {
      if (families[i] != first) return false;
    }
    return true;
  }
}

final class MlRepositoryImpl implements MlRepository {
  MlRepositoryImpl({
    this._geometry = const CropGeometryConfig(),
    DecisionThresholds? thresholds,
    this._fallbackMode = CropFallbackMode.centerSquare,
    this._flipTta = false,
    this._compareCropVariants = true,
    bool? useObjectDetector,
    void Function(String message)? logger,
    this._debugSink,
  })  : _thresholdsOverride = thresholds,
        _useObjectDetector = useObjectDetector ?? _objectDetectorSupported,
        _log = logger;

  /// Конфигурация для сверки с `expected.json` из `export_parity_set.py`.
  ///
  /// Детектор выключен, кадр подаётся целиком, TTA отключён, вторая
  /// версия кропа не считается. Любое отклонение от этих четырёх
  /// параметров делает сравнение с Keras бессмысленным: файлы эталона
  /// УЖЕ обрезаны, и повторный кроп дал бы вход, которого модель
  /// не видела.
  factory MlRepositoryImpl.parity({
    void Function(String message)? logger,
    void Function(Map<String, Object?> record)? debugSink,
  }) =>
      MlRepositoryImpl(
        useObjectDetector: false,
        fallbackMode: CropFallbackMode.fullFrame,
        flipTta: false,
        compareCropVariants: false,
        logger: logger,
        debugSink: debugSink,
      );

  final CropGeometryConfig _geometry;

  /// Явно заданные пороги. Нужны только тестам: в обычной работе
  /// калибровка берётся из манифеста загруженной модели.
  final DecisionThresholds? _thresholdsOverride;

  /// Действующие пороги. Пересобираются при каждой инициализации, потому
  /// что принадлежат конкретной модели.
  DecisionThresholds _thresholds = const DecisionThresholds();
  final CropFallbackMode _fallbackMode;

  /// Усреднение предсказаний с горизонтально отражённым кропом.
  ///
  /// По умолчанию ВЫКЛЮЧЕНО: обучение шло с RandomFlip("horizontal"),
  /// то есть модель инвариантна к отражению по построению, а усреднение
  /// двух softmax дополнительно сглаживает пик и роняет top-1 под
  /// порогом. Включать только если `tools/measure_tta.py` показал
  /// выигрыш.
  final bool _flipTta;

  /// Считать ли второй вариант кропа (запасное правило) для сравнения.
  final bool _compareCropVariants;

  final bool _useObjectDetector;
  final void Function(String message)? _log;
  final void Function(Map<String, Object?> record)? _debugSink;

  /// ML Kit собран только для Android и iOS.
  static bool get _objectDetectorSupported =>
      Platform.isAndroid || Platform.isIOS;

  static const double _foodConfidence = 0.40;
  static const double _garbageConfidence = 0.75;
  static const Set<String> _foodCategories = {'food'};
  static const Set<String> _rejectedCategories = {
    'home good',
    'fashion good',
    'places',
  };

  /// Предел на один прогон изолята.
  static const Duration _inferenceTimeout = Duration(seconds: 30);

  Interpreter? _interpreter;
  Manifest? _manifest;
  ObjectDetector? _objectDetector;
  _MlWorker? _worker;
  bool _hasNegativeClass = false;

  Future<Result<void>>? _initFuture;
  Future<void> _queue = Future<void>.value();
  int _tempCounter = 0;

  static int get _recommendedThreads {
    final cores = Platform.numberOfProcessors;
    if (cores <= 2) return 1;
    return math.min(4, cores ~/ 2);
  }

  // ======================= lifecycle =======================

  @override
  Future<Result<void>> initialize(
      Manifest manifest, {
        String baseDir = 'assets/models',
      }) {
    // Сравнивается весь контракт, а не только имя файла: переобучение
    // меняет порядок классов и размер входа при том же имени модели.
    final current = _manifest;
    if (_initFuture != null &&
        current != null &&
        !_sameContract(current, manifest)) {
      _initFuture = null;
    }

    final existing = _initFuture;
    if (existing != null) return existing;

    final future = _doInitialize(manifest, baseDir).then((result) {
      if (result is FailureResult) _initFuture = null;
      return result;
    });
    _initFuture = future;
    return future;
  }

  static bool _sameContract(Manifest a, Manifest b) {
    if (a.modelFile != b.modelFile) return false;
    if (a.inputWidth != b.inputWidth) return false;
    if (a.inputHeight != b.inputHeight) return false;
    if (a.inputChannels != b.inputChannels) return false;
    if (a.classNames.length != b.classNames.length) return false;
    for (var i = 0; i < a.classNames.length; i++) {
      if (a.classNames[i] != b.classNames[i]) return false;
    }
    return true;
  }

  Future<Result<void>> _doInitialize(Manifest manifest, String baseDir) async {
    await dispose();

    Interpreter? interpreter;
    try {
      final modelAssetPath = path.posix.join(baseDir, manifest.modelFile);

      try {
        interpreter = await Interpreter.fromAsset(
          modelAssetPath,
          options: InterpreterOptions()..threads = _recommendedThreads,
        );
      } catch (e) {
        return FailureResult(
          ModelFailure('Cannot load the model with path=$modelAssetPath: $e'),
        );
      }

      final contractError = _validateModelContract(interpreter, manifest);
      if (contractError != null) {
        interpreter.close();
        return FailureResult(ModelFailure(contractError));
      }

      final _MlWorker worker;
      try {
        worker = await _MlWorker.spawn(interpreter.address);
      } catch (e) {
        interpreter.close();
        return FailureResult(
          ModelFailure('Cannot spawn inference isolate: $e'),
        );
      }

      if (_useObjectDetector) {
        _objectDetector = ObjectDetector(
          options: ObjectDetectorOptions(
            mode: DetectionMode.single,
            classifyObjects: true,
            multipleObjects: true,
          ),
        );
      } else {
        _log?.call(
          'ObjectDetector отключён на ${Platform.operatingSystem}: '
              'кроп пойдёт по запасному правилу',
        );
      }

      _hasNegativeClass = manifest.classNames.contains(negativeClass);
      if (!_hasNegativeClass) {
        _log?.call(
          'В модели нет класса "$negativeClass": отказать на чужой сцене '
              'она не может в принципе, решение опирается только на пороги',
        );
      }

      _thresholds = _thresholdsOverride ??
          DecisionThresholds.fromMap(
            manifest.recommendedThresholds,
            logger: _log,
          );

      _manifest = manifest;
      _interpreter = interpreter;
      _worker = worker;

      return const SuccessResult(null);
    } catch (e) {
      interpreter?.close();
      return FailureResult(ModelFailure('Unknown initialize ML error: $e'));
    }
  }

  String? _validateModelContract(Interpreter interpreter, Manifest manifest) {
    final inputTensor = interpreter.getInputTensor(0);
    final outputTensor = interpreter.getOutputTensor(0);

    if (inputTensor.type != TensorType.float32) {
      return 'Неподдерживаемый тип входного тензора: '
          '${inputTensor.type}, ожидался float32';
    }
    if (outputTensor.type != TensorType.float32) {
      return 'Неподдерживаемый тип выходного тензора: '
          '${outputTensor.type}, ожидался float32';
    }
    if (manifest.inputChannels != 3) {
      return 'Препроцессор поддерживает только 3 канала (RGB), '
          'в манифесте: ${manifest.inputChannels}';
    }

    final inputShape = inputTensor.shape;
    if (inputShape.length != 4 ||
        inputShape[0] != 1 ||
        inputShape[1] != manifest.inputHeight ||
        inputShape[2] != manifest.inputWidth ||
        inputShape[3] != manifest.inputChannels) {
      return 'Несовпадение входного тензора: модель ждёт $inputShape, '
          'а в манифесте [1, ${manifest.inputHeight}, '
          '${manifest.inputWidth}, ${manifest.inputChannels}]';
    }

    final outputShape = outputTensor.shape;
    if (outputShape.length != 2 ||
        outputShape[0] != 1 ||
        outputShape[1] != manifest.classNames.length) {
      return 'Несовпадение выходного тензора: модель отдаёт $outputShape, '
          'а в манифесте ${manifest.classNames.length} классов';
    }

    return null;
  }

  @override
  Future<void> dispose() async {
    await _runExclusive(() async {
      // Каждый ресурс освобождается независимо: ML Kit на платформе без
      // поддержки бросает MissingPluginException, и общий try-блок
      // пропустил бы закрытие интерпретатора — молчаливая утечка
      // нативной памяти.
      await _closeQuietly('worker', () => _worker?.close());
      await _closeQuietly('objectDetector', () => _objectDetector?.close());
      await _closeQuietly('interpreter', () async => _interpreter?.close());

      _worker = null;
      _objectDetector = null;
      _interpreter = null;
      _manifest = null;
      _initFuture = null;
      _hasNegativeClass = false;
    });
  }

  Future<void> _closeQuietly(
      String name,
      Future<void>? Function() action,
      ) async {
    try {
      await action();
    } catch (e) {
      _log?.call('Освобождение $name завершилось ошибкой (игнорируется): $e');
    }
  }

  // ======================= public API =======================

  @override
  Future<Result<(bool isFish, List<LabelPrediction> predictions)>>
  predictFromPath(String filePath) {
    return _runExclusive(() => _predict(filePath));
  }

  @override
  Future<Result<(bool isFish, List<LabelPrediction> predictions)>>
  predictFromBytes(Uint8List imageBytes) async {
    if (imageBytes.isEmpty) {
      return const FailureResult(
        ImageFailure('Пустой массив байт изображения'),
      );
    }

    // ML Kit не умеет принимать сжатые байты (только NV21/BGRA),
    // поэтому для детектора нужен временный файл.
    final tempFile = File(
      path.join(
        Directory.systemTemp.path,
        'fish_ml_${DateTime.now().microsecondsSinceEpoch}_${_tempCounter++}.img',
      ),
    );

    try {
      await tempFile.writeAsBytes(imageBytes, flush: true);
      return await predictFromPath(tempFile.path);
    } on FileSystemException catch (e) {
      return FailureResult(
        ImageFailure('Не удалось сохранить временный файл: ${e.message}'),
      );
    } finally {
      try {
        if (tempFile.existsSync()) tempFile.deleteSync();
      } catch (_) {
        /* ignore */
      }
    }
  }

  // ======================= internals =======================

  /// Все обращения к нативному интерпретатору строго последовательны.
  Future<T> _runExclusive<T>(Future<T> Function() action) async {
    final completer = Completer<void>();
    final previous = _queue;
    _queue = completer.future;
    await previous;
    try {
      return await action();
    } finally {
      completer.complete();
    }
  }

  Future<Result<(bool isFish, List<LabelPrediction> predictions)>> _predict(
      String filePath,
      ) async {
    final manifest = _manifest;
    final worker = _worker;
    if (manifest == null || worker == null) {
      return const FailureResult(
        ModelFailure('The model was not initialized yet'),
      );
    }

    if (!File(filePath).existsSync()) {
      return FailureResult(
        ImageFailure('Файл изображения не найден: $filePath'),
      );
    }

    final (status, box) = await _runGate(filePath);

    final _InferenceOutcome outcome;
    try {
      outcome = await worker.run(
        _InferenceCommand(
          filePath: filePath,
          width: manifest.inputWidth,
          height: manifest.inputHeight,
          channels: manifest.inputChannels,
          numClasses: manifest.classNames.length,
          minValue: manifest.inputValueRange.minValue,
          maxValue: manifest.inputValueRange.maxValue,
          hasBox: box != null,
          boxLeft: box?.left ?? 0,
          boxTop: box?.top ?? 0,
          boxWidth: box?.width ?? 0,
          boxHeight: box?.height ?? 0,
          expandMargin: _geometry.expandMargin,
          maxCropAspect: _geometry.maxCropAspect,
          minBoxAreaRatio: _geometry.minBoxAreaRatio,
          maxBoxAreaRatio: _geometry.maxBoxAreaRatio,
          fallbackFraction: _geometry.fallbackFraction,
          minCropSidePx: _geometry.minCropSidePx,
          trainCropLongSidePx: _geometry.trainCropLongSidePx,
          fullFrameFallback: _fallbackMode == CropFallbackMode.fullFrame,
          flipTta: _flipTta,
          compareWithFallbackCrop: _compareCropVariants,
        ),
        timeout: _inferenceTimeout,
      );
    } catch (e) {
      return FailureResult(InferenceFailure('Recognition error: $e'));
    }

    if (outcome.imageError != null) {
      return FailureResult(ImageFailure(outcome.imageError!));
    }
    final variants = outcome.variants;
    if (variants == null || variants.isEmpty) {
      return FailureResult(
        InferenceFailure(outcome.inferenceError ?? 'Recognition error'),
      );
    }

    // Из вариантов кропа выбирается тот, в котором модель увереннее.
    // ML Kit отдаёт бокс любого крупного объекта, а обучение шло по
    // боксам детектора рыбы: на кадре «рыба в руках» бокс приходится на
    // человека. Отличить такой случай заранее нельзя, поэтому считаются
    // оба кропа, и низкий максимум на боксовом варианте сам сообщает,
    // что бокс был не о том.
    var bestIndex = 0;
    var bestPeak = -1.0;
    for (var v = 0; v < variants.length; v++) {
      final peak = variants[v].reduce(math.max);
      if (peak > bestPeak) {
        bestPeak = peak;
        bestIndex = v;
      }
    }
    final probs = variants[bestIndex];

    if (probs.length != manifest.classNames.length) {
      return const FailureResult(
        InferenceFailure('Размер выхода модели не совпадает с манифестом'),
      );
    }

    // Страховка: приводим распределение к сумме 1. Усреднение двух
    // softmax-выходов сумму сохраняет, но квантование вносит погрешность
    // в последнем знаке.
    var sum = 0.0;
    for (final p in probs) {
      sum += p;
    }
    final k = (sum > 0) ? 1.0 / sum : 1.0;

    final predictions = <LabelPrediction>[
      for (var i = 0; i < probs.length; i++)
        LabelPrediction(code: manifest.classNames[i], confidence: probs[i] * k),
    ]..sort((a, b) => b.confidence.compareTo(a.confidence));

    final stats = _TopStats(predictions, manifest.classNames.length);
    final isFish = _isFish(status, stats);

    final usedCrop = outcome.cropDescriptions != null &&
        bestIndex < outcome.cropDescriptions!.length
        ? outcome.cropDescriptions![bestIndex]
        : '?';

    // Четыре числа, семейства и обе геометрии — ровно то, по чему потом
    // двигают пороги. Без них в логе остаётся только итоговый bool.
    _log?.call(
      'decision: gate=${status.name} crop=$usedCrop '
          'variants=${outcome.cropDescriptions?.join(" | ")} '
          'peaks=${variants.map((v) => v.reduce(math.max).toStringAsFixed(3)).join("/")} '
          'isFish=$isFish code=${stats.topCode} '
          'top1=${stats.top1.toStringAsFixed(3)} '
          'pair=${stats.pairSum.toStringAsFixed(3)} '
          'triple=${stats.tripleSum.toStringAsFixed(3)} '
          'fam=${stats.families.join("/")}',
    );

    // Строковый лог читает человек, JSONL — джойнится с _crops.jsonl и
    // test_predictions.csv. Без второго разбор полевых ошибок сводится
    // к пересказу скриншотов.
    _debugSink?.call({
      'file': path.basename(filePath),
      'gate': status.name,
      'crops': outcome.cropDescriptions,
      'crop_used': usedCrop,
      'variant_peaks': [
        for (final v in variants)
          double.parse(v.reduce(math.max).toStringAsFixed(4)),
      ],
      'is_fish': isFish,
      'top3': [
        for (final p in predictions.take(3))
          {
            'code': p.code,
            'confidence': double.parse(p.confidence.toStringAsFixed(4)),
          },
      ],
      'thresholds': {
        'confirmed_top1': _thresholds.confirmedTop1,
        'neutral_top1': _thresholds.neutralTop1,
        'suspicious_top1': _thresholds.suspiciousTop1,
      },
    });

    return SuccessResult((isFish, predictions));
  }

  /// Правила принятия решения «это рыба» с учётом доверия к сцене.
  bool _isFish(GateStatus status, _TopStats stats) {
    final t = _thresholds;

    // Явный отказ модели сильнее любого порога: класс-отказник обучен на
    // тех самых сценах, где приложение ошибалось, и его победа означает
    // «рыбы в кадре нет», а не «уверенности не хватило».
    if (_hasNegativeClass && stats.topCode == negativeClass) {
      return false;
    }

    // Плоское распределение не является «рыбой» ни при каком пороге.
    if (stats.top1 < t.uniformFactor / math.max(1, stats.numClasses)) {
      return false;
    }

    // Послабление по сумме действует, только если масса размазана между
    // роднёй: это признак трудного вида, а не чужого объекта в кадре.
    // Сниженный порог по top-1 остаётся обязательным — иначе правило
    // превращается в альтернативный вход и подменяет собой основное.
    bool rescue(double rescueTop1, double pairLevel, double tripleLevel) {
      if (stats.top1 < rescueTop1) return false;
      if (stats.pairSum >= pairLevel && stats.sameFamily(2)) return true;
      if (stats.tripleSum >= tripleLevel && stats.sameFamily(3)) return true;
      return false;
    }

    return switch (status) {
    // Детектор подтвердил Food: ошибка здесь почти всегда путаница
    // между близкими видами, а не «не рыба».
      GateStatus.confirmed => stats.top1 >= t.confirmedTop1 ||
          rescue(
            t.confirmedRescueTop1,
            t.confirmedPairSum,
            t.confirmedTripleSum,
          ),

    // Объекта нет / категория неизвестна — основной рабочий режим.
      GateStatus.neutral => stats.top1 >= t.neutralTop1 ||
          rescue(t.neutralRescueTop1, t.neutralPairSum, t.neutralTripleSum),

    // Похоже на бытовой мусор. Послаблений нет, оба условия обязательны.
      GateStatus.suspicious => stats.top1 >= t.suspiciousTop1 &&
          stats.pairSum >= t.suspiciousPairSum,
    };
  }

  /// Аналог TieredConfidentBox из fishcrop, но с приоритетом метки Food
  /// (а не просто самого крупного объекта в кадре).
  Future<(GateStatus, Rect?)> _runGate(String filePath) async {
    // В режиме fullFrame кадр УЖЕ обрезан: бокс здесь привёл бы к
    // повторному кропу и сломал бы сверку с эталоном.
    if (_fallbackMode == CropFallbackMode.fullFrame) {
      return (GateStatus.neutral, null);
    }

    final detector = _objectDetector;
    if (detector == null) return (GateStatus.neutral, null);

    try {
      final objects = await detector.processImage(
        InputImage.fromFilePath(filePath),
      );

      if (_log != null) {
        _log.call(
          'ML Kit objects (${objects.length}): '
              '${objects.map((o) => '[${o.boundingBox.width.round()}x'
              '${o.boundingBox.height.round()}: '
              '${o.labels.isEmpty ? 'no-label' : o.labels.map((l) => '${l.text}:'
              '${l.confidence.toStringAsFixed(2)}').join(', ')}]').join(' | ')}',
        );
      }

      if (objects.isEmpty) return (GateStatus.neutral, null);

      DetectedObject? bestFood;
      var bestFoodScore = 0.0;
      DetectedObject? largest;
      var largestArea = -1.0;

      for (final object in objects) {
        final box = object.boundingBox;
        final area = box.width * box.height;
        if (area <= 0) continue;

        if (area > largestArea) {
          largestArea = area;
          largest = object;
        }

        for (final label in object.labels) {
          final text = label.text.toLowerCase();
          if (_foodCategories.contains(text) &&
              label.confidence >= _foodConfidence) {
            final score = area * label.confidence;
            if (score > bestFoodScore) {
              bestFoodScore = score;
              bestFood = object;
            }
          }
        }
      }

      if (bestFood != null) {
        return (GateStatus.confirmed, bestFood.boundingBox);
      }
      if (largest == null) {
        return (GateStatus.neutral, null);
      }

      final isGarbage = largest.labels.any(
            (l) =>
        _rejectedCategories.contains(l.text.toLowerCase()) &&
            l.confidence >= _garbageConfidence,
      );
      if (isGarbage) {
        // Кроп по чужому объекту бесполезен — отдаём запасное правило.
        return (GateStatus.suspicious, null);
      }

      return (GateStatus.neutral, largest.boundingBox);
    } catch (e) {
      _log?.call('ObjectDetector недоступен ($e) — работаем без бокса');
      return (GateStatus.neutral, null);
    }
  }
}

// =======================================================================
// Фоновый изолят: декодирование + препроцессинг + invoke в одном месте.
// Между изолятами ездят только примитивы и короткие Float32List.
// =======================================================================

final class _InferenceCommand {
  const _InferenceCommand({
    required this.filePath,
    required this.width,
    required this.height,
    required this.channels,
    required this.numClasses,
    required this.minValue,
    required this.maxValue,
    required this.hasBox,
    required this.boxLeft,
    required this.boxTop,
    required this.boxWidth,
    required this.boxHeight,
    required this.expandMargin,
    required this.maxCropAspect,
    required this.minBoxAreaRatio,
    required this.maxBoxAreaRatio,
    required this.fallbackFraction,
    required this.minCropSidePx,
    required this.trainCropLongSidePx,
    required this.fullFrameFallback,
    required this.flipTta,
    required this.compareWithFallbackCrop,
  });

  final String filePath;
  final int width;
  final int height;
  final int channels;
  final int numClasses;
  final double minValue;
  final double maxValue;
  final bool hasBox;
  final double boxLeft;
  final double boxTop;
  final double boxWidth;
  final double boxHeight;
  final double expandMargin;
  final double maxCropAspect;
  final double minBoxAreaRatio;
  final double maxBoxAreaRatio;
  final double fallbackFraction;
  final int minCropSidePx;
  final int trainCropLongSidePx;
  final bool fullFrameFallback;
  final bool flipTta;

  /// Прогонять ли второй вариант кропа (запасное правило).
  final bool compareWithFallbackCrop;

  CropGeometryConfig get geometry => CropGeometryConfig(
    expandMargin: expandMargin,
    maxCropAspect: maxCropAspect,
    minBoxAreaRatio: minBoxAreaRatio,
    maxBoxAreaRatio: maxBoxAreaRatio,
    fallbackFraction: fallbackFraction,
    minCropSidePx: minCropSidePx,
    trainCropLongSidePx: trainCropLongSidePx,
  );

  CropFallbackMode get fallbackMode => fullFrameFallback
      ? CropFallbackMode.fullFrame
      : CropFallbackMode.centerSquare;

  Rect? get box =>
      hasBox ? Rect.fromLTWH(boxLeft, boxTop, boxWidth, boxHeight) : null;
}

final class _InferenceOutcome {
  const _InferenceOutcome.success(this.variants, this.cropDescriptions)
      : imageError = null,
        inferenceError = null;

  const _InferenceOutcome.image(String message)
      : variants = null,
        cropDescriptions = null,
        imageError = message,
        inferenceError = null;

  const _InferenceOutcome.inference(String message)
      : variants = null,
        cropDescriptions = null,
        imageError = null,
        inferenceError = message;

  /// По одному распределению на вариант кропа (flip-TTA внутри варианта
  /// уже усреднён).
  final List<Float32List>? variants;

  /// Диагностика геометрии по каждому варианту. Расхождение с обучающим
  /// препроцессингом видно по логам, а не по странным предсказаниям.
  final List<String>? cropDescriptions;
  final String? imageError;
  final String? inferenceError;
}

final class _InferenceRequest {
  const _InferenceRequest(this.command, this.reply);

  final _InferenceCommand command;
  final SendPort reply;
}

final class _ShutdownRequest {
  const _ShutdownRequest(this.reply);

  final SendPort reply;
}

final class _MlWorker {
  _MlWorker._(this._isolate, this._commands);

  final Isolate _isolate;
  final SendPort _commands;
  bool _closed = false;

  static Future<_MlWorker> spawn(int interpreterAddress) async {
    final ready = ReceivePort();
    final isolate = await Isolate.spawn(
      _entryPoint,
      [ready.sendPort, interpreterAddress],
      debugName: 'fish-ml-worker',
      errorsAreFatal: false,
    );
    final commands = await ready.first as SendPort;
    ready.close();
    return _MlWorker._(isolate, commands);
  }

  Future<_InferenceOutcome> run(
      _InferenceCommand command, {
        required Duration timeout,
      }) async {
    if (_closed) {
      return const _InferenceOutcome.inference('Inference isolate is closed');
    }
    final response = ReceivePort();
    try {
      _commands.send(_InferenceRequest(command, response.sendPort));
      // errorsAreFatal: false не доставляет исключения вызывающей стороне,
      // поэтому единственная защита от зависшей очереди — тайм-аут.
      final result = await response.first.timeout(
        timeout,
        onTimeout: () =>
        const _InferenceOutcome.inference('Inference timed out'),
      );
      if (result is _InferenceOutcome) return result;
      return _InferenceOutcome.inference('Unexpected worker response: $result');
    } finally {
      response.close();
    }
  }

  Future<void> close() async {
    if (_closed) return;
    _closed = true;

    // Подтверждение вместо слепой задержки: интерпретатор закрывается
    // сразу после close(), и убийство изолята посреди invoke() роняет
    // процесс в нативном коде.
    final ack = ReceivePort();
    try {
      _commands.send(_ShutdownRequest(ack.sendPort));
      await ack.first.timeout(
        const Duration(seconds: 2),
        onTimeout: () => null,
      );
    } catch (_) {
      /* изолят уже мёртв */
    } finally {
      ack.close();
      _isolate.kill(priority: Isolate.beforeNextEvent);
    }
  }

  static void _entryPoint(List<Object> args) {
    final ready = args[0] as SendPort;
    final address = args[1] as int;

    final commands = ReceivePort();
    ready.send(commands.sendPort);

    Interpreter? interpreter;

    commands.listen((message) {
      if (message is _ShutdownRequest) {
        // Интерпретатор создан основным изолятом и закрывается там же:
        // здесь только отпускаем ссылку.
        interpreter = null;
        message.reply.send(null);
        commands.close();
        return;
      }
      if (message is! _InferenceRequest) return;

      try {
        if (interpreter == null) {
          interpreter = Interpreter.fromAddress(address);
          // Нативные тензоры уже выделены основным изолятом; повторный
          // вызов безопасен и нужен лишь для синхронизации флага.
          try {
            interpreter!.allocateTensors();
          } catch (_) {
            /* already allocated */
          }
        }

        final command = message.command;
        final (crops, image, error) = _prepare(command);
        if (error != null) {
          message.reply.send(_InferenceOutcome.image(error));
          return;
        }

        final variants = <Float32List>[];
        for (final crop in crops!) {
          final tensors = _tensorsFor(image!, crop, command);
          variants.add(_invoke(interpreter!, tensors, command.numClasses));
        }

        message.reply.send(_InferenceOutcome.success(
          variants,
          [for (final crop in crops) crop.toString()],
        ));
      } catch (e) {
        message.reply.send(_InferenceOutcome.inference('$e'));
      }
    });
  }

  /// Запись входа напрямую в нативный буфер — без reshape во вложенные List.
  static Float32List _invoke(
      Interpreter interpreter,
      List<Float32List> inputs,
      int numClasses,
      ) {
    final accumulator = Float64List(numClasses);

    for (final input in inputs) {
      final inputTensor = interpreter.getInputTensor(0);
      inputTensor.data = input.buffer.asUint8List(
        input.offsetInBytes,
        input.lengthInBytes,
      );

      interpreter.invoke();

      final raw = Uint8List.fromList(interpreter.getOutputTensor(0).data);
      final out = raw.buffer.asFloat32List(0, numClasses);
      for (var i = 0; i < numClasses; i++) {
        accumulator[i] += out[i];
      }
    }

    final result = Float32List(numClasses);
    final n = inputs.length;
    for (var i = 0; i < numClasses; i++) {
      result[i] = accumulator[i] / n;
    }
    return result;
  }

  // ------------------- препроцессинг (fishcrop) -------------------

  /// Декодирование и расчёт вариантов кропа.
  ///
  /// Изображение декодируется один раз на запрос: второй вариант
  /// отличается только прямоугольником.
  static (List<CropRect>?, img.Image?, String?) _prepare(
      _InferenceCommand cmd,
      ) {
    final Uint8List bytes;
    try {
      bytes = File(cmd.filePath).readAsBytesSync();
    } on FileSystemException catch (e) {
      return (null, null, 'Не удалось прочитать файл: ${e.message}');
    }
    if (bytes.isEmpty) {
      return (null, null, 'Файл изображения пуст');
    }

    final decoded = img.decodeImage(bytes);
    if (decoded == null) {
      return (
      null,
      null,
      'Не удалось декодировать изображение (неподдерживаемый формат)',
      );
    }

    // EXIF применяется до всего остального: координаты от ML Kit приходят
    // в системе повёрнутого кадра, и работа с неповёрнутым сдвигает кроп
    // в другой угол снимка.
    var image = img.bakeOrientation(decoded);

    // 8-бит RGB гарантированно: иначе p.r вернёт 0..65535 (16 bit)
    // или нули в g/b (grayscale / palette).
    if (image.format != img.Format.uint8 || image.numChannels != 3) {
      image = image.convert(format: img.Format.uint8, numChannels: 3);
    }

    final imgW = image.width;
    final imgH = image.height;
    if (imgW < 2 || imgH < 2) {
      return (null, null, 'Слишком маленькое изображение: ${imgW}x$imgH');
    }

    final geometry = CropGeometry(cmd.geometry);
    final primary = geometry.resolve(
      box: cmd.box,
      imageWidth: imgW,
      imageHeight: imgH,
      fallbackMode: cmd.fallbackMode,
    );

    final crops = <CropRect>[primary];
    // Второй вариант нужен, только если первый построен по боксу:
    // иначе он совпал бы с первым.
    if (cmd.compareWithFallbackCrop && primary.usedBox) {
      crops.add(geometry.resolve(
        box: null,
        imageWidth: imgW,
        imageHeight: imgH,
        fallbackMode: cmd.fallbackMode,
      ));
    }

    return (crops, image, null);
  }

  static List<Float32List> _tensorsFor(
      img.Image image,
      CropRect crop,
      _InferenceCommand cmd,
      ) {
    final cropped = (crop.width == image.width && crop.height == image.height)
        ? image
        : img.copyCrop(
      image,
      x: crop.x,
      y: crop.y,
      width: crop.width,
      height: crop.height,
    );

    final resized = _resizeToModel(
      cropped,
      cmd.width,
      cmd.height,
      cmd.trainCropLongSidePx,
    );

    final base = _toTensor(
      resized,
      cmd.width,
      cmd.height,
      cmd.channels,
      cmd.minValue,
      cmd.maxValue,
    );

    final tensors = <Float32List>[base];
    if (cmd.flipTta) {
      tensors.add(_flipHorizontal(base, cmd.width, cmd.height, cmd.channels));
    }
    return tensors;
  }

  /// Приведение к входу модели.
  ///
  /// Воспроизводятся ОБЕ ступени обучающего пайплайна: `thumbnail()` из
  /// PillowCropWriter с сохранением пропорций до `trainLongSide`, затем
  /// растяжение до квадрата входа.
  ///
  /// Финальный ресайз именно РАСТЯГИВАЕТ, а не вписывает: обучающие
  /// кропы сохранялись с пропорциями (до 2:1) и приводились к 224x224
  /// через `image_dataset_from_directory`, то есть модель видела сжатый
  /// по длинной оси объект.
  static img.Image _resizeToModel(
      img.Image src,
      int width,
      int height,
      int trainLongSide,
      ) {
    var image = src;

    // Прямая билинейная выборка из 12 Мп в 224 px пропускает большинство
    // пикселей и даёт алиасинг на чешуе. Через эту ступень прошли все
    // обучающие кадры без исключения.
    final longSide = math.max(image.width, image.height);
    if (longSide > trainLongSide) {
      final scale = trainLongSide / longSide;
      image = img.copyResize(
        image,
        width: math.max(1, (image.width * scale).round()),
        height: math.max(1, (image.height * scale).round()),
        interpolation: img.Interpolation.average,
      );
    }

    if (image.width == width && image.height == height) return image;
    return img.copyResize(
      image,
      width: width,
      height: height,
      interpolation: img.Interpolation.linear,
    );
  }

  static Float32List _toTensor(
      img.Image image,
      int width,
      int height,
      int channels,
      double minValue,
      double maxValue,
      ) {
    final buffer = Float32List(width * height * channels);
    final scale = (maxValue - minValue) / 255.0;
    // Манифест объявляет диапазон [0, 255]: нормализация встроена в граф
    // модели через include_preprocessing, и масштабировать здесь нечего.
    final identity = minValue == 0.0 && scale == 1.0;

    var offset = 0;
    for (final p in image) {
      if (identity) {
        buffer[offset++] = p.r.toDouble();
        buffer[offset++] = p.g.toDouble();
        buffer[offset++] = p.b.toDouble();
      } else {
        buffer[offset++] = minValue + p.r * scale;
        buffer[offset++] = minValue + p.g * scale;
        buffer[offset++] = minValue + p.b * scale;
      }
    }
    return buffer;
  }

  static Float32List _flipHorizontal(
      Float32List src,
      int width,
      int height,
      int channels,
      ) {
    final dst = Float32List(src.length);
    final rowStride = width * channels;
    for (var y = 0; y < height; y++) {
      final rowStart = y * rowStride;
      for (var x = 0; x < width; x++) {
        final from = rowStart + x * channels;
        final to = rowStart + (width - 1 - x) * channels;
        for (var c = 0; c < channels; c++) {
          dst[to + c] = src[from + c];
        }
      }
    }
    return dst;
  }
}