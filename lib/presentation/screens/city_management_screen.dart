import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weathi/presentation/bloc/search_city_cubit.dart';
import 'package:weathi/presentation/bloc/weather_location_cubit.dart';
import 'package:weathi/presentation/screens/search_city_screen.dart';
import 'package:weathi/presentation/util/build_ext.dart';
import 'package:weathi/service_locator.dart';

class CityManagementScreen extends StatelessWidget {
  const CityManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cities'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
      ),
      backgroundColor: context.colorScheme.surface,
      body: BlocBuilder<WeatherLocationCubit, WeatherLocationState>(
          builder: (context, state) {
        if (state is WeatherLocationErrorState) {
          return Text(
            state.error,
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.colorScheme.error,
            ),
          );
        }

        state as WeatherLocationLoadedStateState;
        final locations = state.locations.where((e) => e.city != null);

        return ListView.builder(
          itemCount: locations.length,
          itemBuilder: (context, index) {
            final location = locations.elementAt(index);

            return ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 35),
              title: Text(location.city!.name),
              subtitle: Text(location.city!.country),
              trailing: IconButton(
                onPressed: () => context
                    .read<WeatherLocationCubit>()
                    .deleteLocation(location),
                icon: const Icon(Icons.delete),
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.goTo(
          MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) => SearchCityCubit(
                  serviceLocator(),
                ),
              ),
              BlocProvider<WeatherLocationCubit>.value(
                value: context.read(),
              ),
            ],
            child: const SearchCityScreen(),
          ),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }
}
