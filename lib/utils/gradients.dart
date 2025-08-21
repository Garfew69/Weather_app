import 'package:flutter/material.dart';

/// คืนค่า Gradient ตามสภาพอากาศ (icon code ของ OpenWeather)
LinearGradient gradientFromIcon(String iconCode) {
  // กลุ่ม icon: 01 = ใส, 02-04 = เมฆ, 09-10 = ฝน, 11 = พายุ, 13 = หิมะ, 50 = หมอก
  if (iconCode.startsWith('01')) {
    return const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFF56CCF2), Color(0xFF2F80ED)], // ฟ้าใส
    );
  } else if (iconCode.startsWith('02') || iconCode.startsWith('03') || iconCode.startsWith('04')) {
    return const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFF8EC5FC), Color(0xFFE0C3FC)], // เมฆฟุ้ง
    );
  } else if (iconCode.startsWith('09') || iconCode.startsWith('10')) {
    return const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFF4facfe), Color(0xFF00f2fe)], // ฝน
    );
  } else if (iconCode.startsWith('11')) {
    return const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFF373B44), Color(0xFF4286f4)], // พายุ
    );
  } else if (iconCode.startsWith('13')) {
    return const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFFe0eafc), Color(0xFFcfdef3)], // หิมะ
    );
  } else {
    return const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFFbdc3c7), Color(0xFF2c3e50)], // หมอก/อื่นๆ
    );
  }
}
