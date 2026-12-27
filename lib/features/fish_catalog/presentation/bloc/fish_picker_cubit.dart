import 'package:fishing_assistant/core/error/failures.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/fish_summary.dart';
import '../../domain/usecases/get_fishes_short_list_usecase.dart';

part 'fish_picker_state.dart';

class FishPickerCubit extends Cubit<FishPickerState> {
  final GetFishesShortListUseCase getFishesShortListUseCase;

  FishPickerCubit(this.getFishesShortListUseCase)
    : super(const FishPickerLoading()) {
    load();
  }

  Future<void> load() async {
    final result = await getFishesShortListUseCase();
    if (isClosed) return;

    switch (result) {
      case SuccessResult(:final value):
        emit(FishPickerLoaded(allFishes: value, filteredFishes: value));
      case FailureResult(:final failure):
        emit(FishPickerFailure(failure.message));
    }
  }

  void search(String query) {
    final current = state;
    if (current is! FishPickerLoaded) return;

    final q = query.trim().toLowerCase();
    if (q.isEmpty) {
      emit(
        FishPickerLoaded(
          allFishes: current.allFishes,
          filteredFishes: current.allFishes,
          query: '',
        ),
      );
      return;
    }

    final filtered = current.allFishes
        .where((fish) => fish.matches(q))
        .toList();

    emit(
      FishPickerLoaded(
        allFishes: current.allFishes,
        filteredFishes: filtered,
        query: query,
      ),
    );
  }
}
