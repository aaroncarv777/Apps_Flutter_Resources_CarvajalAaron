// Recipe: Shared preferences (key-value storage)
// https://docs.flutter.dev/cookbook/persistence/key-value
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
void main() => runApp(const MaterialApp(home: PrefsDemo()));
class PrefsDemo extends StatefulWidget {
  const PrefsDemo({super.key});
  @override
  State<PrefsDemo> createState() => _PrefsDemoState();
}
class _PrefsDemoState extends State<PrefsDemo> {
  int counter = 0;
  @override
  void initState() { super.initState(); _load(); }
  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    setState(() => counter = p.getInt('counter') ?? 0);
  }
  Future<void> _inc() async {
    setState(() => counter++);
    final p = await SharedPreferences.getInstance();
    await p.setInt('counter', counter);
  }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('SharedPreferences')),
    body: Center(child: Text('$counter', style: const TextStyle(fontSize: 64))),
    floatingActionButton: FloatingActionButton(onPressed: _inc, child: const Icon(Icons.add)),
  );
}
