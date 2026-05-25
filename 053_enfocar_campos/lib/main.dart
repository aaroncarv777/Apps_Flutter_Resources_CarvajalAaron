// Recipe: Focus on text fields
// https://docs.flutter.dev/cookbook/forms/focus
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: FocusDemo()));
class FocusDemo extends StatefulWidget {
  const FocusDemo({super.key});
  @override
  State<FocusDemo> createState() => _FocusDemoState();
}
class _FocusDemoState extends State<FocusDemo> {
  final _f = FocusNode();
  @override
  void dispose() { _f.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Focus')),
    body: Padding(padding: const EdgeInsets.all(16),
      child: Column(children: [
        const TextField(decoration: InputDecoration(labelText: 'Primer campo (autofocus)'), autofocus: true),
        const SizedBox(height: 16),
        TextField(focusNode: _f, decoration: const InputDecoration(labelText: 'Segundo campo')),
        const SizedBox(height: 16),
        ElevatedButton(onPressed: () => _f.requestFocus(),
          child: const Text('Enfocar el segundo campo')),
      ])),
  );
}
