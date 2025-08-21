import 'dart:ui';
import 'package:flutter/material.dart';
import '../models/weather_models.dart';
import '../utils/format.dart';

class CurrentWeatherCard extends StatelessWidget {
  final CurrentWeather data;
  const CurrentWeatherCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final String iconCode = data.icon;

    return Card(
      elevation: 8,
      color: const Color.fromARGB(255, 129, 177, 255).withOpacity(0.7), // ✅ 
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10), // ทำให้เบลอพื้นหลัง
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
            child: Column(
              children: [
                Text(
                  data.city,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const SizedBox(height: 12),

                // ไอคอนสภาพอากาศ + อุณหภูมิ
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.network(
                      'https://openweathermap.org/img/wn/$iconCode@2x.png',
                      scale: 0.9,
                      errorBuilder: (context, error, stackTrace) => const Icon(
                        Icons.cloud_off,
                        size: 64,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      toC(data.temp),
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ],
                ),

               
                Text(
                  data.description,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 12),

                // สูงสุด/ต่ำสุด ความชื้น ลม
                Wrap(
                  spacing: 12,
                  runSpacing: 8,
                  children: [
                    _pill('สูงสุด', toC(data.tempMax)),
                    _pill('ต่ำสุด', toC(data.tempMin)),
                    _pill('ความชื้น', '${data.humidity}%'),
                    _pill('ลม', '${data.wind.toStringAsFixed(1)} m/s'),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // 🎯 widget pill เล็ก ๆ
  Widget _pill(String title, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.1), // ✅ โปร่งใสขึ้น
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '$title: ',
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          Text(value),
        ],
      ),
    );
  }
}
