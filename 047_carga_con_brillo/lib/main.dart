// Recipe: Shimmer loading
// https://docs.flutter.dev/cookbook/effects/shimmer-loading
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: ShimmerDemo()));
class ShimmerDemo extends StatefulWidget {
  const ShimmerDemo({super.key});
  @override
  State<ShimmerDemo> createState() => _ShimmerDemoState();
}
class _ShimmerDemoState extends State<ShimmerDemo> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat();
  @override
  void dispose() { _c.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Shimmer loading')),
      body: ListView(children: [
        for (var i = 0; i < 6; i++) Padding(padding: const EdgeInsets.all(8),
          child: _ShimmerCard(controller: _c)),
      ]),
    );
  }
}
class _ShimmerCard extends StatelessWidget {
  final AnimationController controller;
  const _ShimmerCard({required this.controller});
  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(animation: controller, builder: (context, _) {
      return ShaderMask(
        shaderCallback: (bounds) => LinearGradient(
          colors: const [Color(0xFFEBEBF4), Color(0xFFF4F4F4), Color(0xFFEBEBF4)],
          stops: const [0.1, 0.3, 0.4],
          begin: const Alignment(-1, -0.3),
          end: const Alignment(1, 0.3),
          transform: _SlidingGradientTransform(controller.value),
        ).createShader(bounds),
        child: Container(
          height: 80, decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(8)),
        ),
      );
    });
  }
}
class _SlidingGradientTransform extends GradientTransform {
  final double slidePercent;
  const _SlidingGradientTransform(this.slidePercent);
  @override
  Matrix4 transform(Rect bounds, {TextDirection? textDirection}) {
    return Matrix4.translationValues(bounds.width * slidePercent, 0, 0);
  }
}
