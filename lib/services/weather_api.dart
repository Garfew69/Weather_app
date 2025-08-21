// lib/services/weather_api.dart

import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/weather_models.dart';
import 'package:weather_app/secrets.dart';

class WeatherApi {
  static const String _base = 'https://api.openweathermap.org/data/2.5';

  /// ดึงข้อมูลสภาพอากาศปัจจุบัน
  static Future<CurrentWeather> fetchCurrent(String city) async {
    final uri = Uri.parse(
      '$_base/weather?q=$city&appid=$kOpenWeatherApiKey&units=metric&lang=th',
    );

    final res = await http.get(uri);

    if (res.statusCode != 200) {
      throw Exception('โหลดข้อมูล API Error (${res.statusCode})');
    }

    final data = jsonDecode(res.body) as Map<String, dynamic>;
    return CurrentWeather.fromJson(data);
  }

  /// ดึงพยากรณ์อากาศ 5 วัน
  static Future<List<ForecastItem>> fetchForecast(String city) async {
    final uri = Uri.parse(
      '$_base/forecast?q=$city&appid=$kOpenWeatherApiKey&units=metric&lang=th',
    );

    final res = await http.get(uri);

    if (res.statusCode != 200) {
      throw Exception('โหลดข้อมูล API Error (${res.statusCode})');
    }

    final data = jsonDecode(res.body) as Map<String, dynamic>;
    final List<dynamic> list = data['list'];
    return list.map((e) => ForecastItem.fromJson(e)).toList();
  }
}
