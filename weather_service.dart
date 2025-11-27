import 'dart:convert';
import 'package:http/http.dart' as http;
import 'models.dart';

class WeatherService {
  final String apiKey = "8a06465aafc867d42b40b9f128f0d0a1";

  Future<WeatherModel?> fetchWeather(String city) async {
    final url = Uri.parse(
      "https://api.openweathermap.org/data/2.5/weather?q=$city&units=metric&appid=$apiKey",
    );

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return WeatherModel.fromJson(data);
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }
}
