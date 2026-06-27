import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weatherapp/cubits/get_weather_cubit/weather_cubit.dart';
import 'package:weatherapp/main.dart';
import 'package:weatherapp/models/weather_model.dart';


class weatherInfo extends StatelessWidget {
  const weatherInfo({super.key});
  
  @override
  Widget build(BuildContext context) {
    WeatherModel weatherModel = BlocProvider.of<GetWeatherCubit>(context).weatherModel!;
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              getThemeColor(BlocProvider.of<GetWeatherCubit>(context).weatherModel!.weatherCondition),
              getThemeColor(BlocProvider.of<GetWeatherCubit>(context).weatherModel!.weatherCondition)[300]!,
              getThemeColor(BlocProvider.of<GetWeatherCubit>(context).weatherModel!.weatherCondition)[50]!,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            
            Spacer(flex: 2),
            Text(
              weatherModel.cityName,
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            Text(
              weatherModel.country,
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
        
            Text(
              "updated at ${weatherModel.date.hour}:${weatherModel.date.minute}",
              style: TextStyle(
                color: const Color.fromARGB(255, 56, 52, 52),
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            Spacer(flex: 1),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Spacer(flex: 1),
                Image.network("https:${weatherModel.image}"),
                Spacer(flex: 1),
                Text(
                  weatherModel.avgTemp.round().toString(),
                  style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
                ),
                Spacer(flex: 1),
                Column(
                  children: [
                    Text(
                      "MaxTemp:${weatherModel.maxTemp.round()}",
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    Text(
                      "MinTemp:${weatherModel.minTemp.round()}",
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                  ],
                ),
                Spacer(flex: 1),
              ],
            ),
            Spacer(flex: 1),
            Text(
              weatherModel.weatherCondition,
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            Spacer(flex: 2),
          ],
        ),
      ),
    );
  }
}

LinearGradient getLinearColor(String ? condition)
{
  if (condition == null) {
    return LinearGradient(
          colors: [const Color.fromARGB(255, 53, 48, 47), const Color.fromARGB(255, 42, 39, 19), const Color.fromARGB(255, 1, 8, 13)],);
  }

  final c = condition.toLowerCase().trim();

  if (c.contains('sunny') || c.contains('clear')) {
    return LinearGradient(
          colors: [Colors.red, Colors.yellow, Colors.blue],);
  }
  if (c.contains('partly') && c.contains('cloudy') || c == 'partly cloudy') {
    return LinearGradient(
          colors: [Colors.red, Colors.yellow, Colors.blue],);
  }
  if (c.contains('cloud') || c.contains('overcast')) {
    return LinearGradient(
          colors: [Colors.red, Colors.yellow, Colors.blue],);
  }
  if (c.contains('mist') || c.contains('fog') || c.contains('freezing fog')) {
    return LinearGradient(
          colors: [Colors.red, Colors.yellow, Colors.blue],);
  }
  if (c.contains('drizzle') || c.contains('rain') || c.contains('shower')) {
    return LinearGradient(
          colors: [Colors.red, Colors.yellow, Colors.blue],);
  }
  if (c.contains('sleet') || c.contains('ice') || c.contains('freezing')) {
    return LinearGradient(
          colors: [Colors.red, Colors.yellow, Colors.blue],);
  }
  if (c.contains('snow') || c.contains('blizzard')) {
    return LinearGradient(
          colors: [Colors.red, Colors.yellow, Colors.blue],);
  }
  if (c.contains('thunder')) {
    return LinearGradient(
          colors: [Colors.red, Colors.yellow, Colors.blue],);
  }

  // fallback
  return LinearGradient(
          colors: [const Color.fromARGB(255, 98, 63, 60), const Color.fromARGB(255, 53, 51, 28), const Color.fromARGB(255, 36, 68, 94)],);
}