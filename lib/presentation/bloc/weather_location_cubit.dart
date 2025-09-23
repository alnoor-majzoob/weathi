import 'package:bloc/bloc.dart';

import 'package:weathi/domain/entities/location_info.dart';
import 'package:weathi/domain/reoositores/location_repository.dart';

abstract class WeatherLocationState {}

class WeatherLocationLoadedStateState extends WeatherLocationState {
  final List<LocationInfo> locations;
  final int selectedIndex;

  WeatherLocationLoadedStateState({
    required this.locations,
    required this.selectedIndex,
  });

  WeatherLocationLoadedStateState copyWith({
    List<LocationInfo>? locations,
    int? selectedIndex,
  }) {
    return WeatherLocationLoadedStateState(
      locations: locations ?? this.locations,
      selectedIndex: selectedIndex ?? this.selectedIndex,
    );
  }
}

class WeatherLocationErrorState extends WeatherLocationState {
  final String error;

  WeatherLocationErrorState(this.error);
}

class WeatherLocationCubit extends Cubit<WeatherLocationState> {
  final LocationRepository repository;

  WeatherLocationCubit(this.repository)
      : super(
          WeatherLocationLoadedStateState(
            locations: [],
            selectedIndex: -1,
          ),
        ) {
    repository.getSavedLocations().listen((data) {
      final locations =
          data.any((e) => e.city == null) ? data : [LocationInfo.ip(), ...data];

      emit(
        WeatherLocationLoadedStateState(locations: locations, selectedIndex: 0),
      );
    }, onError: (e) {
      emit(WeatherLocationErrorState(e.toString()));
    });
  }

  void selectLocation(int index) {
    if (state is WeatherLocationLoadedStateState) {
      emit(
        (state as WeatherLocationLoadedStateState).copyWith(
          selectedIndex: index,
        ),
      );
    }
  }

  void addLocation(LocationInfo location) {
    repository.saveLocation(location);
  }

  void deleteLocation(LocationInfo location) {
    repository.deleteLocation(location);
  }
}
