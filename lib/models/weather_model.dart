class WeatherModel {
  final double temp;
  final String condition;
  final String city;
  final String? icon;
  final double maxTemp;
  final double minTemp;
  final DateTime date;

  WeatherModel( {
    this.icon,
    required this.date,
    required this.temp,
    required this.condition,
    required this.city,
    required this.maxTemp,
    required this.minTemp,
  });
  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      date: DateTime.parse(json['location']["localtime"]),
      temp: json['forecast']['forecastday'][0]["day"]["avgtemp_c"],
      condition: json['forecast']['forecastday'][0]["day"]["condition"]["text"],
      city: json['location']["name"],
      icon: json['forecast']['forecastday'][0]["day"]["condition"]["icon"],
      maxTemp: json['forecast']['forecastday'][0]["day"]["maxtemp_c"],
      minTemp:json['forecast']['forecastday'][0]["day"]["mintemp_c"],
    );
  }
}
