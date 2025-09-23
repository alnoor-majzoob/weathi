import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weathi/presentation/bloc/forecast_data_cubit.dart';
import 'package:weathi/presentation/bloc/weather_data_cubit.dart';
import 'package:weathi/presentation/bloc/weather_location_cubit.dart';
import 'package:weathi/presentation/screens/location_weather_screen.dart';
import 'package:weathi/presentation/util/build_ext.dart';
import 'package:weathi/presentation/widgets/dot_indicator.dart';
import 'package:weathi/service_locator.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          BlocBuilder<WeatherLocationCubit, WeatherLocationState>(
            builder: (context, state) {
              if (state is WeatherLocationLoadedStateState) {
                return PageView.builder(
                  itemBuilder: (context, index) {
                    final location = state.locations[index];

                    return MultiBlocProvider(
                      providers: [
                        BlocProvider(
                          create: (context) => WeatherDataCubit(
                              serviceLocator(), serviceLocator(), location)
                            ..fetch(),
                        ),
                        BlocProvider(
                          create: (context) => ForecastDataCubit(
                              serviceLocator(), serviceLocator(), location)
                            ..fetch(),
                        ),
                      ],
                      child: const LocationWeatherScreen(),
                    );
                  },
                  itemCount: state.locations.length,
                  onPageChanged:
                      context.read<WeatherLocationCubit>().selectLocation,
                );
              }

              return const SizedBox();
            },
          ),
          Positioned(
            bottom: 15,
            left: 0,
            right: 0,
            child: SafeArea(
              child: BlocBuilder<WeatherLocationCubit, WeatherLocationState>(
                builder: (context, state) {
                  if (state is WeatherLocationLoadedStateState) {
                    return Center(
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 400),
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: context.colorScheme.primaryContainer
                              .withOpacity(0.5),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: DotInicator(
                          size: 8,
                          dotsCount: state.locations.length,
                          space: 2,
                          selectedIndex: state.selectedIndex,
                          duration: const Duration(milliseconds: 200),
                        ),
                      ),
                    );
                  }

                  return const SizedBox();
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
