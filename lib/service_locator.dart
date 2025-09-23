import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get_it/get_it.dart';
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';
import 'package:weathi/core/constants.dart';
import 'package:weathi/core/internet_checker.dart';
import 'package:weathi/data/data_sources/weather_local_source.dart';
import 'package:weathi/data/data_sources/weather_remote_datasource.dart';
import 'package:weathi/data/repositores/location_repository_impl.dart';
import 'package:weathi/data/repositores/weather_repository_impl.dart';
import 'package:weathi/domain/reoositores/location_repository.dart';
import 'package:weathi/domain/reoositores/weather_repository.dart';

import 'package:path/path.dart' as p;

final serviceLocator = GetIt.instance;

Future initAppModules() async {
  final pathDir = await getApplicationDocumentsDirectory();
  Hive.init(
    p.join(
      pathDir.path,
      'weathi',
    ),
  );

  serviceLocator.registerLazySingleton(
    () => Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
      ),
    )..interceptors.add(LogInterceptor(
        requestHeader: false,
        responseHeader: false,
        responseBody: true,
        error: true,
      )),
  );
  serviceLocator.registerLazySingleton<InternetChecker>(
    () => InternetCheckerImpl(
      connectivity: Connectivity(),
    ),
  );
  await _initDatasources();
  await _initRepositories();
  await _initCubits();
}

Future _initDatasources() async {
  final cachedBox = await Hive.openBox<String>('cache_box');

  serviceLocator.registerLazySingleton<WeatherLocalSource>(
      () => WeatherLocalSourceImpl(cacheBox: cachedBox));

  serviceLocator.registerLazySingleton<WeatherRemoteDatasource>(
      () => WeatherRemoteDatasourceImpl(dio: serviceLocator()));
  // serviceLocator.registerLazySingleton<WeatherRemoteDatasource>(
  //     () => MockWeatherRemoteSource());
}

Future _initRepositories() async {
  final locationBox = await Hive.openBox<String>('location_box');

  serviceLocator.registerLazySingleton<LocationRepository>(
    () => LocationRepositoryImpl(
      geolocator: Geolocator(),
      cacheBox: locationBox,
      weatherRemoteDatasource: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton<WeatherRepository>(
    () => WeatherRepositoryImpl(
      weatherLocalSource: serviceLocator(),
      weatherRemoteDatasource: serviceLocator(),
      internetChecker: serviceLocator(),
    ),
  );
}

Future _initCubits() async {}
