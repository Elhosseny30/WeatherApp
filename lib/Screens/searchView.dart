import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weatherapp/cubits/get_weather_cubit/weather_cubit.dart';


class searchView extends StatelessWidget {
  const searchView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // backgroundColor: Colors.blue,
        title: Text(
          "Search City",
          style: TextStyle(fontSize: 24, /*color: Colors.white*/),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: TextField(
            textInputAction: TextInputAction.done,
            onSubmitted: (value) async {
              BlocProvider.of<GetWeatherCubit>(context).getWeather(cityName: value);
              Navigator.of(context).pop();
            },
            decoration: InputDecoration(
              labelText: 'Search',
              contentPadding: EdgeInsets.symmetric(
                vertical: 32,
                horizontal: 16,
              ),
              suffixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
              hint: Text("Enter City Name", style: TextStyle(fontSize: 18)),
            ),
          ),
        ),
      ),
    );
  }
}
