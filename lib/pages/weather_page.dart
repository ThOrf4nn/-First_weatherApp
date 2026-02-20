import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:weather1/service/location_service.dart';
import 'package:weather1/service/weather_service.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  Future<Map<String, dynamic>> loadWeather() async {
  final locationService = LocationService();
  final weatherService = WeatherService();

  final position =
      await locationService.getCurrentLocation();

  final city =
      await locationService.getCityFromPosition(
        position.latitude,
        position.longitude,
      );

  final weather =
      await weatherService.fetchWeather(
        position.latitude,
        position.longitude,
      );

  return {
    "city": city,
    "weather": weather,
  };
}
 String getAnimation(String condition) {
  switch (condition.toLowerCase()) {
    case "clear":
      return "assets/lottie/foggy.json";
    case "rain":
      return "assets/rain.json";
    case "clouds":
      return "assets/lottie/cloudy.json";
    case "thunderstorm":
      return "assets/storm.json";
    default:
      return "";
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: FutureBuilder(
          future: loadWeather(),
          builder: (context, snapshot) {
            if(snapshot.connectionState == ConnectionState.none){
              return const Center(
                child: Text('No internet connection'),
              );
            }
            if (snapshot.connectionState ==
                ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
            if (snapshot.hasError) {
              return Center(
                child: Text(snapshot.error.toString()),
              );
            }
            final data = snapshot.data!;
            final weather = data["weather"];
        
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text("Area: ${weather.city}",
                      style: const TextStyle(fontSize: 22)),
                  Text("Temp: ${weather.temperature}°C",
                      style: const TextStyle(fontSize: 22)),
                  Text("description: ${weather.description}°C",
                      style: const TextStyle(fontSize: 22)),
                  Lottie.asset(
                    getAnimation(weather.condition)
                  )
                ],
              ),
            );
          },
        ),
      ),
    );
    
  }
}