import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:weathi/domain/entities/forecast_day.dart';
import 'package:weathi/presentation/bloc/theme_cubit.dart';
import 'package:weathi/presentation/util/build_ext.dart';
import 'package:weathi/presentation/util/exts.dart';
import 'package:weathi/presentation/util/weather_condition_icon.dart';

class DaysDetails extends StatelessWidget {
  final List<ForecastDay> days;

  const DaysDetails({
    super.key,
    required this.days,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.linear,
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 7.5),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainerLow.withOpacity(0.6),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.calendar_month_rounded,
                size: 16,
              ),
              const SizedBox(
                width: 6,
              ),
              Text(
                '7-Days forecast',
                style: context.textTheme.titleMedium,
              ),
            ],
          ),
          const Divider(
            thickness: 0.5,
          ),
          const SizedBox(
            height: 8,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: List.generate(
                days.length,
                (index) {
                  final dayData = days[index];

                  return _buildDay(
                    context,
                    dayData.date,
                    dayData.condition.code,
                    dayData.maxTemp.toInt(),
                    dayData.minTemp.toInt(),
                  );
                },
              ).toList(),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildDay(
      BuildContext context, String day, int code, int maxTemp, int minTemp) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        mainAxisSize: MainAxisSize.min,
        children: [
          Expanded(
            child: Text(
              day.toDayFormat(),
              style: context.textTheme.titleMedium,
            ),
          ),
          Expanded(
            child: Align(
              alignment: Alignment.centerLeft,
              child: SvgPicture.asset(
                getWeatherConditionIcon(code),
                height: 28,
                width: 28,
                colorFilter: !context.watch<ThemeCubit>().isDarkMode &&
                        !context.isDarkTheme
                    ? ColorFilter.mode(
                        context.colorScheme.onSurface.withOpacity(0.6),
                        BlendMode.srcIn)
                    : null,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  'Min: ${minTemp.toDegreeString()}',
                  style: context.textTheme.titleSmall,
                ),
                Text(
                  'Max: ${maxTemp.toDegreeString()}',
                  style: context.textTheme.titleSmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
