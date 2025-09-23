import 'package:dio/dio.dart';
import 'package:weathi/core/result.dart';
import 'package:weathi/core/internet_checker.dart';
import 'package:weathi/data/data_sources/weather_local_source.dart';
import 'package:weathi/data/data_sources/weather_remote_datasource.dart';
import 'package:weathi/data/mapper/mapper_ext.dart';
import 'package:weathi/data/util/handle_dio_error.dart';
import 'package:weathi/domain/entities/forecast_data.dart';
import 'package:weathi/domain/entities/location_info.dart';
import 'package:weathi/domain/entities/weather_data.dart';
import 'package:weathi/domain/reoositores/weather_repository.dart';

class WeatherRepositoryImpl implements WeatherRepository {
  final WeatherLocalSource weatherLocalSource;
  final WeatherRemoteDatasource weatherRemoteDatasource;
  final InternetChecker internetChecker;

  WeatherRepositoryImpl({
    required this.weatherLocalSource,
    required this.weatherRemoteDatasource,
    required this.internetChecker,
  });

  @override
  Future<Result<WeatherData, String>> getCurrentData(LocationInfo info) async {
    final cacheData = await weatherLocalSource.getCurrentCache(info);

    if (cacheData != null) {
      final lastUpdated = DateTime.parse(cacheData.current.lastUpdated);
      final diff = DateTime.now().difference(lastUpdated);

      if (diff.inHours > 1) {
        final isConnected = await internetChecker.isConnected();

        // The network, is enable fetch data from remote source.
        if (isConnected) {
          try {
            // Fetch current data
            final data =
                await weatherRemoteDatasource.fetchCurrentData(info: info);
            // Cache current data
            await weatherLocalSource.setCurrentCache(info, data);
            return Result.success(data.toEntity());
          } on DioException catch (e) {
            return Result.error(handleDioError(e));
          } catch (e) {
            return Result.error('Something went wrong: $e');
          }
        } else {
          return Result.success(cacheData.toEntity());
        }
      }

      return Result.success(cacheData.toEntity());
    } else {
      final isConnected = await internetChecker.isConnected();

      // The network, is enable fetch data from remote source.
      if (isConnected) {
        try {
          // Fetch current data
          final data =
              await weatherRemoteDatasource.fetchCurrentData(info: info);
          // Cache current data
          await weatherLocalSource.setCurrentCache(info, data);
          return Result.success(data.toEntity());
        } on DioException catch (e) {
          return Result.error(handleDioError(e));
        } catch (e) {
          return Result.error('Something went wrong: $e');
        }
      } else {
        return Result.error('Please check your internet connection');
      }
    }
  }

  @override
  Future<Result<ForecastData, String>> getForecastData(
      LocationInfo info) async {
    final cacheData = await weatherLocalSource.getForecastCache(info);

    if (cacheData != null) {
      final lastUpdated = DateTime.parse(cacheData.current.lastUpdated);
      final diff = DateTime.now().difference(lastUpdated);

      if (diff.inHours > 1) {
        final isConnected = await internetChecker.isConnected();

        // The network, is enable fetch data from remote source.
        if (isConnected) {
          try {
            // Fetch current data
            final data =
                await weatherRemoteDatasource.fetchDaysForecast(info: info);
            // Cache current data
            await weatherLocalSource.setForecastCache(info, data);
            return Result.success(data.toEntity());
          } on DioException catch (e) {
            return Result.error(handleDioError(e));
          } catch (e) {
            return Result.error('Something went wrong: $e');
          }
        } else {
          return Result.success(cacheData.toEntity());
        }
      }

      return Result.success(cacheData.toEntity());
    } else {
      final isConnected = await internetChecker.isConnected();

      // The network, is enable fetch data from remote source.
      if (isConnected) {
        try {
          // Fetch current data
          final data =
              await weatherRemoteDatasource.fetchDaysForecast(info: info);
          // Cache current data
          await weatherLocalSource.setForecastCache(info, data);
          return Result.success(data.toEntity());
        } on DioException catch (e) {
          return Result.error(handleDioError(e));
        } catch (e) {
          return Result.error('Something went wrong: $e');
        }
      } else {
        return Result.error('Please check your internet connection');
      }
    }
  }
}
