import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:shared_core/shared_core.dart';
import 'src/convert_repo.dart';
import 'package:shared_core/src/ad_banner.dart';
import 'src/settings.dart';
import 'src/settings.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await MobileAds.instance.initialize();
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Quick Convert – Currency',
        theme: ThemeData(colorSchemeSeed: Colors.green, useMaterial3: true),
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
          title: const Text('Quick Convert'),
          actions: [
            IconButton(
              icon: const Icon(AppIcons.settings),
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const SettingsScreen()),
              ),
            ),
          ],
          bottom: const TabBar(tabs: [
            Tab(text: 'Currency'),
            Tab(text: 'Units'),
            Tab(text: 'Favorites'),
          ]),
        ),
        bottomNavigationBar: const SafeArea(child: AdBanner()),
        body: const TabBarView(children: [
          _CurrencyTab(),
          _UnitsTab(),
          _FavoritesTab(),
        ]),
      ),
    );
  }
}

class _CurrencyTab extends StatefulWidget {
  const _CurrencyTab();
  @override
  State<_CurrencyTab> createState() => _CurrencyTabState();
}

class _CurrencyTabState extends State<_CurrencyTab> {
  final fromCtrl = TextEditingController(text: '1');
  String base = 'USD', to = 'INR';
  double rate = 83.4521; // static demo rate
  @override
  Widget build(BuildContext context) {
    final amount = double.tryParse(fromCtrl.text) ?? 0;
    final converted = (amount * rate).toStringAsFixed(2);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(children: [
          Expanded(
              child: TextField(
                  controller: fromCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Amount'))),
          const SizedBox(width: 12),
          DropdownButton<String>(
              value: base,
              items: const [
                DropdownMenuItem(value: 'USD', child: Text('USD')),
                DropdownMenuItem(value: 'EUR', child: Text('EUR')),
                DropdownMenuItem(value: 'INR', child: Text('INR')),
                DropdownMenuItem(value: 'AED', child: Text('AED')),
              ],
              onChanged: (v) => setState(() => base = v!)),
          Icon(AppIcons.swap),
          DropdownButton<String>(
              value: to,
              items: const [
                DropdownMenuItem(value: 'INR', child: Text('INR')),
                DropdownMenuItem(value: 'USD', child: Text('USD')),
                DropdownMenuItem(value: 'EUR', child: Text('EUR')),
                DropdownMenuItem(value: 'AED', child: Text('AED')),
              ],
              onChanged: (v) => setState(() => to = v!)),
        ]),
        const SizedBox(height: 20),
        Text('Rate: ${rate.toStringAsFixed(4)}'),
        Text('Converted: $converted',
            style: Theme.of(context).textTheme.headlineMedium),
      ],
    );
  }
}

class _UnitsTab extends StatelessWidget {
  const _UnitsTab();
  @override
  Widget build(BuildContext context) {
    final items = [
      ['Length', '1 km = 0.621 mi'],
      ['Weight', '1 kg = 2.205 lb'],
      ['Volume', '1 L = 33.8 fl oz'],
      ['Temperature', '25°C = 77°F'],
      ['Speed', '60 km/h = 37.3 mph'],
    ];
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemBuilder: (_, i) => ListTile(
        leading: const Icon(Icons.straighten),
        title: Text(items[i][0] as String),
        subtitle: Text(items[i][1] as String),
      ),
      separatorBuilder: (_, __) => const Divider(),
      itemCount: items.length,
    );
  }
}

class _FavoritesTab extends StatelessWidget {
  const _FavoritesTab();
  @override
  Widget build(BuildContext context) {
    final favs = [
      'USD → INR',
      'EUR → USD',
      'Length: cm ↔ in',
      'Weight: kg ↔ lb',
    ];
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemBuilder: (_, i) => ListTile(
        leading: const Icon(Icons.star_border),
        title: Text(favs[i]),
        trailing: const Icon(Icons.chevron_right),
      ),
      separatorBuilder: (_, __) => const Divider(),
      itemCount: favs.length,
    );
  }
}
