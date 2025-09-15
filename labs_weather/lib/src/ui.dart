import 'package:flutter/material.dart';
import 'package:shared_core/shared_core.dart';
import 'package:shared_core/src/ad_banner.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Sky AQI'),
          actions: [
            IconButton(
              icon: const Icon(AppIcons.settings),
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const SettingsScreen()),
              ),
            ),
          ],
          bottom: const TabBar(tabs: [
            Tab(text: 'Now'),
            Tab(text: 'Forecast'),
            Tab(text: 'UV'),
          ]),
        ),
        bottomNavigationBar: const SafeArea(child: AdBanner()),
        body: const TabBarView(children: [
          _NowTab(),
          _ForecastTab(),
          _UvTab(),
        ]),
      ),
    );
  }
}

class _NowTab extends StatelessWidget {
  const _NowTab();
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        Text('28.6°C, Clear', style: TextStyle(fontSize: 28)),
        SizedBox(height: 8),
        Chip(label: Text('AQI: 82 • Moderate')),
        SizedBox(height: 12),
        Text('Feels like: 30.1°C'),
        Text('Humidity: 52%'),
        SizedBox(height: 20),
        Text('Tip: High UV? Wear sunscreen & cap.'),
      ],
    );
  }
}

class _ForecastTab extends StatelessWidget {
  const _ForecastTab();
  @override
  Widget build(BuildContext context) {
    final days = [
      ['Mon', '33° / 26°', 'Clear'],
      ['Tue', '34° / 27°', 'Partly cloudy'],
      ['Wed', '32° / 25°', 'Rain'],
      ['Thu', '31° / 24°', 'Rain'],
      ['Fri', '33° / 26°', 'Clear'],
      ['Sat', '35° / 27°', 'Hot'],
      ['Sun', '34° / 26°', 'Cloudy'],
    ];
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemBuilder: (_, i) => ListTile(
        leading: const Icon(AppIcons.cloud),
        title: Text(days[i][0] as String),
        subtitle: Text(days[i][2] as String),
        trailing: Text(days[i][1] as String),
      ),
      separatorBuilder: (_, __) => const Divider(),
      itemCount: days.length,
    );
  }
}

class _UvTab extends StatelessWidget {
  const _UvTab();
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(children: const [
          Icon(AppIcons.sun),
          SizedBox(width: 8),
          Text('UV Index: 8 (Very High)', style: TextStyle(fontSize: 18)),
        ]),
        const SizedBox(height: 12),
        const Text('• Wear SPF 30+ and sunglasses.'),
        const Text('• Limit midday outdoor time.'),
        const SizedBox(height: 24),
        ElevatedButton.icon(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Rain alert when it matters')),
            );
          },
          icon: const Icon(AppIcons.cloud),
          label: const Text('Show rain alert toast'),
        ),
      ],
    );
  }
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            title: const Text('Remove Ads'),
            subtitle: const Text('One-time purchase (coming in v1.1)'),
            trailing: const Icon(Icons.lock),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Remove Ads coming in v1.1')),
              );
            },
          ),
        ],
      ),
    );
  }
}
