// Recipe: Expandable FAB
// https://docs.flutter.dev/cookbook/effects/expandable-fab
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: ExpFabDemo()));
class ExpFabDemo extends StatefulWidget {
  const ExpFabDemo({super.key});
  @override
  State<ExpFabDemo> createState() => _ExpFabDemoState();
}
class _ExpFabDemoState extends State<ExpFabDemo> {
  bool open = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Expandable FAB')),
      body: const Center(child: Text('Tap el botón + para expandir')),
      floatingActionButton: Stack(alignment: Alignment.bottomRight, children: [
        if (open) ...[
          Padding(padding: const EdgeInsets.only(bottom: 70),
            child: FloatingActionButton.small(heroTag: 'a', onPressed: () {}, child: const Icon(Icons.share))),
          Padding(padding: const EdgeInsets.only(bottom: 130),
            child: FloatingActionButton.small(heroTag: 'b', onPressed: () {}, child: const Icon(Icons.edit))),
          Padding(padding: const EdgeInsets.only(bottom: 190),
            child: FloatingActionButton.small(heroTag: 'c', onPressed: () {}, child: const Icon(Icons.delete))),
        ],
        FloatingActionButton(
          heroTag: 'main',
          onPressed: () => setState(() => open = !open),
          child: AnimatedRotation(
            turns: open ? 0.125 : 0,
            duration: const Duration(milliseconds: 200),
            child: const Icon(Icons.add))),
      ]),
    );
  }
}
