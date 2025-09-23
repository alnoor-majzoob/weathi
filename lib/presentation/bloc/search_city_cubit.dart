import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:weathi/domain/entities/location_info.dart';
import 'package:weathi/domain/reoositores/location_repository.dart';
import 'package:weathi/presentation/util/exts.dart';

abstract class SearchCityState {}

class SearchCityInitialState extends SearchCityState {}

class SearchCityLoadingState extends SearchCityState {}

class SearchCityLoadedState extends SearchCityState {
  final List<LocationInfo> locations;

  SearchCityLoadedState(this.locations);
}

class SearchCityErrorState extends SearchCityState {
  final String error;

  SearchCityErrorState({
    required this.error,
  });
}

class SearchCityCubit extends Cubit<SearchCityState> {
  final LocationRepository locationRepository;

  SearchCityCubit(
    this.locationRepository,
  ) : super(SearchCityInitialState());

  void search(String q) async {
    emit(SearchCityLoadingState());
    final result = await locationRepository.searchCity(q);
    result.fold(
      onSuccess: (value) {
        tryEmit(SearchCityLoadedState(value));
      },
      onError: (error) {
        tryEmit(SearchCityErrorState(error: error));
      },
    );
  }
}
