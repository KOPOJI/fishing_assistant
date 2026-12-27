import 'package:fishing_assistant/core/error/failures.dart';
import 'package:fishing_assistant/features/fish_catalog/domain/usecases/get_fish_by_id_usecase.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/fish.dart';

part 'fish_detail_state.dart';

class FishDetailCubit extends Cubit<FishDetailState> {
  final GetFishByIdUseCase _getFishByIdUseCase;

  FishDetailCubit(this._getFishByIdUseCase) : super(const FishDetailInitial());

  Future<void> loadById(int fishId) async {
    try {
      emit(FishDetailLoading(fishId));

      final result = await _getFishByIdUseCase(fishId);

      switch (result) {
        case SuccessResult(:final value):
          emit(FishDetailSuccess(value));
        case FailureResult<Fish>(:final failure):
          emit(FishDetailFailure(message: failure.message, fishId: fishId));
      }
    } catch (e, st) {
      debugPrint('FishDetailCubit error: $e\n$st');
      emit(FishDetailFailure(message: 'Something went wrong', fishId: fishId));
    }
  }
}
