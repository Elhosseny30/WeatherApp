import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weatherapp/cubits/get_weather_cubit/weather_states.dart';
import 'package:weatherapp/models/weather_model.dart';
import 'package:weatherapp/services/weather_news_services.dart';

class GetWeatherCubit extends Cubit<WeatherStates> {
  GetWeatherCubit() : super(InitialStateWeather());
  WeatherModel ?weatherModel;
  getWeather({required String cityName}) async {
    try {
      weatherModel = await WeatherNewsServices(
        dio: Dio(),
      ).getCurrentWeather(cityName: cityName);
      emit(LoadedStateWeather());
    } catch (e) {
      emit(FailureStateWeather());
    }
  }
}
