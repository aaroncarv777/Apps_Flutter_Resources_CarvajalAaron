// Recipe: Use camera (demo simplificado sin plugin camera)
// https://docs.flutter.dev/cookbook/plugins/picture-using-camera
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: CamDemo()));
class CamDemo extends StatefulWidget {
  const CamDemo({super.key});
  @override
  State<CamDemo> createState() => _CamDemoState();
}
class _CamDemoState extends State<CamDemo> {
  final shots = <DateTime>[];
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Camera')),
    body: Column(children: [
      Expanded(flex: 2, child: Container(color: Colors.black,
        child: const Center(child: Icon(Icons.camera_alt, color: Colors.white24, size: 100)))),
      Expanded(child: ListView(children: [
        for (var s in shots.reversed) ListTile(
          leading: const Icon(Icons.image), title: Text('Foto ${s.toIso8601String().substring(0,19)}')),
      ])),
    ]),
    floatingActionButton: FloatingActionButton(
      onPressed: () => setState(() => shots.add(DateTime.now())),
      child: const Icon(Icons.camera)),
  );
}
