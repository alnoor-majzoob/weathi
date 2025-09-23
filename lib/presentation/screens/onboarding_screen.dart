import 'package:concentric_transition/page_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:weathi/presentation/bloc/weather_location_cubit.dart';
import 'package:weathi/presentation/screens/home_screen.dart';
import 'package:weathi/presentation/util/build_ext.dart';
import 'package:weathi/service_locator.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  List<OnBoardingModel> get _models => [
        OnBoardingModel(
          title: 'Stay Ahead of the Weather',
          subtitile:
              'Get accurate, 7-days forecasts at your fingertips, wherever you are.',
          icon: 'lib/assets/icons/clear-day.svg',
        ),
        OnBoardingModel(
          title: 'Plan Every Moment',
          subtitile:
              'Check detailed daily and hourly forecasts to make smarter decisions every day.',
          icon: 'lib/assets/icons/barometer.svg',
        ),
        OnBoardingModel(
          title: 'Weather Made Easy',
          subtitile:
              'Enjoy a clean, user-friendly interface designed to give you the forecast without the clutter.',
          icon: 'lib/assets/icons/cloudy.svg',
        ),
      ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ConcentricPageView(
        colors: <Color>[
          context.colorScheme.primary,
          context.colorScheme.tertiary,
          context.colorScheme.secondary,
        ],
        itemCount: _models.length, // null = infinity
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (int index) {
          final model = _models[index];

          return Padding(
            padding: const EdgeInsets.all(25),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(35),
                  decoration: BoxDecoration(
                    color: context.colorScheme.surfaceContainerLow
                        .withOpacity(0.5),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: SvgPicture.asset(
                    model.icon,
                    width: context.mediaQuery.size.width * 0.25,
                    height: context.mediaQuery.size.width * 0.25,
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
                Text(
                  model.title,
                  style: context.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(
                  height: 6,
                ),
                Text(
                  model.subtitile,
                  style: context.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        },
        onFinish: () => context.goTo(
          BlocProvider(
            create: (context) => WeatherLocationCubit(
              serviceLocator(),
            ),
            child: const HomeScreen(),
          ),
        ),
      ),
    );
  }
}

class OnBoardingModel {
  final String title;
  final String subtitile;
  final String icon;

  OnBoardingModel({
    required this.title,
    required this.subtitile,
    required this.icon,
  });
}
