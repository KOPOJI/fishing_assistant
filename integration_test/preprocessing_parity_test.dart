// integration_test/preprocessing_parity_test.dart
//
// Проверка, что клиентский препроцессинг даёт те же предсказания, что и
// обучающий пайплайн. Расхождение геометрии не проявляется ни в каких
// логах: модель просто начинает ошибаться на устройстве, сохраняя
// отличные метрики в артефактах обучения.
//
// Запуск: flutter test integration_test/preprocessing_parity_test.dart -d <device>

import 'dart:convert';
import 'dart:io';

import 'package:fishing_assistant/core/di/injection.dart';
import 'package:fishing_assistant/core/error/failures.dart';
import 'package:fishing_assistant/features/recognition/data/repositories/ml_repository_impl.dart';
import 'package:fishing_assistant/features/recognition/domain/entities/label_prediction.dart';
import 'package:fishing_assistant/features/recognition/domain/entities/manifest.dart';
import 'package:fishing_assistant/features/recognition/domain/usecases/initialize_ml_usecase.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:integration_test/integration_test.dart';
import 'package:path/path.dart' as path show join;

final getIt = GetIt.instance;
void main() async {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  setupDependencies();

  await getIt.allReady();

  test('предсказания совпадают с обучающим пайплайном', () async {
    // сразу прогреваем модельку, с пылу с жару
    final initUseCase = getIt<InitializeMlUseCase>();
    final manifestResult = await initUseCase();
    final Manifest manifest;
    if (manifestResult case SuccessResult(:final value)) {
      manifest = value;
    } else {
      print('cannot load the manifest');
      if (manifestResult case FailureResult(:final failure)) {
        print(failure.message);
      }
      return;
    }
    final repository = MlRepositoryImpl(
      thresholds: DecisionThresholds.fromMap(manifest.recommendedThresholds),
      // Файлы эталона уже обрезаны fishcrop: обучение подавало их целиком,
      // поэтому повторный центральный кроп сравнивал бы разные входы.
      fallbackMode: CropFallbackMode.fullFrame,
      // ML Kit на этих файлах не нужен и недоступен на десктопе.
      useObjectDetector: false,
      logger: print,
      // flipTta: false,
    );

    final init = await repository.initialize(manifest);
    expect(init, isA<SuccessResult<void>>(),
        reason: 'Модель не загрузилась: $init');

    // На устройстве файлы проекта недоступны через dart:io — только
    // через rootBundle. ML Kit и декодер работают с путями, поэтому
    // ассеты выкладываются во временный каталог.
    final expected = (json.decode(
      await rootBundle.loadString('assets/parity_set/expected.json'),
    ) as List)
        .cast<Map<String, dynamic>>();

    final workDir = await Directory.systemTemp.createTemp('parity');
    var agreed = 0;
    var inTop3 = 0;
    final diverged = <String>[];

    try {
      for (final sample in expected) {
        final name = sample['file'] as String;
        final data = await rootBundle.load('assets/parity_set/images/$name');
        final file = File(path.join(workDir.path, name));
        await file.writeAsBytes(data.buffer.asUint8List(), flush: true);

        final result = await repository.predictFromPath(file.path);
        expect(result, isA<SuccessResult>(),
            reason: 'Предсказание провалилось на $name: $result');

        final predictions =
            (result as SuccessResult<(bool, List<LabelPrediction>)>).value.$2;
        final top1 = predictions.first.code;
        final keras = sample['keras_pred'] as String;

        if (top1 == keras) {
          agreed++;
        } else {
          diverged.add(
            '$name: dart=$top1 '
                '(${predictions.first.confidence.toStringAsFixed(2)}) '
                'keras=$keras (${sample["keras_confidence"]})',
          );
        }
        if ((sample['keras_top3'] as List).contains(top1)) inTop3++;
      }
    } finally {
      // Статистика печатается ДО освобождения ресурсов: dispose может
      // бросить на платформе без ML Kit, и вывод потеряется.
      final rate = agreed / expected.length;
      print('Совпадение top-1: ${(rate * 100).toStringAsFixed(1)}% '
          '($agreed/${expected.length})');
      print('Попадание в keras top-3: $inTop3/${expected.length}');
      for (final line in diverged) {
        print('  расхождение: $line');
      }

      await repository.dispose();
      await workDir.delete(recursive: true);
    }

    final rate = agreed / expected.length;
    // Порог не 100%: билинейная интерполяция в package:image и в tf.image
    // различаются в последнем бите, что на пограничных кадрах меняет
    // порядок близких классов. Систематическая ошибка препроцессинга
    // роняет совпадение до 40-60%, а не до 90%.
    expect(rate, greaterThanOrEqualTo(0.90),
        reason: 'Препроцессинг расходится с обучающим: проверь порядок '
            'bakeOrientation, диапазон значений в _toTensor и '
            'растягивающий ресайз в _resizeToModel');
  });
}