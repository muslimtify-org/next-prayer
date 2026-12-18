import 'dart:async';

import 'package:flutter/material.dart';
import 'package:libmuslim/prayertimes.dart';

void main() => runApp(const NextPrayerApp());

/// A city and its fixed UTC offset. These cities do not observe daylight
/// saving time, so one offset holds all year.
class City {
  const City(this.name, this.latitude, this.longitude, this.utcOffset);
  final String name;
  final double latitude;
  final double longitude;
  final Duration utcOffset;
}

const cities = [
  City('Jakarta', -6.2088, 106.8456, Duration(hours: 7)),
  City('Kuala Lumpur', 3.1390, 101.6869, Duration(hours: 8)),
  City('Makkah', 21.4225, 39.8262, Duration(hours: 3)),
  City('Dubai', 25.2048, 55.2708, Duration(hours: 4)),
  City('Karachi', 24.8607, 67.0011, Duration(hours: 5)),
];

/// One civil day of prayer times for [city], [days] after the city's today.
PrayerTimes dayOf(
  City city,
  CalculationMethod method,
  DateTime now, [
  int days = 0,
]) => PrayerTimes.forDate(
  now.toUtc().add(city.utcOffset).add(Duration(days: days)),
  latitude: city.latitude,
  longitude: city.longitude,
  utcOffset: city.utcOffset,
  parameters: CalculationParameters.of(method),
);

/// The next prayer and when it starts, rolling over to tomorrow's Fajr
/// once today's Isha has passed.
({Prayer prayer, DateTime at}) nextPrayer(
  City city,
  CalculationMethod method,
  DateTime now,
) {
  final today = dayOf(city, method, now);
  final prayer = today.next(now);
  if (prayer != null) return (prayer: prayer, at: today.timeOf(prayer));
  return (prayer: Prayer.fajr, at: dayOf(city, method, now, 1).fajr);
}

/// Renders a UTC instant as HH:MM in the city's own offset, not the device's.
String hhmm(DateTime utc, City city) {
  final t = utc.toUtc().add(city.utcOffset);
  return '${t.hour.toString().padLeft(2, '0')}:'
      '${t.minute.toString().padLeft(2, '0')}';
}

String countdown(Duration d) {
  String two(int n) => n.toString().padLeft(2, '0');
  return '${two(d.inHours)}:${two(d.inMinutes % 60)}:${two(d.inSeconds % 60)}';
}

String label(Prayer p) => p.name[0].toUpperCase() + p.name.substring(1);

class NextPrayerApp extends StatelessWidget {
  const NextPrayerApp({super.key, this.clock = DateTime.now});

  /// Injected so tests can pin the time.
  final DateTime Function() clock;

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Next Prayer',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(colorSchemeSeed: const Color(0xFF9B7D1E)),
    darkTheme: ThemeData(
      colorSchemeSeed: const Color(0xFF9B7D1E),
      brightness: Brightness.dark,
    ),
    home: HomeScreen(clock: clock),
  );
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.clock});
  final DateTime Function() clock;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  City city = cities.first;
  CalculationMethod method = CalculationMethod.kemenag;
  late final Timer ticker;

  @override
  void initState() {
    super.initState();
    ticker = Timer.periodic(const Duration(seconds: 1), (_) => setState(() {}));
  }

  @override
  void dispose() {
    ticker.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final now = widget.clock();
    final today = dayOf(city, method, now);
    final next = nextPrayer(city, method, now);
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Next Prayer')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          DropdownButtonFormField<City>(
            initialValue: city,
            decoration: const InputDecoration(labelText: 'City'),
            items: [
              for (final c in cities)
                DropdownMenuItem(value: c, child: Text(c.name)),
            ],
            onChanged: (c) => setState(() => city = c!),
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<CalculationMethod>(
            initialValue: method,
            isExpanded: true,
            decoration: const InputDecoration(labelText: 'Method'),
            items: [
              for (final m in CalculationMethod.values)
                DropdownMenuItem(value: m, child: Text(m.displayName)),
            ],
            onChanged: (m) => setState(() => method = m!),
          ),
          const SizedBox(height: 32),
          Text(
            label(next.prayer),
            key: const Key('next-name'),
            style: text.headlineMedium,
            textAlign: TextAlign.center,
          ),
          Text(
            countdown(next.at.difference(now)),
            key: const Key('countdown'),
            style: text.displayMedium,
            textAlign: TextAlign.center,
          ),
          Text(
            'at ${hhmm(next.at, city)}',
            style: text.titleMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          for (final p in Prayer.values)
            ListTile(
              title: Text(label(p)),
              trailing: Text(
                hhmm(today.timeOf(p), city),
                style: text.titleLarge,
              ),
            ),
        ],
      ),
    );
  }
}
