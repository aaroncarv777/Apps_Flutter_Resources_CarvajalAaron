// Recipe: App architecture - key-value persistent storage
// https://docs.flutter.dev/app-architecture/design-patterns/key-value-data
//
// Patrón: SettingsService envuelve SharedPreferences. La UI consume el
// servicio, no las prefs directamente.
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsService {
  static const _kDark = 'dark_mode';
  static const _kName = 'user_name';
  Future<bool> getDarkMode() async => (await SharedPreferences.getInstance()).getBool(_kDark) ?? false;
  Future<void> setDarkMode(bool v) async => (await SharedPreferences.getInstance()).setBool(_kDark, v);
  Future<String> getName() async => (await SharedPreferences.getInstance()).getString(_kName) ?? '';
  Future<void> setName(String v) async => (await SharedPreferences.getInstance()).setString(_kName, v);
}

void main() => runApp(const SettingsApp());
class SettingsApp extends StatefulWidget {
  const SettingsApp({super.key});
  @override
  State<SettingsApp> createState() => _SA();
}
class _SA extends State<SettingsApp> {
  final svc = SettingsService();
  bool dark = false;
  String name = '';
  @override
  void initState() {
    super.initState();
    () async {
      dark = await svc.getDarkMode();
      name = await svc.getName();
      setState(() {});
    }();
  }
  @override
  Widget build(BuildContext context) => MaterialApp(
    theme: dark ? ThemeData.dark() : ThemeData.light(),
    home: Scaffold(
      appBar: AppBar(title: const Text('KV storage arch')),
      body: Padding(padding: const EdgeInsets.all(16), child: Column(children: [
        TextField(decoration: InputDecoration(labelText: 'Nombre (current: $name)'),
          onSubmitted: (v) async { await svc.setName(v); setState(() => name = v); }),
        SwitchListTile(title: const Text('Dark mode'),
          value: dark,
          onChanged: (v) async { await svc.setDarkMode(v); setState(() => dark = v); }),
      ])),
    ),
  );
}
