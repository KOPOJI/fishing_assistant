import 'dart:convert';
import 'dart:io';
import 'dart:ui' show Rect;

import 'package:fishing_assistant/features/recognition/data/repositories/ml_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';

/// Геометрия кропа продублирована в Dart и Python, и расхождение между
/// реализациями не ловится инференсом: оно выглядит как «модель чуть
/// хуже на устройстве». Эталон снят с той же функции, которой
/// обрабатывался датасет.
void main() {
  test('геометрия кропа совпадает с fishcrop', () {
    final payload = jsonDecode(
      File('test/fixtures/crop_golden.json').readAsStringSync(),
    ) as Map<String, dynamic>;

    final geometry = CropGeometry(
      CropGeometryConfig(
        expandMargin: (payload['margin'] as num).toDouble(),
        maxCropAspect: (payload['max_crop_aspect'] as num).toDouble(),
        // Эталон снят с чистой арифметики, без отбраковки по размеру.
        minBoxAreaRatio: 0.0,
        maxBoxAreaRatio: 1.0,
        minCropSidePx: 0,
      ),
    );

    for (final raw in payload['cases'] as List) {
      final kase = raw as Map<String, dynamic>;
      final frame = (kase['frame'] as List).cast<num>();
      final box = (kase['box'] as List).cast<num>();
      final expected = (kase['expected'] as List).cast<num>();

      final result = geometry.resolve(
        box: Rect.fromLTWH(
          box[0].toDouble(), box[1].toDouble(),
          box[2].toDouble(), box[3].toDouble(),
        ),
        imageWidth: frame[0].toInt(),
        imageHeight: frame[1].toInt(),
      );

      final reason = 'кадр $frame бокс $box';
      // Допуск в 1 пиксель: Python округляет через int(), Dart — round().
      expect((result.x - expected[0]).abs(), lessThanOrEqualTo(1), reason: reason);
      expect((result.y - expected[1]).abs(), lessThanOrEqualTo(1), reason: reason);
      expect((result.width - expected[2]).abs(), lessThanOrEqualTo(1), reason: reason);
      expect((result.height - expected[3]).abs(), lessThanOrEqualTo(1), reason: reason);
    }
  });
}