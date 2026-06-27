import 'package:dio/dio.dart';
import 'package:weatherapp/models/weather_model.dart';

class WeatherNewsServices {
  final Dio dio;
  String baseUrl = "https://api.weatherapi.com/v1";
  String apiKey = "bb9b43f34cd345b9b0b194527252210";
  WeatherNewsServices({required this.dio});

  Future<WeatherModel> getCurrentWeather({required String cityName}) async {
    try {
      Response response = await dio.get(
        "$baseUrl/forecast.json?key=$apiKey&q=$cityName&days=1&aqi=no&alerts=no");

      // Response response = await dio.get(
      //   "$baseUrl/forecast.json",
      //   queryParameters: {
      //     "key": apiKey,
      //     "q": cityName,
      //     "days": 1,
      //     "aqi": "no",
      //     "alerts": "no",
      //   },
      // );
      WeatherModel weatherModel = WeatherModel.fromJson(response.data);
      return weatherModel;
    } on DioException catch (e) {
      final String errorMessage =
          e.response?.data['error']['message'] ??
          "oops there was an error try later!!";
      throw Exception(errorMessage);
    } catch (e) {
      throw Exception("oops there was an error try later!!");
    }
  }
}
