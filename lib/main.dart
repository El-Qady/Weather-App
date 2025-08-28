import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/weather_cubits/weather_cubit.dart';
import 'package:weather_app/cubits/weather_cubits/weather_state.dart';
import 'package:weather_app/views/home_view.dart';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<WeatherCubit>(
      create: (context) => WeatherCubit(),
      child: Builder(
        builder: (context) => BlocBuilder<WeatherCubit, WeatherState>(
          builder: (context, state) {
            return MaterialApp(
              theme: ThemeData(
                appBarTheme: AppBarTheme(
                  color: customTheme(BlocProvider.of<WeatherCubit>(context)
                      .weathermodel
                      ?.condition),
                  elevation: 1,
                ),
                primaryColor: customTheme(BlocProvider.of<WeatherCubit>(context)
                    .weathermodel
                    ?.condition),
              ),
              debugShowCheckedModeBanner: false,
              title: 'Weather App',
              home: const HomeView(),
            );
          },
        ),
      ),
    );
  }
}

MaterialColor customTheme(String? condition) {
  if (condition == null) {
    return Colors.grey;
  }
  if (condition == "Sunny" || condition == "Clear") {
    return Colors.orange;
  } else if (condition == "Partly cloudy" ||
      condition == "Cloudy" ||
      condition == "Overcast") {
    return Colors.grey;
  } else if (condition == "Mist" ||
      condition == "Fog" ||
      condition == "Freezing fog") {
    return Colors.brown;
  } else if (condition == "Patchy rain possible" ||
      condition == "Patchy light rain" ||
      condition == "Light rain" ||
      condition == "Moderate rain at times" ||
      condition == "Moderate rain" ||
      condition == "Heavy rain at times" ||
      condition == "Heavy rain" ||
      condition == "Light freezing rain" ||
      condition == "Moderate or heavy freezing rain" ||
      condition == "Light rain shower" ||
      condition == "Moderate or heavy rain shower" ||
      condition == "Torrential rain shower" ||
      condition == "Patchy light rain with thunder" ||
      condition == "Moderate or heavy rain with thunder" ||
      condition == "Patchy freezing drizzle possible" ||
      condition == "Patchy light drizzle" ||
      condition == "Light drizzle" ||
      condition == "Patchy rain nearby" ||
      condition == "Freezing drizzle" ||
      condition == "Heavy freezing drizzle") {
    return Colors.blue;
  } else if (condition == "Patchy snow possible" ||
      condition == "Light snow" ||
      condition == "Patchy light snow" ||
      condition == "Moderate snow" ||
      condition == "Patchy moderate snow" ||
      condition == "Heavy snow" ||
      condition == "Patchy heavy snow" ||
      condition == "Blowing snow" ||
      condition == "Blizzard" ||
      condition == "Light snow showers" ||
      condition == "Moderate or heavy snow showers" ||
      condition == "Patchy light snow with thunder" ||
      condition == "Moderate or heavy snow with thunder") {
    return Colors.cyan;
  } else if (condition == "Patchy sleet possible" ||
      condition == "Light sleet" ||
      condition == "Moderate or heavy sleet" ||
      condition == "Light sleet showers" ||
      condition == "Moderate or heavy sleet showers") {
    return Colors.teal;
  } else if (condition == "Ice pellets" ||
      condition == "Light showers of ice pellets" ||
      condition == "Moderate or heavy showers of ice pellets") {
    return Colors.indigo;
  } else if (condition == "Thundery outbreaks possible" ||
      condition == "Patchy light rain with thunder" ||
      condition == "Moderate or heavy rain with thunder" ||
      condition == "Patchy light snow with thunder" ||
      condition == "Moderate or heavy snow with thunder") {
    return Colors.deepPurple;
  } else {
    return Colors.orange; // fallback color
  }
}
