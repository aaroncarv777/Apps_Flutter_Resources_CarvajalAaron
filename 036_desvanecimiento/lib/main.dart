// Recipe: Fade widget con AnimatedOpacity
// https://docs.flutter.dev/cookbook/animation/opacity-animation
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: FadeDemo()));
class FadeDemo extends StatefulWidget {
  const FadeDemo({super.key});
  @override
  State<FadeDemo> createState() => _FadeDemoState();
}
class _FadeDemoState extends State<FadeDemo> {
  bool _visible = true;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('AnimatedOpacity')),
    body: Center(child: AnimatedOpacity(
      opacity: _visible ? 1 : 0,
      duration: const Duration(milliseconds: 500),
      child: Container(width: 200, height: 200, color: Colors.green),
    )),
    floatingActionButton: FloatingActionButton(
      onPressed: () => setState(() => _visible = !_visible),
      child: const Icon(Icons.flip)),
  );
}
