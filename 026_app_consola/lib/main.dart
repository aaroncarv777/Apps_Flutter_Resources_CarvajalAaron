// Dart QS: Command-line app (concepto adaptado a Flutter)
// https://github.com/dart-lang/samples/tree/main/command_line
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: CliDemo()));
class CliDemo extends StatefulWidget {
  const CliDemo({super.key});
  @override
  State<CliDemo> createState() => _CliDemoState();
}
class _CliDemoState extends State<CliDemo> {
  String output = '';
  void _run() {
    // Equivalente a: dart bin/main.dart --name=Aaron --count=3
    final args = {'name': 'Aaron', 'count': '3'};
    final lines = <String>['Args parseados: $args', ''];
    final n = int.parse(args['count']!);
    for (var i = 1; i <= n; i++) {
      lines.add('Hola ${args['name']} ($i de $n)');
    }
    setState(() => output = lines.join('\n'));
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('CLI app demo')),
      body: Padding(padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          FilledButton(onPressed: _run, child: const Text('dart run --name=Aaron --count=3')),
          const SizedBox(height: 16),
          Container(padding: const EdgeInsets.all(12), color: Colors.black,
            child: Text(output, style: const TextStyle(color: Colors.greenAccent, fontFamily: 'monospace'))),
        ])),
    );
  }
}
