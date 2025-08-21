import 'package:intl/intl.dart';

String formatDay(DateTime dt) {
  // แสดงย่อไทย เช่น จ., อ., พ., ...
  const thShort = ['อา.', 'จ.', 'อ.', 'พ.', 'พฤ.', 'ศ.', 'ส.'];
  final wd = dt.weekday % 7; // weekday: Mon(1)..Sun(7) → 0..6
  final dayShort = thShort[wd];
  final dmy = DateFormat('d MMM').format(dt);
  return '$dayShort $dmy';
}

String toC(double t) => '${t.toStringAsFixed(0)}°C';
