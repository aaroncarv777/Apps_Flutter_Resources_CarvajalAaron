// Recipe: Navigate to a new screen and back
// https://docs.flutter.dev/cookbook/navigation/navigation-basics
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: First()));
class First extends StatelessWidget {
  const First({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Pantalla 1')),
    body: Center(child: ElevatedButton(
      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const Second())),
      child: const Text('Abrir pantalla 2'))),
  );
}
class Second extends StatelessWidget {
  const Second({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Pantalla 2')),
    body: Center(child: ElevatedButton(
      onPressed: () => Navigator.pop(context),
      child: const Text('Volver'))),
  );
}
