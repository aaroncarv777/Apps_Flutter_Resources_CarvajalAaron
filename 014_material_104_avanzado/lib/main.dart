// Codelab: MDC-104 Advanced Components (Backdrop)
// https://codelabs.developers.google.com/codelabs/mdc-104-flutter
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: BackdropPage()));
class BackdropPage extends StatefulWidget {
  const BackdropPage({super.key});
  @override
  State<BackdropPage> createState() => _BackdropPageState();
}
class _BackdropPageState extends State<BackdropPage> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 300), value: 1);
  void _toggle() => _c.fling(velocity: _c.value > 0.5 ? -2 : 2);
  @override
  void dispose() { _c.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.menu), onPressed: _toggle),
        title: const Text('SHRINE'),
      ),
      body: Stack(children: [
        Container(color: Colors.pink[50], child: const Center(child: Text('Categorías (back layer)'))),
        SizeTransition(
          sizeFactor: _c, axisAlignment: 1,
          child: Container(color: Colors.white, child: const Center(child: Text('Productos (front layer)'))),
        ),
      ]),
    );
  }
}
