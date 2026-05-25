// Recipe: Parallax scrolling
// https://docs.flutter.dev/cookbook/effects/parallax-scrolling
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: ParallaxDemo()));
class ParallaxDemo extends StatelessWidget {
  const ParallaxDemo({super.key});
  static const colors = [Colors.red, Colors.blue, Colors.green, Colors.orange, Colors.purple];
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Parallax scrolling')),
    body: ListView.builder(
      itemCount: colors.length,
      itemBuilder: (context, i) => _Item(color: colors[i], label: 'Card $i'),
    ),
  );
}
class _Item extends StatelessWidget {
  final Color color;
  final String label;
  const _Item({required this.color, required this.label});
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250, margin: const EdgeInsets.all(12),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
      child: Stack(fit: StackFit.expand, children: [
        // Background con efecto parallax simulado: gradiente que da profundidad
        DecoratedBox(decoration: BoxDecoration(
          gradient: LinearGradient(colors: [color.withValues(alpha: 0.6), color],
            begin: Alignment.topLeft, end: Alignment.bottomRight))),
        Center(child: Text(label, style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold))),
      ]),
    );
  }
}
