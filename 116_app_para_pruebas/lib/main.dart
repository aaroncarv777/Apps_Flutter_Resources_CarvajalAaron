// Quickstart: Testing app
// https://docs.flutter.dev/testing/overview
//
// Demuestra una app simple lista para 3 niveles de testing:
// - Unit (la clase Counter)
// - Widget (la UI)
// - Integration (flujos completos en integration_test/)
import 'package:flutter/material.dart';

class Counter {
  int value = 0;
  void inc() => value++;
  void reset() => value = 0;
}

void main() => runApp(const MaterialApp(home: TestApp()));
class TestApp extends StatefulWidget {
  const TestApp({super.key});
  @override
  State<TestApp> createState() => _S();
}
class _S extends State<TestApp> {
  final c = Counter();
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Testable app'),
      actions: [
        IconButton(
          key: const ValueKey('reset'),
          icon: const Icon(Icons.refresh),
          onPressed: () => setState(c.reset))]),
    body: Center(child: Text('${c.value}',
      key: const ValueKey('counter-text'),
      style: const TextStyle(fontSize: 64))),
    floatingActionButton: FloatingActionButton(
      key: const ValueKey('inc'),
      onPressed: () => setState(c.inc),
      child: const Icon(Icons.add)),
  );
}
