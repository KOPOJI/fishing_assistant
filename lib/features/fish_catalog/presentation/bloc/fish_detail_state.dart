part of 'fish_detail_cubit.dart';

sealed class FishDetailState {
  const FishDetailState();
}

final class FishDetailInitial extends FishDetailState {
  const FishDetailInitial();
}

final class FishDetailLoading extends FishDetailState {
  final int fishId;
  const FishDetailLoading(this.fishId);
}

final class FishDetailSuccess extends FishDetailState {
  final Fish fish;
  const FishDetailSuccess(this.fish);
}

final class FishDetailFailure extends FishDetailState {
  final String message;
  final int fishId;

  const FishDetailFailure({required this.message, required this.fishId});
}
