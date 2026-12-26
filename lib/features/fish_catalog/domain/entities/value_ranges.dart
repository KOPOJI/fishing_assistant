/// Диапазон числовой величины с необязательными границами.
///
/// Отдельный тип вместо пары `minX`/`maxX` нужен, чтобы «есть диапазон»
/// было одной проверкой, а не четырьмя разными по коду.
final class ValueRange<T extends num> {
  const ValueRange({this.min, this.max});

  final T? min;
  final T? max;

  bool get isEmpty => min == null && max == null;
  bool get isNotEmpty => !isEmpty;
  bool get isComplete => min != null && max != null;

  /// Единственное известное значение (когда задана одна граница).
  T? get single => isComplete ? null : (min ?? max);

  bool contains(num value) {
    if (min != null && value < min!) return false;
    if (max != null && value > max!) return false;
    return true;
  }

  String join([String separator = '-']) {
    return [?min, ?max].join(separator);
  }
}

const emptyIntRange = ValueRange<int>();
const emptyDoubleRange = ValueRange<double>();
