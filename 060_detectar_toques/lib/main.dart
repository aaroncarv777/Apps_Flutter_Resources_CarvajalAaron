// Recipe: Handle taps con GestureDetector
// https://docs.flutter.dev/cookbook/gestures/handling-taps
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: TapDemo()));
class TapDemo extends StatefulWidget {
  const TapDemo({super.key});
  @override
  State<TapDemo> createState() => _TapDemoState();
}
class _TapDemoState extends State<TapDemo> {
  String last = 'Aún sin acción';
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('GestureDetector')),
    body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Text(last),
      const SizedBox(height: 16),
      GestureDetector(
        onTap: () => setState(() => last = 'tap'),
        onDoubleTap: () => setState(() => last = 'double tap'),
        onLongPress: () => setState(() => last = 'long press'),
        child: Container(width: 200, height: 100, color: Colors.indigo,
          child: const Center(child: Text('Tócame', style: TextStyle(color: Colors.white)))),
      ),
    ])),
  );
}
