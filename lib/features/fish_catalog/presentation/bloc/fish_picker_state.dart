part of 'fish_picker_cubit.dart';

sealed class FishPickerState {
  const FishPickerState();
}

final class FishPickerLoading extends FishPickerState {
  const FishPickerLoading();
}

final class FishPickerLoaded extends FishPickerState {
  final List<FishSummary> allFishes;
  final List<FishSummary> filteredFishes;
  final String query;

  const FishPickerLoaded({
    required this.allFishes,
    required this.filteredFishes,
    this.query = '',
  });
}

final class FishPickerFailure extends FishPickerState {
  final String message;
  const FishPickerFailure(this.message);
}
