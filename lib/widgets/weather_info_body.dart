import 'package:flutter/material.dart';
import 'package:weather_app/main.dart';
import 'package:weather_app/models/weather_model.dart';

class WeatherInfoBody extends StatelessWidget {
  const WeatherInfoBody({super.key, required this.weatherModel});
  final WeatherModel weatherModel;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            customTheme(weatherModel.condition),
            customTheme(weatherModel.condition)[300]!,
            customTheme(weatherModel.condition)[100]!,
            customTheme(weatherModel.condition)[50]!,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            weatherModel.city,
            style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
          ),
          Text(
            "updated at : ${weatherModel.date.hour}:${weatherModel.date.minute}",
            style: const TextStyle(fontSize: 20),
          ),
          const SizedBox(
            height: 40,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Image.network("http:${weatherModel.icon}",
                  height: 140, width: 70),
              Text(
                "${weatherModel.temp.round()}°C",
                style: const TextStyle(fontSize: 40),
              ),
              Column(
                children: [
                  Text(
                    "maxTemp: ${weatherModel.maxTemp.round()}",
                    style: const TextStyle(fontSize: 15),
                  ),
                  Text(
                    "minTemp: ${weatherModel.minTemp.round()}",
                    style: const TextStyle(fontSize: 15),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(
            height: 40,
          ),
          Text(
            weatherModel.condition,
            style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
