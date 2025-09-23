import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weathi/domain/entities/forecast_data.dart';
import 'package:weathi/presentation/bloc/forecast_data_cubit.dart';
import 'package:weathi/presentation/bloc/weather_data_cubit.dart';
import 'package:weathi/presentation/screens/weather_details_screen.dart';
import 'package:weathi/presentation/util/build_ext.dart';
import 'package:weathi/presentation/widgets/days_details.dart';
import 'package:weathi/presentation/widgets/hourly_details.dart';
import 'package:weathi/presentation/widgets/loader.dart';
import 'package:weathi/presentation/widgets/retry_widget.dart';
import 'package:weathi/presentation/widgets/show_more_details_button.dart';
import 'package:weathi/presentation/widgets/top_details.dart';

class LocationWeatherScreen extends StatelessWidget {
  const LocationWeatherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Stack(
        children: [
          Scaffold(
            backgroundColor: Colors.transparent,
            body: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(
                    height: context.mediaQuery.size.height * 0.35,
                    child: BlocBuilder<WeatherDataCubit, WeatherDataState>(
                        builder: (context, state) {
                      if (state is WeatherDataLoadingState) {
                        return const Loader();
                      } else if (state is WeatherDataErrorState) {
                        return RetryWidget(
                          explain: state.error,
                          onRetry: context.read<WeatherDataCubit>().fetch,
                        );
                      }

                      final data = (state as WeatherDataLoadedState).data;

                      return TopDetails(
                        city: data.city,
                        temp: data.tempC.toInt(),
                        conditionText: data.condition.text,
                        feelsLike: data.feelslikeC.toInt(),
                        isUserLocation: context
                                .read<WeatherDataCubit>()
                                .locationInfo
                                .city ==
                            null,
                      );
                    }),
                  ),
                  BlocBuilder<ForecastDataCubit, ForecastDataState>(
                    builder: (context, state) {
                      if (state is ForecastDataLoadingState) {
                        return const Loader();
                      } else if (state is ForecastDataErrorState) {
                        return RetryWidget(
                          explain: state.error,
                          onRetry: context.read<ForecastDataCubit>().fetch,
                        );
                      }

                      final data = (state as ForecastDataLoadedState).data;

                      return Column(
                        children: [
                          HourlyDetails(
                            hours: data.hours,
                          ),
                          DaysDetails(
                            days: data.forecastDays,
                          ),
                          ShowMoreDetailsButton(
                            onClick: () => _goToDetailsScreen(context, data),
                          ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  _goToDetailsScreen(BuildContext context, ForecastData data) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => WeatherDetailsScreen(
          data: data,
        ),
      ),
    );
  }
}
