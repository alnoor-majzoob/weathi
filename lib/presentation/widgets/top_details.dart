import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weathi/presentation/bloc/weather_location_cubit.dart';
import 'package:weathi/presentation/screens/setting_screen.dart';
import 'package:weathi/presentation/util/build_ext.dart';
import 'package:weathi/presentation/util/exts.dart';

class TopDetails extends StatelessWidget {
  final String city;
  final int temp;
  final String conditionText;
  final int feelsLike;
  final bool isUserLocation;

  const TopDetails({
    super.key,
    required this.city,
    required this.temp,
    required this.conditionText,
    required this.feelsLike,
    required this.isUserLocation,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AnimatedOpacity(
                duration: const Duration(milliseconds: 200),
                opacity: isUserLocation ? 1 : 0,
                child: const Icon(Icons.location_on),
              ),
              Text(
                city,
                style: context.textTheme.headlineLarge,
              ),
              IconButton(
                onPressed: () => context.goTo(
                    BlocProvider<WeatherLocationCubit>.value(
                        value: context.read(), child: const SettingScreen())),
                icon: const Icon(Icons.settings),
              )
            ],
          ),
        ),
        Text(
          temp.toDegreeString(),
          style: context.textTheme.titleLarge?.copyWith(
            fontSize: (context.mediaQuery.size.height * 0.33) * 0.5,
            fontWeight: FontWeight.w100,
          ),
        ),
        Text(
          conditionText,
          style: context.textTheme.titleLarge,
        ),
        Text(
          'Feels like: ${feelsLike.toDegreeString()}',
          style: context.textTheme.titleMedium,
        ),
      ],
    );
  }
}
