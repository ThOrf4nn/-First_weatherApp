class Weather {
  final double temperature;
  final String condition;
  final String city;
  final String description;
  Weather({
    required this.temperature,
    required this.condition,
    required this.city,
    required this.description,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      description: json['weather'][0]['description'],
      temperature: json['main']['temp'].toDouble(),
      city: json['name'],
      condition: json['weather'][0]['main'],
    );
  }
}
