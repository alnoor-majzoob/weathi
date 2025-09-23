import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:weathi/domain/entities/forecast_data.dart';
import 'package:weathi/presentation/bloc/theme_cubit.dart';
import 'package:weathi/presentation/util/build_ext.dart';

class WeatherDetailsScreen extends StatelessWidget {
  final ForecastData data;

  const WeatherDetailsScreen({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    final dayDetails =
        data.forecastDays.isEmpty ? null : data.forecastDays.first;
    final hourDetails = dayDetails?.currentHour;

    return Scaffold(
      appBar: AppBar(
        title: Text(data.name),
        centerTitle: true,
        backgroundColor: Colors.transparent,
      ),
      body: GridView(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1 / 0.8,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 25),
        children: [
          _buildDetailsItem(
            context,
            'lib/assets/icons/sunrise.svg',
            'Sunrise',
            dayDetails?.sunrise,
          ),
          _buildDetailsItem(
            context,
            'lib/assets/icons/sunset.svg',
            'Sunset',
            dayDetails?.sunset,
          ),
          _buildDetailsItem(
            context,
            'lib/assets/icons/moonrise.svg',
            'Moonrise',
            dayDetails?.moonrise,
          ),
          _buildDetailsItem(
            context,
            'lib/assets/icons/moonset.svg',
            'Moonset',
            dayDetails?.moonset,
          ),
          _buildDetailsItem(
            context,
            'lib/assets/icons/windsock.svg',
            'Wind dir',
            hourDetails?.windDir,
          ),
          _buildDetailsItem(
            context,
            'lib/assets/icons/wind.svg',
            'Wind',
            '${hourDetails?.windSpeed ?? ''} kph',
          ),
          _buildDetailsItem(
            context,
            'lib/assets/icons/uv-index.svg',
            'Uv index',
            dayDetails?.uv.toString(),
          ),
          _buildDetailsItem(
            context,
            'lib/assets/icons/raindrops.svg',
            'Humidity',
            hourDetails?.humidity.toString(),
          ),
        ],
      ),
    );
  }

  Container _buildDetailsItem(BuildContext context, icon, title, body) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainerLow.withOpacity(0.6),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Row(
            children: [
              SvgPicture.asset(
                icon,
                height: 32,
                width: 32,
                colorFilter: !context.watch<ThemeCubit>().isDarkMode &&
                        !context.isDarkTheme
                    ? ColorFilter.mode(
                        context.colorScheme.onSurface.withOpacity(0.6),
                        BlendMode.srcIn)
                    : null,
              ),
              const SizedBox(
                width: 6,
              ),
              Text(
                title,
                style: context.textTheme.bodyLarge?.copyWith(
                  color: context.colorScheme.onSurface.withOpacity(0.6),
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
          Expanded(
            child: Center(
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  body ?? '',
                  style: context.textTheme.headlineMedium,
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
