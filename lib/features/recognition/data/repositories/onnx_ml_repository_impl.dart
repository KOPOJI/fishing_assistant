import 'dart:io';
import 'dart:math' as math;
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_onnxruntime/flutter_onnxruntime.dart';
import 'package:image/image.dart' as img;

import 'package:fishing_assistant/core/error/failures.dart';
import '../../domain/entities/label_prediction.dart';
import '../../domain/entities/manifest.dart';
import '../../domain/repositories/ml_repository.dart';

class _PreprocessedFrame {
  final img.Image workImage;
  final Float32List detTensor;
  final double scale;
  final int padX;
  final int padY;

  const _PreprocessedFrame({
    required this.workImage,
    required this.detTensor,
    required this.scale,
    required this.padX,
    required this.padY,
  });
}

class OnnxMlRepositoryImpl implements MlRepository {
  static const int _detSize = 480;
  static const int _clsSize = 384;
  static const double _detConfThreshold = 0.15;     // Ловит даже камбалу, угря и крупные планы
  static const double _clsConfThreshold = 0.22;     // Порог вида, если детектор нашёл рыбу
  static const double _fallbackClsThreshold = 0.45; // Смягчённый порог при фолбэке
  static const double _fallbackMargin = 0.12;       // Отрыв 1-го места от 2-го (учитывает близкие виды)
  static const int _topK = 10;

  OrtSession? _detSession;
  OrtSession? _clsSession;
  List<String> _labels = [];
  bool _isInitialized = false;

  @override
  Future<Result<void>> initialize(
      Manifest manifest, {
        String baseDir = 'assets/models',
      }) async {
    try {
      if (_isInitialized) await dispose();

      final rawLabels = await rootBundle.loadString('$baseDir/labels.txt');
      _labels = rawLabels
          .split('\n')
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .toList();

      if (_labels.isEmpty) {
        return const FailureResult(CatalogFailure('Файл labels.txt пуст'));
      }

      final ort = OnnxRuntime();
      final options = OrtSessionOptions(
        intraOpNumThreads: 4, // Параллельные вычисления на 4 ядрах CPU
      );

      _detSession = await ort.createSessionFromAsset(
        '$baseDir/fish_detector.onnx',
        options: options,
      );

      final clsFile = manifest.modelFile.replaceAll(
        RegExp(r'\.(tflite|mlpackage)$'),
        '.onnx',
      );
      _clsSession = await ort.createSessionFromAsset(
        '$baseDir/$clsFile',
        options: options,
      );

      _isInitialized = true;
      return const SuccessResult(null);
    } catch (e) {
      _isInitialized = false;
      return FailureResult(ModelFailure('Ошибка загрузки ONNX моделей: $e'));
    }
  }

