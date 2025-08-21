import 'package:flutter/material.dart';
import '../models/weather_models.dart';
import '../utils/format.dart';

class ForecastList extends StatelessWidget {
  final List<ForecastItem> items;
  const ForecastList({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 160, // ขยายสูงขึ้นเล็กน้อย กันบั๊กล้น
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, i) {
          final it = items[i];
          return _ForecastCard(item: it);
        },
      ),
    );
  }
}

class _ForecastCard extends StatelessWidget {
  final ForecastItem item;
  const _ForecastCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOutQuad,
      width: 110,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.blue.shade400.withOpacity(0.85),
            Colors.blue.shade700.withOpacity(0.85),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(color: Colors.black26, blurRadius: 8, offset: const Offset(0, 4)),
        ],
      ),
      padding: const EdgeInsets.all(10),
      child: Column(
        mainAxisSize: MainAxisSize.min, // ✅ ป้องกัน overflow
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            formatDay(item.dt),
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              color: Colors.white,
              fontSize: 14,
              shadows: [Shadow(blurRadius: 3, color: Colors.black45, offset: Offset(1, 1))],
            ),
          ),
          const SizedBox(height: 6),
          Image.network(
            'https://openweathermap.org/img/wn/${item.icon}@2x.png',
            width: 46,
            height: 46,
          ),
          const SizedBox(height: 6),
          Flexible( // ✅ ให้ description ยืดหยุ่นได้
            child: Text(
              item.description,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.white,
                shadows: [Shadow(blurRadius: 2, color: Colors.black54, offset: Offset(1, 1))],
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            toC(item.temp),
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.yellow,
              fontSize: 14,
              shadows: [Shadow(blurRadius: 2, color: Colors.black54, offset: Offset(1, 1))],
            ),
          ),
        ],
      ),
    );
  }
}
