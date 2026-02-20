import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:weather1/model/weather_model.dart';
class WeatherService {
  static const String _apiKey = 'c6682c72415c43d5b39b16fe8d67f8d9';
  Future<Weather> fetchWeather(double lat , double lon) async{
    final url =
        'https://api.openweathermap.org/data/2.5/weather'
        '?lat=$lat&lon=$lon'
        '&appid=$_apiKey'
        '&units=metric';
    final response = await http.get(Uri.parse(url));
    if(response.statusCode == 200){
      debugPrint(response.body);
      return Weather.fromJson(jsonDecode(response.body));
    }else{
      throw(
        Exception('Failed to load')
      );
    }
  }
}