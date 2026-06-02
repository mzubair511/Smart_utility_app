import 'package:http/http.dart' as http;
import 'dart:convert';

import '../Weather_Models/weather_model.dart';


class WeatherServices {
  final String apikey = '67544ec091bbe8210729f31030b17dbe';

  Future<Weather> featchWeather(String cityName) async {
    final url = Uri.parse(
      'https://api.openweathermap.org/data/2.5/weather?q=$cityName&appid=$apikey&units=metric',
    );

    final response = await http.get(url);
    final data = json.decode(response.body);

    if (response.statusCode == 200 && data['cod'] == 200) {
      return Weather.fromJson(data);
    } else {
      throw Exception(data['message'] ?? "Something went wrong");
    }
  }
}