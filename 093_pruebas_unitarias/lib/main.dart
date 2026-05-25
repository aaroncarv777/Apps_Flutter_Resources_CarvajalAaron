// Recipe: Write unit tests
// https://docs.flutter.dev/cookbook/testing/unit/introduction
//
// test/counter_test.dart:
//   import 'package:flutter_test/flutter_test.dart';
//   void main() {
//     test('Counter increments', () {
//       final c = Counter();
//       c.increment();
//       expect(c.value, 1);
//     });
//   }
import 'package:flutter/material.dart';

class Counter {
  int value = 0;
  void increment() => value++;
  void decrement() => value--;
}

void main() => runApp(const MaterialApp(home: CounterPage()));
class CounterPage extends StatefulWidget {
  const CounterPage({super.key});
  @override
  State<CounterPage> createState() => _CounterPageState();
}
class _CounterPageState extends State<CounterPage> {
  final c = Counter();
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Unit tests target')),
    body: Center(child: Text('${c.value}', style: const TextStyle(fontSize: 64))),
    floatingActionButton: Column(mainAxisSize: MainAxisSize.min, children: [
      FloatingActionButton(heroTag: 'd', mini: true,
        onPressed: () => setState(c.decrement), child: const Icon(Icons.remove)),
      const SizedBox(height: 8),
      FloatingActionButton(heroTag: 'i',
        onPressed: () => setState(c.increment), child: const Icon(Icons.add)),
    ]),
  );
}
