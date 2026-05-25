// Codelab: Animations in Flutter (implícitas + explícitas)
// https://codelabs.developers.google.com/advanced-flutter-animations
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: AnimDemo()));
class AnimDemo extends StatefulWidget {
  const AnimDemo({super.key});
  @override
  State<AnimDemo> createState() => _AnimDemoState();
}
class _AnimDemoState extends State<AnimDemo> with SingleTickerProviderStateMixin {
  double _size = 100;
  late final _c = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat(reverse: true);
  late final _rot = Tween<double>(begin: 0, end: 1).animate(_c);
  @override
  void dispose() { _c.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Animations codelab')),
      body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        const Text('Implícita (AnimatedContainer):'),
        AnimatedContainer(
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeInOut,
          width: _size, height: _size, color: Colors.teal,
        ),
        ElevatedButton(
          onPressed: () => setState(() => _size = _size == 100 ? 200 : 100),
          child: const Text('Toggle')),
        const SizedBox(height: 24),
        const Text('Explícita (RotationTransition):'),
        RotationTransition(turns: _rot, child: const FlutterLogo(size: 80)),
      ])),
    );
  }
}
