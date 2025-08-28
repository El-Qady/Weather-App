import 'package:bloc/bloc.dart';
import 'package:weather_app/cubits/weather_cubits/weather_state.dart';
import 'package:weather_app/models/weather_model.dart';
import 'package:weather_app/services/weather_service.dart';

class WeatherCubit extends Cubit<WeatherState> {
  WeatherCubit() : super(WeatherInitial());
   WeatherModel? weathermodel;
  void getWeathercubit(String city) async {
    try {
       weathermodel = await WeatherService().getWeather(city);
      emit(WeatherLoadedState(weatherModel: weathermodel!));
    } catch (e) {
      emit(WeatherErrorState());
    }
  }
}