  @override
  Future<Result<(bool isFish, List<LabelPrediction> predictions)>>
  predictFromBytes(Uint8List imageBytes) async {
    if (!_isInitialized || _detSession == null || _clsSession == null) {
      return const FailureResult(ModelFailure('Модели не инициализированы'));
    }
    if (imageBytes.isEmpty) {
      return const FailureResult(ImageFailure('Пустой массив байтов'));
    }

    try {
      // 1. Однократное декодирование и подготовка входа для детектора в изоляте
      final frame = await compute(_decodeAndPrepareDet, imageBytes);
      if (frame == null) {
        return const FailureResult(ImageFailure('Не удалось декодировать фото'));
      }

      final detTensor = await OrtValue.fromList(
        frame.detTensor,
        [1, 3, _detSize, _detSize],
      );
      final detOutputs = await _detSession!.run({
        _detSession!.inputNames.first: detTensor,
      });
      final rawDet = await detOutputs[_detSession!.outputNames.first]!.asFlattenedList();

      await detTensor.dispose();
      for (final v in detOutputs.values) {
        await v.dispose();
      }

      // 2. Собираем боксы рыб и сортируем по УВЕРЕННОСТИ (conf)
      final rawBoxes = <List<double>>[];
      for (int i = 0; i + 5 < rawDet.length; i += 6) {
        final conf = (rawDet[i + 4] as num).toDouble();
        if (conf < _detConfThreshold) continue;
        rawBoxes.add([
          (rawDet[i] as num).toDouble(),
          (rawDet[i + 1] as num).toDouble(),
          (rawDet[i + 2] as num).toDouble(),
          (rawDet[i + 3] as num).toDouble(),
          conf,
        ]);
      }

      // Если найдено несколько объектов (ведро с рыбой), отсекаем общий бокс на всю кучу (>65% кадра),
      // чтобы классификатор смотрел на конкретных отдельных рыб
      const fullArea = _detSize * _detSize;
      final individualBoxes = rawBoxes.where((b) {
        final area = math.max(0.0, b[2] - b[0]) * math.max(0.0, b[3] - b[1]);
        return (area / fullArea) < 0.65;
      }).toList();

      final activeBoxes = individualBoxes.isNotEmpty ? individualBoxes : rawBoxes;
      activeBoxes.sort((a, b) => b[4].compareTo(a[4]));

      final targetBoxes = activeBoxes.isNotEmpty
          ? activeBoxes.take(3).toList()
          : <List<double>?>[null];
      final bool usedFallback = activeBoxes.isEmpty;

      // 3. Прогоняем до 3 самых чётких рыб и усредняем их вероятности
      List<double>? bestProbs;
      double bestSingleConf = -1.0;

      for (final box in targetBoxes) {
        final clsTensorData = _buildClassifierTensor(frame: frame, box: box);
        final clsTensor = await OrtValue.fromList(
          clsTensorData,
          [1, 3, _clsSize, _clsSize],
        );
        final clsOutputs = await _clsSession!.run({
          _clsSession!.inputNames.first: clsTensor,
        });
        final rawCls = await clsOutputs[_clsSession!.outputNames.first]!.asFlattenedList();

        await clsTensor.dispose();
        for (final v in clsOutputs.values) {
          await v.dispose();
        }

        // Находим максимальную уверенность на этом конкретном кропе
        double localMax = 0.0;
        final currentProbs = List<double>.generate(rawCls.length, (j) {
          final val = (rawCls[j] as num).toDouble();
          if (val > localMax) localMax = val;
          return val;
        });

        if (localMax > bestSingleConf) {
          bestSingleConf = localMax;
          bestProbs = currentProbs;
        }
      }

      debugPrint('ML Debug -> detBoxes: ${activeBoxes.length}, fallback: $usedFallback, top1: ${bestSingleConf.toStringAsFixed(2)}');
      return SuccessResult(_parseClsOutput(bestProbs ?? [], usedFallback: usedFallback));
    } catch (e) {
      return FailureResult(InferenceFailure('Сбой ONNX инференса: $e'));
    }
  }

  @override
  Future<Result<(bool isFish, List<LabelPrediction> predictions)>>
  predictFromPath(String path) async {
    try {
      final file = File(path);
      if (!await file.exists()) {
        return FailureResult(NotFoundFailure('Файл не найден: $path'));
      }
      return await predictFromBytes(await file.readAsBytes());
    } catch (e) {
      return FailureResult(ImageFailure('Ошибка чтения файла: $e'));
    }
  }

  static _PreprocessedFrame? _decodeAndPrepareDet(Uint8List bytes) {
    final decoded = img.decodeImage(bytes);
    if (decoded == null) return null;

    // Ужимаем тяжёлые фото с камеры до 1024px по длинной стороне
    final workImage = (decoded.width > 1024 || decoded.height > 1024)
        ? img.copyResize(
      decoded,
      width: decoded.width >= decoded.height ? 1024 : null,
      height: decoded.height > decoded.width ? 1024 : null,
    )
        : decoded;

    final scale = math.min(_detSize / workImage.width, _detSize / workImage.height);
    final newW = (workImage.width * scale).round();
    final newH = (workImage.height * scale).round();
    final padX = (_detSize - newW) ~/ 2;
    final padY = (_detSize - newH) ~/ 2;

    final resized = img.copyResize(workImage, width: newW, height: newH);
    final canvas = img.Image(width: _detSize, height: _detSize);
    img.fill(canvas, color: img.ColorRgb8(114, 114, 114));
    img.compositeImage(canvas, resized, dstX: padX, dstY: padY);

    return _PreprocessedFrame(
      workImage: workImage,
      detTensor: _imageToNchwFloat32(canvas, _detSize),
      scale: scale,
      padX: padX,
      padY: padY,
    );
  }

