// Dart QS: Isolates en CLI
// https://github.com/dart-lang/samples/tree/main/ffi (isolates folder)
import 'dart:isolate';
import 'package:flutter/material.dart';

int _heavyWork(int n) {
  int sum = 0;
  for (var i = 0; i < n; i++) sum += i;
  return sum;
}

void main() => runApp(const MaterialApp(home: IsoDemo()));
class IsoDemo extends StatefulWidget {
  const IsoDemo({super.key});
  @override
  State<IsoDemo> createState() => _IsoDemoState();
}
class _IsoDemoState extends State<IsoDemo> {
  String result = '—';
  Future<void> _runIsolate() async {
    final sw = Stopwatch()..start();
    final sum = await Isolate.run(() => _heavyWork(50000000));
    sw.stop();
    setState(() => result = 'Isolate.run: sum=$sum en ${sw.elapsedMilliseconds}ms');
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dart isolates')),
      body: Padding(padding: const EdgeInsets.all(16),
        child: Column(children: [
          FilledButton(onPressed: _runIsolate, child: const Text('Correr trabajo pesado en Isolate')),
          const SizedBox(height: 16),
          Text(result),
        ])),
    );
  }
}
