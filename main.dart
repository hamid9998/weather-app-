import 'package:flutter/material.dart';
import 'models.dart';
import 'weather_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WeatherPage(),
    );
  }
}

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  final TextEditingController cityController = TextEditingController();
  final WeatherService weatherService = WeatherService();

  WeatherModel? weatherData;
  String error = "";

  void getWeather() async {
    if (cityController.text.isEmpty) {
      setState(() {
        error = "Please enter a city name";
      });
      return;
    }

    final data = await weatherService.fetchWeather(cityController.text);

    if (data == null) {
      setState(() {
        error = "City not found or API error";
        weatherData = null;
      });
    } else {
      setState(() {
        weatherData = data;
        error = "";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        title: const Text("Simple Weather App",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.blue,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Center(
        child: Container(
          width: 320,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: cityController,
                decoration: const InputDecoration(
                  hintText: "Enter city name",
                ),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: getWeather,
                child: const Text("Get Weather"),
              ),
              const SizedBox(height: 20),
              if (weatherData != null) ...[
                Text(
                  weatherData!.cityName,
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold),
                ),
                Text("Temperature: ${weatherData!.temperature} °C"),
                Text("Weather: ${weatherData!.description}"),
                Text("Humidity: ${weatherData!.humidity}%"),
              ],
              if (error.isNotEmpty)
                Text(
                  error,
                  style: const TextStyle(color: Colors.red),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
