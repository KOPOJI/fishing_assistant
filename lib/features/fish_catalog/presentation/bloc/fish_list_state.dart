part of 'fish_list_cubit.dart';

sealed class FishListState {
  const FishListState();
}

final class FishListInitial extends FishListState {
  const FishListInitial();
}

final class FishListLoading extends FishListState {
  const FishListLoading();
}

final class FishListLoaded extends FishListState {
  final List<FishSummary> items;
  final List<FishSummary>? filteredItems;
  final String? query;
  const FishListLoaded({required this.items, this.filteredItems, this.query});
}

final class FishListFailure extends FishListState {
  final String message;

  const FishListFailure({required this.message});
}
