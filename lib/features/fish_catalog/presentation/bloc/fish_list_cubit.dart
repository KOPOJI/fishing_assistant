import 'package:fishing_assistant/core/error/failures.dart';
import 'package:fishing_assistant/features/fish_catalog/domain/usecases/get_fishes_short_list_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/fish_summary.dart';

part 'fish_list_state.dart';

final class FishListCubit extends Cubit<FishListState> {
  final GetFishesShortListUseCase _getFishesShortListUseCase;

  FishListCubit(this._getFishesShortListUseCase)
    : super(const FishListInitial());

  Future<void> load() async {
    emit(const FishListLoading());

    try {
      switch (await _getFishesShortListUseCase()) {
        case SuccessResult(:final value):
          emit(FishListLoaded(items: value, filteredItems: value));
        case FailureResult(:final failure):
          emit(FishListFailure(message: failure.message));
      }
    } catch (e) {
      emit(const FishListFailure(message: 'Cannot load items list'));
    }
  }
  void search(String query) {
    final current = state;
    if (current is! FishListLoaded) return;

    final q = query.trim().toLowerCase();
    if (q.isEmpty) {
      emit(
        FishListLoaded(
          items: current.items,
          filteredItems: null,
          query: '',
        ),
      );
      return;
    }

    final filtered = current.items.where((fish) => fish.matches(q)).toList();

    emit(
      FishListLoaded(
        items: current.items,
        filteredItems: filtered,
        query: query,
      ),
    );
  }
}
