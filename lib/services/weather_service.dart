import 'package:dio/dio.dart';
import 'package:weather_app/models/weather_model.dart';

class WeatherService {
  final Dio dio = Dio();
  String baseurl = "http://api.weatherapi.com/v1";
  String apikey = "cea4ee904a814b55bc861820240909";
  Future<WeatherModel> getWeather(String city) async {
    try {
      Response response =
          await dio.get("$baseurl/forecast.json?key=$apikey&q=$city&days=1");
      WeatherModel weatherModel = WeatherModel.fromJson(response.data);
      return weatherModel;
    } on DioException catch (e) {
      String error = e.response?.data["error"]["message"] ?? "Error";
      throw Exception(error);
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}