// Codelab: How to debug layout issues with the Flutter Inspector
// https://blog.flutter.dev/how-to-debug-layout-issues-with-the-flutter-inspector
//
// Esta app tiene errores comunes de layout: ábrela en DevTools > Flutter Inspector
// y usa Layout Explorer para ver constraints reales.
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: DebugDemo()));
class DebugDemo extends StatelessWidget {
  const DebugDemo({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Layout debug demo')),
      body: Column(children: [
        Container(height: 100, color: Colors.amber, child: const Center(child: Text('Caja A'))),
        Container(height: 100, color: Colors.teal, child: const Center(child: Text('Caja B'))),
        Expanded(child: Container(color: Colors.indigo,
          child: const Center(child: Text('Caja C (Expanded)', style: TextStyle(color: Colors.white))))),
      ]),
    );
  }
}
