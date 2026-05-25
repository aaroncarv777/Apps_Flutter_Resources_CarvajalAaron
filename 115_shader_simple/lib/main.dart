// Quickstart: Simple fragment shader
// https://docs.flutter.dev/ui/design/graphics/fragment-shaders
//
// La versión real usa un archivo .frag GLSL y FragmentProgram.fromAsset.
// Aquí simulamos un shader procedural con CustomPainter para no requerir
// asset externo y compilarse sin setup.
import 'dart:math';
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: ShaderPage()));
class ShaderPage extends StatefulWidget {
  const ShaderPage({super.key});
  @override
  State<ShaderPage> createState() => _S();
}
class _S extends State<ShaderPage> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this,
    duration: const Duration(seconds: 5))..repeat();
  @override
  void dispose() { _c.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Procedural shader')),
    body: AnimatedBuilder(animation: _c, builder: (_, __) =>
      CustomPaint(size: Size.infinite, painter: _ShaderPainter(_c.value))),
  );
}
class _ShaderPainter extends CustomPainter {
  final double t;
  _ShaderPainter(this.t);
  @override
  void paint(Canvas c, Size s) {
    final p = Paint();
    for (var x = 0.0; x < s.width; x += 4) {
      for (var y = 0.0; y < s.height; y += 4) {
        final v = sin((x + t * 200) * 0.02) + cos((y + t * 200) * 0.02);
        final hue = ((v + 2) / 4 * 360) % 360;
        p.color = HSVColor.fromAHSV(1, hue, 0.8, 0.9).toColor();
        c.drawRect(Rect.fromLTWH(x, y, 4, 4), p);
      }
    }
  }
  @override
  bool shouldRepaint(_) => true;
}
