import 'package:bloc/bloc.dart';
import 'package:weathi/domain/entities/forecast_data.dart';
import 'package:weathi/domain/entities/location_info.dart';
import 'package:weathi/domain/reoositores/location_repository.dart';
import 'package:weathi/domain/reoositores/weather_repository.dart';
import 'package:weathi/presentation/util/exts.dart';

abstract class ForecastDataState {}

class ForecastDataInitialState extends ForecastDataState {}

class ForecastDataLoadingState extends ForecastDataState {}

class ForecastDataErrorState extends ForecastDataState {
  final String error;

  ForecastDataErrorState(this.error);
}

class ForecastDataLoadedState extends ForecastDataState {
  final ForecastData data;

  ForecastDataLoadedState(this.data);
}

class ForecastDataCubit extends Cubit<ForecastDataState> {
  final WeatherRepository weatherRepository;
  final LocationRepository locationRepository;
  final LocationInfo locationInfo;

  ForecastDataCubit(
    this.weatherRepository,
    this.locationRepository,
    this.locationInfo,
  ) : super(ForecastDataInitialState());

  void fetch() async {
    tryEmit(ForecastDataLoadingState());

    final location = await _initLocation(locationInfo);
    final dataResult = await weatherRepository.getForecastData(location);
    dataResult.fold(
      onSuccess: (data) {
        tryEmit(ForecastDataLoadedState(data));
      },
      onError: (error) {
        tryEmit(ForecastDataErrorState(error));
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
