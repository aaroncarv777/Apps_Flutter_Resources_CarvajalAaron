// Recipe: AnimatedContainer
// https://docs.flutter.dev/cookbook/animation/animated-container
import 'dart:math';
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: Demo()));
class Demo extends StatefulWidget {
  const Demo({super.key});
  @override
  State<Demo> createState() => _DemoState();
}
class _DemoState extends State<Demo> {
  double _w = 50, _h = 50;
  Color _c = Colors.blue;
  BorderRadiusGeometry _r = BorderRadius.circular(8);
  void _change() {
    final rnd = Random();
    setState(() {
      _w = rnd.nextInt(300).toDouble();
      _h = rnd.nextInt(300).toDouble();
      _c = Color.fromRGBO(rnd.nextInt(256), rnd.nextInt(256), rnd.nextInt(256), 1);
      _r = BorderRadius.circular(rnd.nextInt(100).toDouble());
    });
  }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('AnimatedContainer')),
    body: Center(child: AnimatedContainer(
      width: _w, height: _h,
      decoration: BoxDecoration(color: _c, borderRadius: _r),
      duration: const Duration(seconds: 1), curve: Curves.fastOutSlowIn,
    )),
    floatingActionButton: FloatingActionButton(onPressed: _change, child: const Icon(Icons.play_arrow)),
  );
}
