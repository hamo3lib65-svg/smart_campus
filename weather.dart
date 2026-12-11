class Weather {
  Weather({required this.city, required this.temperature, required this.description});
  final String city;
  final double temperature;
  final String description;

  factory Weather.fromJson(Map<String, dynamic> json) {
    final rawName = json['name'];
    final rawMain = json['main'];
    final rawWeather = json['weather'];

    double temperature = 0;
    if (rawMain is Map) {
      final rawTemp = rawMain['temp'];
      if (rawTemp is num) {
        temperature = rawTemp.toDouble();
      }
    }

    String description = 'No description';
    if (rawWeather is List && rawWeather.isNotEmpty && rawWeather.first is Map) {
      final rawDescription = (rawWeather.first as Map)['description'];
      if (rawDescription is String && rawDescription.isNotEmpty) {
        description = rawDescription;
      }
    }

    return Weather(
      city: rawName is String && rawName.isNotEmpty ? rawName : 'Unknown',
      temperature: temperature,
      description: description,
    );
  }
}