  static Float32List _buildClassifierTensor({
    required _PreprocessedFrame frame,
    required List<double>? box,
  }) {
    final src = frame.workImage;
    img.Image targetForCls;

    if (box != null) {
      final x1 = (box[0] - frame.padX) / frame.scale;
      final y1 = (box[1] - frame.padY) / frame.scale;
      final x2 = (box[2] - frame.padX) / frame.scale;
      final y2 = (box[3] - frame.padY) / frame.scale;

      // Отступ 10% вокруг найденной рыбы (идентично обучающему датасету)
      final padBoxX = (x2 - x1) * 0.10;
      final padBoxY = (y2 - y1) * 0.10;

      final cx1 = (x1 - padBoxX).clamp(0, src.width - 1).toInt();
      final cy1 = (y1 - padBoxY).clamp(0, src.height - 1).toInt();
      final cx2 = (x2 + padBoxX).clamp(cx1 + 1, src.width).toInt();
      final cy2 = (y2 + padBoxY).clamp(cy1 + 1, src.height).toInt();

      targetForCls = img.copyCrop(
        src,
        x: cx1,
        y: cy1,
        width: cx2 - cx1,
        height: cy2 - cy1,
      );
    } else {
      targetForCls = src;
    }

    final squared = img.copyResizeCropSquare(
      targetForCls,
      size: _clsSize,
      interpolation: img.Interpolation.linear,
    );

    return _imageToNchwFloat32(squared, _clsSize);
  }

  /// Быстрая конвертация RGB-изображения в NCHW Float32List [1, 3, size, size] без аллокаций Pixel
  static Float32List _imageToNchwFloat32(img.Image image, int size) {
    final planeSize = size * size;
    final buffer = Float32List(3 * planeSize);
    final rgbBytes = image.getBytes(order: img.ChannelOrder.rgb);

    for (int i = 0, p = 0; i < planeSize; i++, p += 3) {
      buffer[i] = rgbBytes[p] / 255.0;
      buffer[planeSize + i] = rgbBytes[p + 1] / 255.0;
      buffer[2 * planeSize + i] = rgbBytes[p + 2] / 255.0;
    }
    return buffer;
  }

  (bool, List<LabelPrediction>) _parseClsOutput(
      List<dynamic> rawOutput, {
        required bool usedFallback,
      }) {
    final indexed = <MapEntry<int, double>>[];
    for (int i = 0; i < rawOutput.length; i++) {
      indexed.add(MapEntry(i, (rawOutput[i] as num).toDouble()));
    }
    indexed.sort((a, b) => b.value.compareTo(a.value));

    final predictions = indexed.take(_topK).map((entry) {
      final label = (entry.key >= 0 && entry.key < _labels.length)
          ? _labels[entry.key]
          : 'Класс #${entry.key}';
      return LabelPrediction(code: label, confidence: entry.value);
    }).toList();

    if (predictions.isEmpty) return (false, []);

    final top1 = predictions.first.confidence;
    final top2 = predictions.length > 1 ? predictions[1].confidence : 0.0;

    final isFish = usedFallback
        ? (top1 >= _fallbackClsThreshold && (top1 - top2) >= _fallbackMargin)
        : (top1 >= _clsConfThreshold);

    return (isFish, isFish ? predictions : []);
  }

  @override
  Future<void> dispose() async {
    await _detSession?.close();
    await _clsSession?.close();
    _detSession = null;
    _clsSession = null;
    _labels = [];
    _isInitialized = false;
  }
}
