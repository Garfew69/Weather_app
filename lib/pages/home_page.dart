import 'package:flutter/material.dart';
import '../models/weather_models.dart';
import '../services/weather_api.dart';
import '../utils/gradients.dart';
import '../widgets/current_weather_card.dart';
import '../widgets/forecast_list.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {
  final TextEditingController _cityCtrl = TextEditingController(text: 'Bangkok');
  CurrentWeather? _current;
  List<ForecastItem>? _forecastDaily;
  String _iconHint = '01d';
  bool _loading = false;
  String? _error;

  late AnimationController _bgController;
  late Animation<double> _bgAnim;

  @override
  void initState() {
    super.initState();
    _bgController = AnimationController(vsync: this, duration: const Duration(milliseconds: 700));
    _bgAnim = CurvedAnimation(parent: _bgController, curve: Curves.easeInOut);
    _fetchAll();
  }

  @override
  void dispose() {
    _bgController.dispose();
    _cityCtrl.dispose();
    super.dispose();
  }

  Future<void> _fetchAll() async {
    setState(() { _loading = true; _error = null; });
    try {
      final city = _cityCtrl.text.trim();
      final cur = await WeatherApi.fetchCurrent(city);
      final fc = await WeatherApi.fetchForecast(city);
      final daily = collapseToDaily(fc);
      setState(() {
        _current = cur;
        _forecastDaily = daily;
        _iconHint = cur.icon;
      });
      _bgController.forward(from: 0);
    } catch (e) {
      setState(() { _error = e.toString(); });
    } finally {
      setState(() { _loading = false; });
    }
  }

 void _showSearch() async {
  final city = await showDialog<String>(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: Colors.white, 
      title: const Text(
        'ค้นหาเมือง',
        style: TextStyle(color: Colors.black), 
      ),
      content: TextField(
        controller: _cityCtrl,
        style: const TextStyle(color: Colors.black), 
        decoration: const InputDecoration(
          hintText: 'พิมพ์ชื่อเมือง เช่น Bangkok, Chiang Mai, Sisaket...',
          hintStyle: TextStyle(color: Colors.black54), 
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.black45), 
          ),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.black), 
          ),
        ),
        onSubmitted: (_) => Navigator.pop(ctx, _cityCtrl.text.trim()),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, null),
          child: const Text(
            'ยกเลิก',
            style: TextStyle(color: Colors.black), // ✅ ปุ่มยกเลิกสีดำ
          ),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.black, 
            foregroundColor: Colors.white, 
          ),
          onPressed: () => Navigator.pop(ctx, _cityCtrl.text.trim()),
          child: const Text('ค้นหา'),
        ),
      ],
    ),
  );

 

    if (city != null && city.isNotEmpty) {
      FocusScope.of(context).unfocus();
      _fetchAll();
    }
  }

  @override
  Widget build(BuildContext context) {
    final gradient = gradientFromIcon(_iconHint);

    return AnimatedBuilder(
      animation: _bgAnim,
      builder: (context, _) {
        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: gradient.begin,
              end: gradient.end,
              colors: gradient.colors
                  .map((c) => Color.lerp(c.withOpacity(0.8), c, _bgAnim.value)!)
                  .toList(),
            ),
          ),
          child: Scaffold(
            backgroundColor: Colors.transparent,
            appBar: AppBar(
              title: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (_current != null) ...[
                    Image.network(
                      'https://openweathermap.org/img/wn/${_current!.icon}@2x.png',
                      width: 32,
                      height: 32,
                      errorBuilder: (context, error, stackTrace) => const Icon(
                        Icons.cloud_off,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 8),
                  ],
                  const Text(
                    'Weather (TH)',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              centerTitle: true,
              elevation: 0,
              backgroundColor: Colors.black26,
              iconTheme: const IconThemeData(color: Colors.white),
              actions: [
                IconButton(onPressed: _showSearch, icon: const Icon(Icons.search, color: Colors.white)),
                IconButton(onPressed: _fetchAll, icon: const Icon(Icons.refresh, color: Colors.white)),
              ],
            ),
            body: _buildBody(),
          ),
        );
      },
    );
  }

  Widget _buildBody() {
    if (_loading) {
      return const Center(child: CircularProgressIndicator(color: Colors.white));
    }
    if (_error != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 48, color: Colors.white),
            const SizedBox(height: 8),
            Text('เกิดข้อผิดพลาด',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.white)),
            const SizedBox(height: 6),
            Text(_error!, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white70)),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: _fetchAll,
              icon: const Icon(Icons.refresh),
              label: const Text('ลองใหม่'),
            ),
          ],
        ),
      );
    }
    if (_current == null || _forecastDaily == null) {
      return const Center(
        child: Text('กรุณาค้นหาเมืองเพื่อดูสภาพอากาศ',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      );
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      children: [
        CurrentWeatherCard(data: _current!),
        const SizedBox(height: 16),
        Text(
          'พยากรณ์ 5 วันถัดไป',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: Colors.white, fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        ForecastList(items: _forecastDaily!),
        const SizedBox(height: 16),
        _tipsBanner(_current!.icon),
      ],
    );
  }

  Widget _tipsBanner(String icon) {
    String tip;
    if (icon.startsWith('09') || icon.startsWith('10')) {
      tip = 'ฝนมีโอกาสตก ☔ ควรพกร่ม และระวังลื่น';
    } else if (icon.startsWith('11')) {
      tip = '⚡ พายุฟ้าคะนอง หลีกเลี่ยงพื้นที่โล่งแจ้ง';
    } else if (icon.startsWith('13')) {
      tip = '❄️ อากาศหนาวจัด ใส่เสื้อผ้าให้อบอุ่น';
    } else if (icon.startsWith('50')) {
      tip = '🌫️ หมอก/ฝุ่นสูง ใส่หน้ากากเมื่อออกนอกบ้าน';
    } else {
      tip = '🌤️ ท้องฟ้าโปร่ง เหมาะกับกิจกรรมกลางแจ้ง';
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 350),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.indigo.withOpacity(0.8), const Color.fromARGB(255, 68, 138, 255).withOpacity(0.8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        tip,
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w700,
          fontSize: 16,
          shadows: [Shadow(blurRadius: 3, color: Colors.black45, offset: Offset(1, 1))],
        ),
      ),
    );
  }
}
