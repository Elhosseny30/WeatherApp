import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weatherapp/Screens/homePage.dart';
import 'package:weatherapp/cubits/get_weather_cubit/weather_cubit.dart';
import 'package:weatherapp/cubits/get_weather_cubit/weather_states.dart';
import 'package:weatherapp/cubits/light_dart_cubit/light_dark_cubit.dart';
import 'package:weatherapp/cubits/light_dart_cubit/states.dart';

void main() {
  runApp(WeatherApp());
}

void getCurrentWeather({required Dio dio}) {}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  // Widget build(BuildContext context) {
  //   return BlocProvider(
  //     create: (context) => GetWeatherCubit(),
  //     child: Builder(
  //       builder: (context) => BlocBuilder<GetWeatherCubit, WeatherStates>(
  //         builder: (context, state) {
  //           return MaterialApp(
  //             theme: ThemeData(
  //               useMaterial3: false,
  //               primarySwatch: getThemeColor(
  //                 BlocProvider.of<GetWeatherCubit>(
  //                   context,
  //                 ).weatherModel?.weatherCondition,
  //               ),
  //             ),
  //             debugShowCheckedModeBanner: false,
  //             home: homePage(),
  //           );
  //         },
  //       ),
  //     ),
  //   );
  // }
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => GetWeatherCubit()),
        BlocProvider(create: (context) => LightDarkCubit()),
      ],
      child: Builder(
        builder: (context) => BlocBuilder<GetWeatherCubit, WeatherStates>(
          builder: (context, state) {
            return BlocBuilder<LightDarkCubit, LightDartkStates>(
              builder: (context, state) {
                return MaterialApp(
                  theme: (state is DarkState)?ThemeData.dark() :ThemeData(
                    useMaterial3: false,
                    primarySwatch: getThemeColor(
                      BlocProvider.of<GetWeatherCubit>(
                        context,
                      ).weatherModel?.weatherCondition,
                    ),
                  ),
                  debugShowCheckedModeBanner: false,
                  home: homePage(),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

@override
MaterialColor getThemeColor(String? condition) {
  if (condition == null) {
    return Colors.blueGrey;
  }

  final c = condition.toLowerCase().trim();

  if (c.contains('sunny') || c.contains('clear')) {
    return Colors.amber;
  }
  if (c.contains('partly') && c.contains('cloudy') || c == 'partly cloudy') {
    return Colors.orange;
  }
  if (c.contains('cloud') || c.contains('overcast')) {
    return Colors.blueGrey;
  }
  if (c.contains('mist') || c.contains('fog') || c.contains('freezing fog')) {
    return Colors.grey;
  }
  if (c.contains('drizzle') || c.contains('rain') || c.contains('shower')) {
    return Colors.blue;
  }
  if (c.contains('sleet') || c.contains('ice') || c.contains('freezing')) {
    return Colors.cyan;
  }
  if (c.contains('snow') || c.contains('blizzard')) {
    return Colors.lightBlue;
  }
  if (c.contains('thunder')) {
    return Colors.deepPurple;
  }

  // fallback
  return Colors.blue;
}
