// Recipe: Swipe to dismiss
// https://docs.flutter.dev/cookbook/gestures/dismissible
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: SwipeDemo()));
class SwipeDemo extends StatefulWidget {
  const SwipeDemo({super.key});
  @override
  State<SwipeDemo> createState() => _SwipeDemoState();
}
class _SwipeDemoState extends State<SwipeDemo> {
  final items = List.generate(20, (i) => 'Item ${i+1}');
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Swipe to dismiss')),
    body: ListView.builder(itemCount: items.length, itemBuilder: (context, i) {
      final item = items[i];
      return Dismissible(
        key: Key(item),
        onDismissed: (_) => setState(() => items.removeAt(i)),
        background: Container(color: Colors.red),
        child: ListTile(title: Text(item)),
      );
    }),
  );
}
