// Recipe: Animate widget con spring physics
// https://docs.flutter.dev/cookbook/animation/physics-simulation
import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
void main() => runApp(const MaterialApp(home: SpringDemo()));
class SpringDemo extends StatefulWidget {
  const SpringDemo({super.key});
  @override
  State<SpringDemo> createState() => _SpringDemoState();
}
class _SpringDemoState extends State<SpringDemo> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl = AnimationController(vsync: this, upperBound: double.infinity);
  Alignment _drag = Alignment.center;
  void _runSpring(Offset pixelsPerSecond, Size size) {
    final unitsPerSecondX = pixelsPerSecond.dx / size.width;
    final unitsPerSecondY = pixelsPerSecond.dy / size.height;
    final unitVelocity = Offset(unitsPerSecondX, unitsPerSecondY).distance;
    const spring = SpringDescription(mass: 30, stiffness: 1, damping: 1);
    final sim = SpringSimulation(spring, 0, 1, -unitVelocity);
    _ctrl.animateWith(sim);
  }
  @override
  void initState() {
    super.initState();
    _ctrl.addListener(() => setState(() {
      _drag = Alignment.lerp(_drag, Alignment.center, _ctrl.value) ?? Alignment.center;
    }));
  }
  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(title: const Text('Spring physics')),
      body: GestureDetector(
        onPanDown: (_) => _ctrl.stop(),
        onPanUpdate: (d) => setState(() => _drag += Alignment(d.delta.dx / (size.width/2), d.delta.dy / (size.height/2))),
        onPanEnd: (d) => _runSpring(d.velocity.pixelsPerSecond, size),
        child: Align(alignment: _drag, child: Card(
          child: Container(width: 80, height: 80, alignment: Alignment.center,
            child: const FlutterLogo(size: 60)))),
      ),
    );
  }
}
