// Quickstart: AI generated dynamic theme
// https://docs.flutter.dev/cookbook/design/themes
//
// Demo: el "tema" se regenera dinámicamente con un seed aleatorio,
// imitando un theme generado por AI a partir de input del usuario.
import 'dart:math';
import 'package:flutter/material.dart';
void main() => runApp(const ThemeApp());
class ThemeApp extends StatefulWidget {
  const ThemeApp({super.key});
  @override
  State<ThemeApp> createState() => _S();
}
class _S extends State<ThemeApp> {
  Color seed = Colors.deepPurple;
  void _regen() => setState(() => seed = Color(0xFF000000 | (Random().nextInt(0xFFFFFF))));
  @override
  Widget build(BuildContext context) => MaterialApp(
    theme: ThemeData(useMaterial3: true, colorSchemeSeed: seed),
    home: Scaffold(
      appBar: AppBar(title: const Text('Dynamic theme')),
      body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Container(width: 80, height: 80, color: seed),
        const SizedBox(height: 16),
        Text('Seed: #${seed.toARGB32().toRadixString(16).padLeft(8, '0').toUpperCase()}'),
        const SizedBox(height: 16),
        FilledButton(onPressed: _regen, child: const Text('Regenerar tema')),
        const SizedBox(height: 16),
        Card(child: Padding(padding: const EdgeInsets.all(16),
          child: Column(children: const [
            Text('Card con el nuevo theme'),
            Text('Otro texto'),
          ]))),
      ])),
    ),
  );
}
