import 'package:bloc/bloc.dart';
import 'package:weathi/domain/entities/location_info.dart';

import 'package:weathi/domain/entities/weather_data.dart';
import 'package:weathi/domain/reoositores/location_repository.dart';
import 'package:weathi/domain/reoositores/weather_repository.dart';
import 'package:weathi/presentation/util/exts.dart';

abstract class WeatherDataState {}

class WeatherDataInitialState extends WeatherDataState {}

class WeatherDataLoadingState extends WeatherDataState {}

class WeatherDataErrorState extends WeatherDataState {
  final String error;

  WeatherDataErrorState(this.error);
}

class WeatherDataLoadedState extends WeatherDataState {
  final WeatherData data;

  WeatherDataLoadedState(this.data);
}

class WeatherDataCubit extends Cubit<WeatherDataState> {
  final WeatherRepository weatherRepository;
  final LocationRepository locationRepository;
  final LocationInfo locationInfo;

  WeatherDataCubit(
    this.weatherRepository,
    this.locationRepository,
    this.locationInfo,
  ) : super(WeatherDataInitialState());

  void fetch() async {
    tryEmit(WeatherDataLoadingState());

    final location = await _initLocation(locationInfo);

    final dataResult = await weatherRepository.getCurrentData(location);

    dataResult.fold(
      onSuccess: (data) {
        tryEmit(WeatherDataLoadedState(data));
      },
      onError: (error) {
        tryEmit(WeatherDataErrorState(error));
      },
    );
  }

  Future<LocationInfo> _initLocation(LocationInfo info) async {
    if (info.city != null) {
      return info;
    }

    final geoLocationResult = await locationRepository.getCurrentLocation();
    if (geoLocationResult.isSuccess) {
      if (geoLocationResult.value.coordinate == null) {
        return info;
      }

      return geoLocationResult.value;
    }

    return info;
  }
}
