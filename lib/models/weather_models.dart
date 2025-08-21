
class CurrentWeather {
  final String city;
  final double temp;
  final double tempMin;
  final double tempMax;
  final int humidity;
  final double wind;
  final String description;
  final String icon; // openweather icon code (e.g., "10d")

  CurrentWeather({
    required this.city,
    required this.temp,
    required this.tempMin,
    required this.tempMax,
    required this.humidity,
    required this.wind,
    required this.description,
    required this.icon,
  });

  factory CurrentWeather.fromJson(Map<String, dynamic> json) {
    return CurrentWeather(
      city: json['name'] ?? '',
      temp: (json['main']['temp'] as num).toDouble(),
      tempMin: (json['main']['temp_min'] as num).toDouble(),
      tempMax: (json['main']['temp_max'] as num).toDouble(),
      humidity: (json['main']['humidity'] as num).toInt(),
      wind: (json['wind']?['speed'] as num?)?.toDouble() ?? 0,
      description: json['weather'][0]['description'] ?? '',
      icon: json['weather'][0]['icon'] ?? '01d',
    );
  }
}

class ForecastItem {
  final DateTime dt;
  final double temp;
  final String description;
  final String icon;

  ForecastItem({
    required this.dt,
    required this.temp,
    required this.description,
    required this.icon,
  });

  factory ForecastItem.fromJson(Map<String, dynamic> json) {
    return ForecastItem(
      dt: DateTime.fromMillisecondsSinceEpoch((json['dt'] as num).toInt() * 1000, isUtc: true).toLocal(),
      temp: (json['main']['temp'] as num).toDouble(),
      description: json['weather'][0]['description'] ?? '',
      icon: json['weather'][0]['icon'] ?? '01d',
    );
  }
}

/// สรุปพยากรณ์รายวันจากข้อมูล 3 ชั่วโมงของ OpenWeather (เลือกค่ากลางวันประมาณ 12–15 น.)
List<ForecastItem> collapseToDaily(List<ForecastItem> items) {
  final map = <String, List<ForecastItem>>{};
  for (final it in items) {
    final key = '${it.dt.year}-${it.dt.month}-${it.dt.day}';
    (map[key] ??= []).add(it);
  }
  final daily = <ForecastItem>[];
  for (final entry in map.entries) {
    // เลือกจุดเวลาที่ใกล้ 15:00 มากที่สุด เพื่อแสดงเป็นตัวแทนของวันนั้น
    entry.value.sort((a,b){
      int da = (a.dt.hour - 15).abs();
      int db = (b.dt.hour - 15).abs();
      return da.compareTo(db);
    });
    final pick = entry.value.first;
    daily.add(pick);
  }
  daily.sort((a,b)=>a.dt.compareTo(b.dt));
  return daily.take(5).toList(); // 5 วัน
}
