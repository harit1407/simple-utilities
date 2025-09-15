import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:pedometer/pedometer.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:workmanager/workmanager.dart';
import 'package:shared_core/shared_core.dart';
import 'package:shared_core/src/ad_banner.dart';
import 'package:fl_chart/fl_chart.dart';
import 'src/settings.dart';

const bgTaskId = 'water-reminder';

void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    final ln = FlutterLocalNotificationsPlugin();
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    await ln.initialize(const InitializationSettings(android: android));
    const details = AndroidNotificationDetails(
      'water',
      'Water',
      channelDescription: 'Reminders',
      importance: Importance.high,
      priority: Priority.high,
    );
    await ln.show(
      0,
      'Hydration time 💧',
      'Drink a glass of water.',
      const NotificationDetails(android: details),
    );
    return true;
  });
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await MobileAds.instance.initialize();
  await Workmanager().initialize(callbackDispatcher, isInDebugMode: false);
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Steps & Water – Daily Tracker',
        theme: ThemeData(colorSchemeSeed: Colors.purple, useMaterial3: true),
        home: const Home(),
      );
}

class Home extends StatelessWidget {
  const Home({super.key});
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Steps & Water'),
          actions: [
            IconButton(
              icon: const Icon(AppIcons.settings),
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const SettingsScreen()),
              ),
            ),
          ],
          bottom: const TabBar(tabs: [
            Tab(text: 'Today'),
            Tab(text: 'Reminders'),
            Tab(text: 'Weekly'),
          ]),
        ),
        bottomNavigationBar: const SafeArea(child: AdBanner()),
        body: const TabBarView(children: [
          _TodayTab(),
          _RemindersTab(),
          _WeeklyTab(),
        ]),
      ),
    );
  }
}

class _TodayTab extends StatelessWidget {
  const _TodayTab();
  @override
  Widget build(BuildContext context) {
    const stepsToday = 5500;
    const goal = 10000;
    final pct = stepsToday / goal;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Steps Today', style: Theme.of(context).textTheme.titleLarge),
        LinearProgressIndicator(value: pct),
        const SizedBox(height: 8),
        const Text('5500 / 10000'),
      ],
    );
  }
}

class _RemindersTab extends StatelessWidget {
  const _RemindersTab();
  @override
  Widget build(BuildContext context) {
    void show(int m) => ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Hydration every $m minutes (demo)')));
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Water Reminders', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 12),
        Wrap(spacing: 8, children: [
          OutlinedButton(onPressed: () => show(90), child: const Text('Every 90m')),
          OutlinedButton(onPressed: () => show(120), child: const Text('Every 2h')),
          OutlinedButton(onPressed: () => show(180), child: const Text('Every 3h')),
        ]),
      ],
    );
  }
}

class _WeeklyTab extends StatelessWidget {
  const _WeeklyTab();
  @override
  Widget build(BuildContext context) {
    final data = const [4500.0, 7200.0, 9800.0, 6500.0, 12000.0, 3000.0, 8000.0];
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Weekly Steps', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          Expanded(
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                borderData: FlBorderData(show: false),
                titlesData: FlTitlesData(
                  leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (v, meta) {
                        const days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
                        final idx = v.toInt();
                        return Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(idx >= 0 && idx < 7 ? days[idx] : ''),
                        );
                      },
                    ),
                  ),
                ),
                barGroups: [
                  for (int i = 0; i < data.length; i++)
                    BarChartGroupData(x: i, barRods: [
                      BarChartRodData(toY: data[i], width: 14, borderRadius: BorderRadius.circular(4)),
                    ]),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
