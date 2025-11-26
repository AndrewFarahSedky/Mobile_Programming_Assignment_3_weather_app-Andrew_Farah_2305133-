import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';
import '../utils/constants.dart';

class WeatherService {
  // The weather brought the city's name
  Future<WeatherModel> fetchWeatherByCity(String city, String unit) async {
    final response = await http.get(
      Uri.parse(
        '${Constants.baseUrl}?q=$city&appid=${Constants.apiKey}&units=$unit',
      ),
    );

    if (response.statusCode == 200) {
      return WeatherModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load weather');
    }
  }

  // Get weather by coordinates (GPS - Optional Requirement)
  Future<WeatherModel> fetchWeatherByLocation(
    double lat,
    double lon,
    String unit,
  ) async {
    final response = await http.get(
      Uri.parse(
        '${Constants.baseUrl}?lat=$lat&lon=$lon&appid=${Constants.apiKey}&units=$unit',
      ),
    );

    if (response.statusCode == 200) {
      return WeatherModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load weather');
    }
  }
}
