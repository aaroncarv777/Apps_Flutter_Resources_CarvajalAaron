// Recipe: Optimistic state
// https://docs.flutter.dev/app-architecture/design-patterns/optimistic-state
//
// UI cambia inmediatamente como si el server hubiese aceptado;
// si falla, revertimos.
import 'dart:math';
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: OptPage()));
class OptPage extends StatefulWidget {
  const OptPage({super.key});
  @override
  State<OptPage> createState() => _S();
}
class _S extends State<OptPage> {
  bool liked = false;
  int likes = 42;
  Future<bool> _sendToServer(bool newValue) async {
    await Future.delayed(const Duration(milliseconds: 800));
    return Random().nextDouble() > 0.3; // 70% success
  }
  Future<void> _toggleLike() async {
    final prev = liked, prevCount = likes;
    setState(() { liked = !liked; likes += liked ? 1 : -1; });
    final ok = await _sendToServer(liked);
    if (!ok && mounted) {
      setState(() { liked = prev; likes = prevCount; });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Servidor rechazó — revertido')));
    }
  }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Optimistic state')),
    body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      IconButton(iconSize: 100,
        icon: Icon(liked ? Icons.favorite : Icons.favorite_border,
          color: liked ? Colors.red : null),
        onPressed: _toggleLike),
      Text('$likes likes'),
    ])),
  );
}
