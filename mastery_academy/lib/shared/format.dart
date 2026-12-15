/// "45 min", "2 h", "2 h 10 min"; short form "45m", "2h 10m".
String formatMinutes(int minutes, {bool short = false}) {
  final h = minutes ~/ 60, m = minutes % 60;
  if (short) return h == 0 ? '${m}m' : (m == 0 ? '${h}h' : '${h}h ${m}m');
  return h == 0 ? '$m min' : (m == 0 ? '$h h' : '$h h $m min');
}
