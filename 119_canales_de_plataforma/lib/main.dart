// Quickstart: Platform channels (MethodChannel / EventChannel)
// https://docs.flutter.dev/platform-integration/platform-channels
//
// Demuestra el lado Dart de un MethodChannel. El handler nativo
// se implementa en Kotlin/Swift (no incluido en este demo).
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

const _ch = MethodChannel('com.aaron/battery');

Future<String> getBatteryLevel() async {
  try {
    final level = await _ch.invokeMethod<int>('getBatteryLevel');
    return 'Batería: $level%';
  } on PlatformException catch (e) {
    return 'Error: ${e.message}';
  } on MissingPluginException {
    // En este demo standalone no hay handler nativo: devolvemos un mock.
    return 'Mock: 87% (no nativo)';
  }
}

void main() => runApp(const MaterialApp(home: PcPage()));
class PcPage extends StatefulWidget {
  const PcPage({super.key});
  @override
  State<PcPage> createState() => _S();
}
class _S extends State<PcPage> {
  String result = '—';
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Platform channels')),
    body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Text(result, style: const TextStyle(fontSize: 24)),
      const SizedBox(height: 16),
      FilledButton(
        onPressed: () async {
          final r = await getBatteryLevel();
          setState(() => result = r);
        },
        child: const Text('Invocar getBatteryLevel (nativo)')),
      const SizedBox(height: 24),
      const Padding(padding: EdgeInsets.symmetric(horizontal: 24),
        child: Text(
          'En Android: registra el handler en MainActivity.kt con BatteryManager.\n\n'
          'En iOS: registra en AppDelegate.swift con UIDevice.current.batteryLevel.',
          textAlign: TextAlign.center)),
    ])),
  );
}
