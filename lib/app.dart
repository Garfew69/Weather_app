import 'package:flutter/material.dart';
import 'pages/home_page.dart';

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    final base = ThemeData(
      brightness: Brightness.light,
      useMaterial3: true,
      fontFamily: 'Roboto', // เปลี่ยนเป็นฟอนต์ไทยที่คุณใส่ถ้าต้องการ
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2F80ED)),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: base.copyWith(
        textTheme: base.textTheme.apply(
          bodyColor: Colors.white,
          displayColor: Colors.white,
        ),
      ),
      home: const HomePage(),
    );
  }
}
