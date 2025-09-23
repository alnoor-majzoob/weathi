import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:weathi/domain/entities/forecast_day.dart';
import 'package:weathi/presentation/bloc/theme_cubit.dart';

import 'package:weathi/presentation/util/build_ext.dart';
import 'package:weathi/presentation/util/exts.dart';
import 'package:weathi/presentation/util/weather_condition_icon.dart';

class HourlyDetails extends StatelessWidget {
  final List<Hourly> hours;

  const HourlyDetails({
    super.key,
    required this.hours,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(15),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainerLow.withOpacity(0.6),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Hourly conditions',
            style: context.textTheme.titleMedium,
          ),
          const Divider(
            thickness: 0.5,
          ),
          const SizedBox(
            height: 8,
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(
                hours.length,
                (index) {
                  final hourData = hours[index];

                  return _buildHour(
                    context,
                    hourData.time,
                    hourData.condition.code,
                    hourData.temp.toInt(),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHour(BuildContext context, String hour, int code, int temp) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            hour.toHourFormat(),
            style: context.textTheme.titleMedium,
          ),
          const SizedBox(
            height: 16,
          ),
          SvgPicture.asset(
            getWeatherConditionIcon(code),
            height: 35,
            width: 35,
            colorFilter:
                !context.watch<ThemeCubit>().isDarkMode && !context.isDarkTheme
                    ? ColorFilter.mode(
                        context.colorScheme.onSurface.withOpacity(0.6),
                        BlendMode.srcIn)
                    : null,
          ),
          const SizedBox(
            height: 16,
          ),
          Text(
            temp.toDegreeString(),
            style: context.textTheme.titleMedium,
          ),
        ],
      ),
    );
  }
}
