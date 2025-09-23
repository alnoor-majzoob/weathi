import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rxdart/rxdart.dart';
import 'package:weathi/domain/entities/location_info.dart';
import 'package:weathi/presentation/bloc/search_city_cubit.dart';
import 'package:weathi/presentation/bloc/weather_location_cubit.dart';
import 'package:weathi/presentation/util/build_ext.dart';
import 'package:weathi/presentation/widgets/loader.dart';
import 'package:weathi/presentation/widgets/retry_widget.dart';

class SearchCityScreen extends StatefulWidget {
  const SearchCityScreen({super.key});

  @override
  State<SearchCityScreen> createState() => _SearchCityScreenState();
}

class _SearchCityScreenState extends State<SearchCityScreen> {
  late final searchController = TextEditingController();
  final searchSubject = BehaviorSubject<String>();

  @override
  void initState() {
    super.initState();

    searchSubject.debounceTime(const Duration(seconds: 1)).listen((query) {
      // ignore: use_build_context_synchronously
      final searchCubit = context.read<SearchCityCubit>();
      searchCubit.search(query);
    });
  }

  @override
  void dispose() {
    searchSubject.close();
    super.dispose();
  }

  void _onTextChanged(String value) {
    searchSubject.add(value);
  }

  @override
  Widget build(BuildContext context) {
    final searchCubit = context.read<SearchCityCubit>();
    final locationCubit = context.watch<WeatherLocationCubit>();

    return Scaffold(
      appBar: AppBar(
        title: Padding(
          padding: const EdgeInsets.all(8.0).copyWith(
            left: 0,
          ),
          child: SearchBar(
            controller: searchController,
            autoFocus: true,
            elevation: const WidgetStatePropertyAll(0),
            hintText: 'Search city',
            onChanged: _onTextChanged,
            trailing: const [
              Icon(
                Icons.search,
              ),
              SizedBox(
                width: 6,
              ),
            ],
          ),
        ),
        backgroundColor: Colors.transparent,
      ),
      backgroundColor: context.colorScheme.surface,
      body: BlocBuilder<SearchCityCubit, SearchCityState>(
        builder: (context, state) {
          if (state is SearchCityLoadingState) {
            return const Loader();
          }

          if (state is SearchCityErrorState) {
            return RetryWidget(
              explain: state.error,
              onRetry: () => searchCubit.search(searchController.text),
            );
          }

          if (state is SearchCityLoadedState) {
            return ListView.builder(
              itemCount: state.locations.length,
              itemBuilder: (context, index) {
                final location = state.locations[index];
                final List<LocationInfo> savedLocations = locationCubit.state
                        is WeatherLocationLoadedStateState
                    ? (locationCubit.state as WeatherLocationLoadedStateState)
                        .locations
                    : [];
                final isAlreadyAdded =
                    savedLocations.any((e) => e.city?.id == location.city!.id);

                return ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 35),
                  title: Text(location.city!.name),
                  subtitle: Text(location.city!.country),
                  trailing: IconButton(
                    onPressed: () {
                      if (isAlreadyAdded) {
                        locationCubit.deleteLocation(location);
                      } else {
                        locationCubit.addLocation(location);
                      }
                    },
                    icon: isAlreadyAdded
                        ? const Icon(Icons.remove)
                        : const Icon(
                            Icons.add,
                          ),
                  ),
                );
              },
            );
          }
          return const SizedBox();
        },
      ),
    );
  }
}
