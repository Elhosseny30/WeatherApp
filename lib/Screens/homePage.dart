import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weatherapp/Screens/searchView.dart';
import 'package:weatherapp/Widgets/noWeatherBody.dart';
import 'package:weatherapp/Widgets/weartherInfoBody.dart';
import 'package:weatherapp/cubits/get_weather_cubit/weather_cubit.dart';
import 'package:weatherapp/cubits/get_weather_cubit/weather_states.dart';
import 'package:weatherapp/cubits/light_dart_cubit/light_dark_cubit.dart';

bool check = false;

class homePage extends StatelessWidget {
  const homePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // backgroundColor: const Color.fromARGB(255, 70, 132, 193),
        title: Text(
          "Weather App",
          style: TextStyle(fontSize: 32 /* color: Colors.white*/),
        ),
        actions: [
          IconButton(
            onPressed: BlocProvider.of<LightDarkCubit>(context).onPressed,
            icon: Icon(Icons.dark_mode),
            color: Colors.white,
            iconSize: 32,
          ),
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return searchView();
                  },
                ),
              );
            },
            icon: Icon(Icons.search),
            color: Colors.white,
            iconSize: 32,
          ),
        ],
      ),

      body: BlocBuilder<GetWeatherCubit, WeatherStates>(
        builder: (context, state) {
          if (state is InitialStateWeather) {
            return noWeatherBody();
          } else if (state is LoadedStateWeather) {
            return weatherInfo();
          } else {
            return const Text("oops there is an error!!");
          }
        },
      ),
    );
  }
}
