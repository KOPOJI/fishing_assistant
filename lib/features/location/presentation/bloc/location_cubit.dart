import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fishing_assistant/core/error/failures.dart';

import '../../domain/entities/city.dart';
import '../../domain/usecases/manage_recent_cities_usecase.dart';
import '../../domain/usecases/search_cities_usecase.dart';
part 'location_state.dart';

final class LocationCubit extends Cubit<LocationState> {
  final SearchCitiesUseCase _searchCities;
  final GetRecentCitiesUseCase _getRecentCities;
  final SelectCityUseCase _selectCity;
  final RemoveRecentCityUseCase _removeRecentCity;

  Timer? _debounce;

  LocationCubit({
    required this._searchCities,
    required this._getRecentCities,
    required this._selectCity,
    required this._removeRecentCity,
  }) : super(const LocationInitial());

  void init({City? defaultCity}) {
    final recent = _getRecentCities();
    final initialCity = recent.isNotEmpty ? recent.first : defaultCity;

    emit(LocationInitial(selectedCity: initialCity, recentCities: recent));
  }

  void onSearchChanged(String rawQuery) {
    _debounce?.cancel();
    final query = rawQuery.trim();

    if (query.length < 2) {
      emit(
        LocationInitial(
          selectedCity: state.selectedCity,
          recentCities: state.recentCities,
        ),
      );
      return;
    }

    emit(
      LocationSearchLoading(
        query: query,
        selectedCity: state.selectedCity,
        recentCities: state.recentCities,
      ),
    );

    _debounce = Timer(const Duration(milliseconds: 350), () async {
      final result = await _searchCities(query);
      if (isClosed) return;

      switch (result) {
        case SuccessResult(:final value):
          emit(
            LocationSearchLoaded(
              query: query,
              results: value,
              selectedCity: state.selectedCity,
              recentCities: state.recentCities,
            ),
          );
        case FailureResult(:final failure):
          emit(
            LocationSearchFailure(
              query: query,
              message: failure.message,
              selectedCity: state.selectedCity,
              recentCities: state.recentCities,
            ),
          );
      }
    });
  }

  Future<void> selectCity(City city) async {
    _debounce?.cancel();
    await _selectCity(city);

    emit(LocationInitial(selectedCity: city, recentCities: _getRecentCities()));
  }

  Future<void> removeRecent(int id) async {
    await _removeRecentCity(id);
    final updatedRecent = _getRecentCities();

    switch (state) {
      case LocationInitial(:final selectedCity):
        emit(
          LocationInitial(
            selectedCity: selectedCity,
            recentCities: updatedRecent,
          ),
        );
      case LocationSearchLoading(:final query, :final selectedCity):
        emit(
          LocationSearchLoading(
            query: query,
            selectedCity: selectedCity,
            recentCities: updatedRecent,
          ),
        );
      case LocationSearchLoaded(
        :final query,
        :final results,
        :final selectedCity,
      ):
        emit(
          LocationSearchLoaded(
            query: query,
            results: results,
            selectedCity: selectedCity,
            recentCities: updatedRecent,
          ),
        );
      case LocationSearchFailure(
        :final query,
        :final message,
        :final selectedCity,
      ):
        emit(
          LocationSearchFailure(
            query: query,
            message: message,
            selectedCity: selectedCity,
            recentCities: updatedRecent,
          ),
        );
    }
  }

  void clearSearch() {
    _debounce?.cancel();
    emit(
      LocationInitial(
        selectedCity: state.selectedCity,
        recentCities: state.recentCities,
      ),
    );
  }

  @override
  Future<void> close() {
    _debounce?.cancel();
    return super.close();
  }
}
